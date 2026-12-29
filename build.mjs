// Builds docs/index.html and quiz/README.md from course/*.md, quiz/quiz.txt, R/*.R and site/*
import fs from 'fs'; import katex from 'katex'; import {marked} from 'marked';
const rd=f=>fs.readFileSync(f,'utf8'), esc=s=>s.replace(/&/g,'&amp;').replace(/</g,'&lt;').replace(/>/g,'&gt;');
const tex=(s,d)=>katex.renderToString(s,{displayMode:d,throwOnError:true,output:'html'});
function md(src,inline){const hold=[],put=h=>`\u0001${hold.push(h)-1}\u0002`;
  src=src.replace(/\\\$/g,()=>put('$')).replace(/```math\n([\s\S]*?)```/g,(_,m)=>'\n'+put(tex(m,true))+'\n').replace(/\$([^$\n]+)\$/g,(_,m)=>put(tex(m,false)));
  let h=inline?marked.parseInline(src):marked.parse(src);
  return h.replace(/\u0001(\d+)\u0002/g,(_,i)=>hold[i]).replace(/<table>/g,'<div class="scroll"><table>').replace(/<\/table>/g,'</table></div>')}
const mods=[];let cur;for(const l of rd('quiz/quiz.txt').split('\n')){const v=l.slice(2);
  if(l.startsWith('M '))mods.push(cur={quiz:[],cards:[]});else if(l.startsWith('Q '))cur.quiz.push({q:v,o:[]});
  else if(l.startsWith('= ')||l.startsWith('- '))cur.quiz.at(-1).o.push(v);else if(l.startsWith('> '))cur.quiz.at(-1).e=v;
  else if(l.startsWith('C ')){const k=v.indexOf(' | ');cur.cards.push([v.slice(0,k),v.slice(k+3)])}}
let qmd='# Quiz and flashcards\n\nGenerated from `quiz.txt`. Open an answer after you have committed to one.\n';
const labs=fs.readdirSync('R').sort();
fs.readdirSync('course').filter(f=>f.endsWith('.md')).sort().forEach((f,i)=>{const m=mods[i],s=rd('course/'+f);m.title=/^# \d+\. (.+)/.exec(s)[1];
  if(m.quiz.some(q=>q.o.length!==4||!q.e))throw Error('bad quiz in module '+(i+1));
  qmd+=`\n## ${i+1}. ${m.title}\n`;m.quiz.forEach((q,j)=>{const k=(i+j*3)%4,o=q.o.slice(1);o.splice(k,0,q.o[0]);qmd+=`\n**${j+1}. ${q.q}**\n\n${o.map((x,n)=>`- ${'ABCD'[n]}. ${x}`).join('\n')}\n\n<details><summary>Answer</summary>\n\n**${'ABCD'[k]}. ${q.o[0]}.** ${q.e}\n\n</details>\n`});
  qmd+='\n| Recall | Answer |\n|---|---|\n'+m.cards.map(c=>`| ${c[0]} | ${c[1]} |`).join('\n')+'\n';
  let h=md(s).replace(/<!--viz:(\w+)-->\s*<p><img[^>]*><\/p>/g,'<div class="viz" data-viz="$1"></div>');
  h=h.replace(/<a href="\.\.\/R\/([^"]+)">/g,'<a href="#lab" onclick="event.preventDefault();document.querySelector(\'.lab\').open=true">');
  const lab=`<details class="lab"><summary>Show the R code</summary><button id="copy">Copy code</button><pre><code id="code">${esc(rd('R/'+labs[i]))}</code></pre></details>`;
  m.html=h.replace(/(<h2>Original material<\/h2>)/,()=>lab+'<h2>Original material</h2>');
  m.quiz=m.quiz.map(q=>({q:md(q.q,1),o:q.o.map(o=>md(o,1)),e:md(q.e,1)}));m.cards=m.cards.map(c=>c.map(x=>md(x,1)))});
const data=JSON.stringify({mods,sources:md(rd('SOURCES.md'))}).replace(/</g,'\\u003c');
const kv=JSON.parse(rd('node_modules/katex/package.json')).version;
fs.writeFileSync('docs/index.html',rd('site/template.html').replace('__KV__',kv).replace('__VIZ__',()=>rd('site/viz.js')).replace('__DATA__',()=>data));
fs.writeFileSync('quiz/README.md',qmd);console.log('built',mods.length,'modules,',mods.reduce((a,m)=>a+m.quiz.length,0),'questions,',(fs.statSync('docs/index.html').size/1024|0)+' KB');
