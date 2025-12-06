import { getRequest, postRequest, putRequest, postBodyRequest, getNoAuthRequest, postNoAuthRequest } from '@/libs/axios';

export const getCityBridgeOne = (params) => {
    return getRequest('/cityBridge/getOne', params)
}
export const getCityBridgeList = (params) => {
    return getRequest('/cityBridge/getByPage', params)
}
export const getCityBridgeCount = (params) => {
    return getRequest('/cityBridge/count', params)
}
export const addCityBridge = (params) => {
    return postRequest('/cityBridge/insert', params)
}
export const editCityBridge = (params) => {
    return postRequest('/cityBridge/update', params)
}
export const addOrEditCityBridge = (params) => {
    return postRequest('/cityBridge/insertOrUpdate', params)
}
export const deleteCityBridge = (params) => {
    return postRequest('/cityBridge/delByIds', params)
}