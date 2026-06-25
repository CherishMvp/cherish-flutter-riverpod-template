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
export declare function request<T = any>(options: RequestParams): Promise<T>;
/**
 * 获取系统信息
 */
export declare function getSystemInfo(): Promise<any>;
/**
 * 动态修改原生的顶部导航栏标题
 * @param title 新标题
 */
export declare function setNavigationBarTitle(title: string): Promise<any>;
declare const _default: {
    request: typeof request;
    getSystemInfo: typeof getSystemInfo;
    setNavigationBarTitle: typeof setNavigationBarTitle;
};
export default _default;
