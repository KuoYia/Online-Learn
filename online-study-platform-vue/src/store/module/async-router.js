/**
 * 向后端请求用户的菜单，动态生成路由
 */
import {constantRouterMap} from '@/utils/router.config'
import {generatorDynamicRouter} from '@/router/generator-routers'

const permission = {
    state: {
        routers: constantRouterMap,
        addRouters: []
    },
    mutations: {
        SET_ROUTERS: (state, routers) => {
            state.addRouters = routers
            state.routers = constantRouterMap.concat(routers)
        }
    },
    actions: {
        GenerateRoutes({commit}, token) {
            return new Promise(resolve => {
                generatorDynamicRouter(token).then(routers => {
                    console.log("routerssasdfas", routers)
                    commit('SET_ROUTERS', routers)
                    resolve()
                })
            })
        }
    }
}

export default permission
