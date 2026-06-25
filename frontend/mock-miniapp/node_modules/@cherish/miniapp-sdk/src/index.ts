// src/index.ts

export interface RequestParams {
    url: string;
    method?: 'GET' | 'POST' | 'PUT' | 'DELETE';
    data?: any;
}

export interface JSBridgeResponse<T = any> {
    success: boolean;
    data: T;
}

/**
 * 发起原生网络代理请求 (Network Proxy Request)
 */
export function request<T = any>(options: RequestParams): Promise<T> {
    return new Promise((resolve, reject) => {
        if (!(window as any).flutter_inappwebview) {
            return reject(new Error("未运行在 Cherish 容器中！"));
        }

        const callbackId = 'cb_' + Date.now() + '_' + Math.floor(Math.random() * 10000);
        
        // 注册全局回调
        (window as any)[callbackId] = function(response: JSBridgeResponse<T>) {
            delete (window as any)[callbackId]; // 执行完即销毁
            if (response.success) {
                resolve(response.data);
            } else {
                reject(new Error(String(response.data) || 'Request Failed'));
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
        (window as any).flutter_inappwebview.callHandler('JSBridge', payload).then(function(resultStr: any) {
            console.log("RAW JSBridge Result:", resultStr);
            console.log("Type of Result:", typeof resultStr);
            try {
                // If it's already an object, don't parse it
                const result = typeof resultStr === 'string' ? JSON.parse(resultStr) : resultStr;
                if (!result || !result.callbackId) {
                   reject(new Error(`Invalid result format: ${JSON.stringify(resultStr)}`));
                   return;
                }
                (window as any)[result.callbackId](result);
            } catch (e) {
                console.error("Parse error:", e);
                reject(new Error(`JSBridge 响应解析失败. Raw: ${String(resultStr)}`));
            }
        }).catch(function(e: any) {
            reject(new Error(`JSBridge Call Failed: ${e}`));
        });
    });
}

/**
 * 获取系统信息
 */
export function getSystemInfo(): Promise<any> {
    return new Promise((resolve, reject) => {
        if (!(window as any).flutter_inappwebview) return reject("不在容器内");
        const callbackId = 'cb_' + Date.now() + '_' + Math.floor(Math.random() * 10000);
        (window as any)[callbackId] = function(res: JSBridgeResponse) {
            delete (window as any)[callbackId];
            if (res.success) resolve(res.data); else reject(res.data);
        };
        (window as any).flutter_inappwebview.callHandler('JSBridge', JSON.stringify({
            method: 'getSystemInfo',
            params: {},
            callbackId: callbackId
        })).then((r: string) => (window as any)[JSON.parse(r).callbackId](JSON.parse(r)));
    });
}

/**
 * 动态修改原生的顶部导航栏标题
 * @param title 新标题
 */
export function setNavigationBarTitle(title: string): Promise<any> {
    return new Promise((resolve, reject) => {
        if (!(window as any).flutter_inappwebview) return reject("不在容器内");
        const callbackId = 'cb_' + Date.now() + '_' + Math.floor(Math.random() * 10000);
        
        (window as any)[callbackId] = function(res: JSBridgeResponse) {
            delete (window as any)[callbackId];
            if (res.success) resolve(res.data); else reject(res.data);
        };
        
        (window as any).flutter_inappwebview.callHandler('JSBridge', JSON.stringify({
            method: 'setNavigationBarTitle',
            params: { title },
            callbackId: callbackId
        })).then((r: string) => {
            const res = typeof r === 'string' ? JSON.parse(r) : r;
            if (res && res.callbackId) {
                (window as any)[res.callbackId](res);
            }
        });
    });
}

export default {
    request,
    getSystemInfo,
    setNavigationBarTitle
};
