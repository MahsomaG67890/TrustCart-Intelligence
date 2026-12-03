document.addEventListener('DOMContentLoaded',()=>{
  document.querySelectorAll('[data-password-toggle]').forEach(btn=>btn.addEventListener('click',()=>{
    const field=document.getElementById(btn.dataset.passwordToggle);
    if(!field)return; field.type=field.type==='password'?'text':'password';
    btn.textContent=field.type==='password'?'Show':'Hide';
  }));
  document.querySelectorAll('[data-count-for]').forEach(el=>{
    const target=document.getElementById(el.dataset.countFor);
    if(!target)return; const update=()=>el.textContent=target.value.length+' characters';
    target.addEventListener('input',update);update();
  });
});
