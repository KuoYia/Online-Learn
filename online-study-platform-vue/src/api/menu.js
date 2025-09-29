import request from "@/utils/request"

export function getUserMenu(token) {
    return request({
        url: "/menu/getUserMenu",
        method: 'get'
    })

}

export function getAllMenu() {
    return request({
        url: "/menu/show",
        method: 'get',

    })
}

export function getMenuIds(data) {
    return request({
        url: "/menu/getMenuIds",
        method: 'get',
        params: {
            roleId: data.roleId,
        }
    })
}

export function saveRoleMenu(data) {
    return request({
        url: '/menu/edit',
        method: 'post',
        data
    })
}
