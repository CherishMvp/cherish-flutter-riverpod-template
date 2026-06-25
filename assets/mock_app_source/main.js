document.getElementById('btnFetch').addEventListener('click', async () => {
    const resultEl = document.getElementById('apiResult');
    resultEl.innerText = 'Loading...';
    try {
        // Use the new JS SDK to make a network request via Flutter
        const data = await cherish.request({
            url: 'https://api.github.com/users/octocat',
            method: 'GET'
        });
        resultEl.innerText = JSON.stringify(data, null, 2);
    } catch (e) {
        resultEl.innerText = 'Error: ' + e.message;
    }
});
