-- Filtro solo para el PDF del tomo 1 (perfil «pdf»). No toca el HTML.
-- 1. Fórmulas en display: si una es más ancha que la caja de texto, LaTeX
--    la reduce lo justo para que quepa (\libroajustar). Si tiene \qquad
--    al primer nivel, antes de reducirla prueba partirla en renglones
--    (\libroajustardos).
-- 2. Código en línea: permite cortar la línea después de _ ( , = y ::
--    para que nombres largos de funciones no se salgan del margen.

if not quarto.doc.is_format("latex") then return {} end

-- Partes de la fórmula separadas por sep (\qquad, \longrightarrow) al primer nivel (fuera de llaves
-- y de entornos \begin...\end). Devuelve nil si no hay o si hay \\ suelto.
local function partir_en(s, sep)
  local partes, actual, nivel, entorno = {}, {}, 0, 0
  local i, n = 1, #s
  while i <= n do
    local c = s:sub(i, i)
    if c == "\\" then
      local cmd = s:match("^\\[%a]+", i) or s:sub(i, i + 1)
      if cmd == "\\begin" then entorno = entorno + 1
      elseif cmd == "\\end" then entorno = entorno - 1 end
      if cmd == "\\\\" and nivel == 0 and entorno == 0 then return nil end
      if cmd == sep and nivel == 0 and entorno == 0 then
        table.insert(partes, table.concat(actual)); actual = {}
      else
        table.insert(actual, cmd)
      end
      i = i + #cmd
    else
      if c == "{" then nivel = nivel + 1 elseif c == "}" then nivel = nivel - 1 end
      if c == sep and nivel == 0 and entorno == 0 then
        table.insert(partes, table.concat(actual)); actual = {}
      else
        table.insert(actual, c)
      end
      i = i + 1
    end
  end
  table.insert(partes, table.concat(actual))
  if #partes < 2 then return nil end
  return partes
end

local function tiene_salto_suelto(s)
  -- \\ fuera de entornos: no se puede medir en una caja
  local sin = s:gsub("\\begin%b{}.-\\end%b{}", "")
  return sin:find("\\\\", 1, true) ~= nil
end

function Math(el)
  if el.mathtype ~= "DisplayMath" then return nil end
  local t = el.text
  if t:find("\\tag") or t:find("\\label") or tiene_salto_suelto(t) then return nil end
  -- Cadenas de flechas (a ⟶ b ⟶ c ...), con o sin \boxed: en dos renglones
  local caja, interior = false, t
  local b = t:match("^%s*\\boxed(%b{})%s*$")
  if b then caja, interior = true, b:sub(2, -2) end
  local flechas = partir_en(interior, "\\longrightarrow")
  if flechas and #flechas >= 4 then
    local mitad = math.ceil(#flechas / 2)
    local limpiar = function(x) return (x:gsub("^[%s\\;]*", ""):gsub("[%s\\;]*$", "")) end
    local r1, r2 = {}, {}
    for k, x in ipairs(flechas) do
      table.insert(k <= mitad and r1 or r2, limpiar(x))
    end
    local alt = "\\begin{gathered}" .. table.concat(r1, "\\longrightarrow ") .. "\\longrightarrow\\\\\n"
      .. table.concat(r2, "\\longrightarrow ") .. "\\end{gathered}"
    if caja then alt = "\\boxed{" .. alt .. "}" end
    return pandoc.RawInline("latex", "\\[\\libroajustardos{" .. t .. "}{" .. alt .. "}\\]")
  end
  local partes = partir_en(t, "\\qquad")
  if partes then
    local quitar = function(p) return (p:gsub("^%s*,?%s*", ""):gsub("%s+$", "")) end
    local alt = {}
    for _, p in ipairs(partes) do table.insert(alt, quitar(p)) end
    return pandoc.RawInline("latex", "\\[\\libroajustardos{" .. t .. "}{\\begin{gathered}"
      .. table.concat(alt, "\\\\\n") .. "\\end{gathered}}\\]")
  end
  -- Cadenas de igualdades (a = b = c ...): una igualdad por renglón
  local iguales = partir_en(t, "=")
  if iguales and #iguales >= 3 and not t:find("&", 1, true) then
    local alt = iguales[1] .. " &= " .. table.concat(iguales, "\\\\\n&= ", 2)
    return pandoc.RawInline("latex", "\\[\\libroajustardos{" .. t .. "}{\\begin{aligned}"
      .. alt .. "\\end{aligned}}\\]")
  end
  return pandoc.RawInline("latex", "\\[\\libroajustar{" .. t .. "}\\]")
end

local escapes = {
  ["\\"] = "\\textbackslash{}", ["{"] = "\\{", ["}"] = "\\}", ["$"] = "\\$",
  ["&"] = "\\&", ["#"] = "\\#", ["^"] = "\\^{}", ["%"] = "\\%",
  ["~"] = "\\textasciitilde{}", ["_"] = "\\_\\allowbreak{}",
  ["("] = "(\\allowbreak{}", [","] = ",\\allowbreak{}", ["="] = "=\\allowbreak{}",
}

function Code(el)
  if #el.text < 8 then return nil end
  local s = el.text:gsub(".", function(c) return escapes[c] end)
  s = s:gsub("::", "::\\allowbreak{}")
  return pandoc.RawInline("latex", "\\texttt{" .. s .. "}")
end
