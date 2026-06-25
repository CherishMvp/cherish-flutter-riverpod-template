import { request } from '@cherish/miniapp-sdk';

document.querySelector<HTMLDivElement>('#app')!.innerHTML = `
  <div style="font-family: system-ui, sans-serif; padding: 20px;">
    <h2>Vite + TS MiniApp</h2>
    <p>Using the local NPM SDK</p>
    <button id="btnFetch" style="padding: 10px 20px; font-size: 16px; border-radius: 8px; border: none; background: #007aff; color: white; cursor: pointer;">Fetch Github API via SDK</button>
    <pre id="result" style="background: #eee; padding: 10px; margin-top: 10px; border-radius: 4px; overflow-x: auto;">Waiting...</pre>
  </div>
`;

const btn = document.getElementById('btnFetch')!;
const result = document.getElementById('result')!;

btn.addEventListener('click', async () => {
  result.innerText = 'Loading...';
  try {
    const res = await request({
      url: 'https://jsonplaceholder.typicode.com/todos/1',
      method: 'GET'
    });
    result.innerText = JSON.stringify(res, null, 2);
  } catch (error: any) {
    result.innerText = 'Error: ' + error.message;
  }
});
