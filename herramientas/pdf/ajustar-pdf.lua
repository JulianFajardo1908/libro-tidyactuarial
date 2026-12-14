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

-- Tablas con anchos relativos (columnas p{...}): si la palabra o cifra más
-- larga de una columna no cabe en su ancho, se le da el ancho que necesita y
-- las demás columnas ceden lo justo, sin cambiar el ancho total de la tabla.
-- Cálculo aproximado: 4,7 pt por carácter (cifras de Alegreya Sans en \small)
-- sobre una caja de 350 pt menos la separación entre columnas, que Pandoc
-- descuenta (2 \tabcolsep = 12 pt por columna). Solo cuenta el texto normal:
-- las fórmulas y el código en línea se pueden partir o ya se ajustan.
local PT_CARACTER, CAJA, HOLGURA = 4.7, 350, 0.5

local function palabra_mas_larga(blocks)
  local maximo, actual = 0, 0
  pandoc.walk_block(pandoc.Div(blocks), {
    Str = function(el)
      actual = actual + (utf8.len(el.text) or #el.text)
      if actual > maximo then maximo = actual end
    end,
    Space = function() actual = 0 end,
    SoftBreak = function() actual = 0 end,
    LineBreak = function() actual = 0 end,
    -- Fórmula en línea larga (12 símbolos o más): no se parte; unos 6,5 pt
    -- por símbolo (1,4 caracteres). Las cortas caben en cualquier columna.
    Math = function(el)
      local t = el.text:gsub("\\%a+", "x"):gsub("\\[^%a]", ""):gsub("[{}_%^%s]", "")
      if #t >= 12 then
        local n = math.ceil(#t * 1.4)
        if n > maximo then maximo = n end
      end
      actual = 0
      return {}
    end,
    Code = function() actual = 0 return {} end,
  })
  return maximo
end

function Table(tbl)
  local cs = tbl.colspecs
  local total = 0
  for _, c in ipairs(cs) do
    if type(c[2]) ~= "number" then return nil end
    total = total + c[2]
  end
  local necesita = {}
  for i = 1, #cs do necesita[i] = 0 end
  local function revisar(filas)
    for _, fila in ipairs(filas) do
      for i, celda in ipairs(fila.cells) do
        if necesita[i] then
          local n = palabra_mas_larga(celda.contents)
          if n > necesita[i] then necesita[i] = n end
        end
      end
    end
  end
  revisar(tbl.head.rows)
  for _, cuerpo in ipairs(tbl.bodies) do revisar(cuerpo.body) end
  local por_caracter = PT_CARACTER / (CAJA - 12 * (#cs - 1))
  local nuevo, suma, falta = {}, 0, false
  for i, c in ipairs(cs) do
    local minimo = (necesita[i] + HOLGURA) * por_caracter
    if minimo > c[2] then falta = true end
    nuevo[i] = math.max(c[2], minimo)
    suma = suma + nuevo[i]
  end
  if not falta then return nil end
  -- Repartir: las columnas que ya alcanzan ceden ancho a las que no.
  local fijo, libre = 0, 0
  for i, c in ipairs(cs) do
    if nuevo[i] > c[2] then fijo = fijo + nuevo[i] else libre = libre + c[2] end
  end
  if fijo >= total or libre <= 0 then
    -- No alcanza para todas: se reparte en proporción a lo que cada una pide.
    for i, c in ipairs(cs) do cs[i] = {c[1], nuevo[i] * total / suma} end
  else
    local factor = (total - fijo) / libre
    for i, c in ipairs(cs) do
      if nuevo[i] == c[2] then nuevo[i] = c[2] * factor end
      cs[i] = {c[1], nuevo[i]}
    end
  end
  tbl.colspecs = cs
  return tbl
end
