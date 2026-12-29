const root=document.documentElement;
const saved=localStorage.getItem('theme');
if(saved)root.dataset.theme=saved;
else if(matchMedia('(prefers-color-scheme: dark)').matches)root.dataset.theme='dark';
document.querySelectorAll('[data-theme-toggle]').forEach(b=>b.onclick=()=>{
  root.dataset.theme=root.dataset.theme==='dark'?'light':'dark';
  localStorage.setItem('theme',root.dataset.theme);
});
// experience filter
const btns=document.querySelectorAll('[data-filter]');
btns.forEach(b=>b.onclick=()=>{
  btns.forEach(x=>x.classList.remove('active'));b.classList.add('active');
  const f=b.dataset.filter;
  document.querySelectorAll('[data-cat]').forEach(c=>c.style.display=(f==='all'||c.dataset.cat===f)?'':'none');
});
