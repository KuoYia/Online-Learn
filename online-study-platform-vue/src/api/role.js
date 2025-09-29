import request from "@/utils/request"

export function searchRole(data) {
    return request({
        url: "/role/search",
        method: 'get',
        params: {
            currentPage: data.currentPage,
            name: data.name,
        }
    })
}

