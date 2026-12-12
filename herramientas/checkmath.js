// Revisa cada expresión matemática del HTML con MathJax 3 (TeX) y
// reporta las que no compilan, incluidas las macros no definidas.
const fs = require('fs');
const {mathjax} = require('mathjax-full/js/mathjax.js');
const {TeX} = require('mathjax-full/js/input/tex.js');
const {SVG} = require('mathjax-full/js/output/svg.js');
const {liteAdaptor} = require('mathjax-full/js/adaptors/liteAdaptor.js');
const {RegisterHTMLHandler} = require('mathjax-full/js/handlers/html.js');
const {AllPackages} = require('mathjax-full/js/input/tex/AllPackages.js');

const he = (s) => s.replace(/&lt;/g, '<').replace(/&gt;/g, '>')
  .replace(/&quot;/g, '"').replace(/&#39;/g, "'").replace(/&amp;/g, '&');
const html = fs.readFileSync(process.argv[2], 'utf8');
const adaptor = liteAdaptor();
RegisterHTMLHandler(adaptor);
const tex = new TeX({
  packages: AllPackages.filter((p) => p !== 'noundefined' && p !== 'noerrors'),
  formatError: (jax, err) => { throw err; }
});
const svg = new SVG({fontCache: 'none'});
const doc = mathjax.document('', {InputJax: tex, OutputJax: svg});
doc.convert('\\def\\angl#1{\\enclose{actuarial}{#1}}', {display: false});
const re = /<span class="math (inline|display)">\\[\(\[]([\s\S]*?)\\[\)\]]<\/span>/g;
let m, n = 0, bad = 0;
while ((m = re.exec(html)) !== null) {
  n++;
  const src = he(m[2]);
  try { doc.convert(src, {display: m[1] === 'display'}); }
  catch (e) { bad++; console.log('ERROR:', e.message, '\n  >>', src.slice(0, 200)); }
}
console.log('expresiones:', n, 'errores:', bad);
