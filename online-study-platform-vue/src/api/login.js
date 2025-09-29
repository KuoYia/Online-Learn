import request from "@/utils/request"

export function getInfo() {
    return request({
        url: '/getInfo',
        method: 'get'
    })
}

export function logout(token) {
    return request({
        url: '/logout',
        method: 'get'
    })
}