import { request, setNavigationBarTitle } from '@cherish/miniapp-sdk';

document.querySelector<HTMLDivElement>('#app')!.innerHTML = `
  <div style="font-family: system-ui, sans-serif; padding: 20px;">
    <h2>Vite + TS MiniApp</h2>
    <p>Using the local NPM SDK</p>
    <button id="btnFetch" style="padding: 10px 20px; font-size: 16px; border-radius: 8px; border: none; background: #007aff; color: white; cursor: pointer; margin-bottom: 10px; width: 100%;">Fetch Data</button>
    <button id="btnTitle" style="padding: 10px 20px; font-size: 16px; border-radius: 8px; border: none; background: #34c759; color: white; cursor: pointer; width: 100%;">Change Native Title</button>
    <pre id="result" style="background: #eee; padding: 10px; margin-top: 10px; border-radius: 4px; overflow-x: auto;"></pre>
  </div>
`;

const result = document.getElementById('result')!;
result.innerText = 'App Booted! Random ID: ' + Math.floor(Math.random() * 10000);

const btn = document.getElementById('btnFetch')!;
const btnTitle = document.getElementById('btnTitle')!;

btnTitle.addEventListener('click', async () => {
  try {
    await setNavigationBarTitle('New Title ' + new Date().getSeconds());
    result.innerText = 'Title changed successfully!';
  } catch (error: any) {
    result.innerText = 'Title Error: ' + error.message;
  }
});

btn.addEventListener('click', async () => {
  result.innerText = 'Loading...';
  try {
    const res = await request({
      url: 'https://jsonplaceholder.typicode.com/todos/1',
      method: 'GET'
    });
    result.innerText = 'JSBridge Success!\n' + JSON.stringify(res, null, 2);
  } catch (error: any) {
    result.innerText = 'Result Error: ' + error.message;
  }
});
