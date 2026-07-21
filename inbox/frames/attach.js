
(() => {
  function b64ToFile(b64, name) {
    const bin = atob(b64);
    const arr = new Uint8Array(bin.length);
    for (let i=0;i<bin.length;i++) arr[i]=bin.charCodeAt(i);
    return new File([arr], name, {type:'image/jpeg'});
  }
  const input = document.querySelector('input[type=file]');
  if (!input) return {err:'no input'};
  const dt = new DataTransfer();
  dt.items.add(b64ToFile(window.__clap_start, 'clap-start.jpg'));
  dt.items.add(b64ToFile(window.__clap_end, 'clap-end.jpg'));
  input.files = dt.files;
  input.dispatchEvent(new Event('input',{bubbles:true}));
  input.dispatchEvent(new Event('change',{bubbles:true}));
  return {ok:true, n: input.files.length, sizes:[...input.files].map(f=>f.size)};
})()
