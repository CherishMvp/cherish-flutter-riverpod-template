// cherish_sdk.js
// Version: 1.0.0

const cherish = {
    /**
     * 发起原生网络代理请求 (Network Proxy Request)
     */
    request: function(options) {
        return new Promise((resolve, reject) => {
            if (!window.flutter_inappwebview) {
                return reject(new Error("未运行在 Cherish 容器中！"));
            }

            const callbackId = 'cb_' + Date.now() + '_' + Math.floor(Math.random() * 10000);
            
            // 注册全局回调
            window[callbackId] = function(response) {
                delete window[callbackId]; // 执行完即销毁
                if (response.success) {
                    resolve(response.data);
                } else {
                    reject(new Error(response.data || 'Request Failed'));
                }
            };

            const payload = JSON.stringify({
                method: 'request',
                params: {
                    url: options.url,
                    method: options.method || 'GET',
                    data: options.data
                },
                callbackId: callbackId
            });

            // 向 Flutter 发送指令
            window.flutter_inappwebview.callHandler('JSBridge', payload).then(function(resultStr) {
                try {
                    const result = JSON.parse(resultStr);
                    window[result.callbackId](result);
                } catch (e) {
                    reject(new Error("JSBridge 响应解析失败"));
                }
            });
        });
    },

    getSystemInfo: function() {
        return new Promise((resolve, reject) => {
            if (!window.flutter_inappwebview) return reject("不在容器内");
            const callbackId = 'cb_' + Date.now() + '_' + Math.floor(Math.random() * 10000);
            window[callbackId] = function(res) {
                delete window[callbackId];
                if (res.success) resolve(res.data); else reject(res.data);
            };
            window.flutter_inappwebview.callHandler('JSBridge', JSON.stringify({
                method: 'getSystemInfo',
                params: {},
                callbackId: callbackId
            })).then(r => window[JSON.parse(r).callbackId](JSON.parse(r)));
        });
    }
};

window.cherish = cherish;
