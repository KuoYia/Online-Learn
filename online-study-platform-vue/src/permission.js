import router from './router'
import store from './store'
import storage from 'store'
import NProgress from 'nprogress' // progress bar
import '@/components/NProgress/nprogress.less' // progress bar custom style
import {TOKEN} from '@/store/mutation-types'
import {routerPackage} from "@/router/generator-routers";
import {ElMessage} from 'element-plus'
import {setDocumentTitle} from "@/utils/utils";
import {asyncRouterMap} from '@/utils/router.config'
import cloneDeep from 'lodash/cloneDeep';

NProgress.configure({showSpinner: false}) // NProgress Configuration

const whiteList = ['login', 'register', 'about'] // no redirect whitelist
const loginRoutePath = '/login'
const defaultRoutePath = '/index'

let registerRouteFresh = true
router.beforeEach((to, from, next) => {
    console.log('借款还款计划');
    NProgress.start() // start progress bar

    console.log('借款还款计划', storage.get(TOKEN));
    to.meta && (typeof to.meta.title !== 'undefined' && setDocumentTitle(to.meta.title))

    /* has token */
    if (storage.get(TOKEN)) {
        if (to.path === loginRoutePath) {
            next({path: defaultRoutePath})
            NProgress.done()
        } else {
            console.log('1', store.getters.user);
            // check login user.roles is null
            if (JSON.stringify(store.getters.user) === "{}" || registerRouteFresh) {
                console.log('2');
                registerRouteFresh = false
                store
                    .dispatch('GetInfo')
                    .then(res => {
                        store.dispatch('GenerateRoutes', storage.get(TOKEN)).then(() => {
                            let asyncRouter = cloneDeep(store.getters.addRouters)
                            console.log('user', asyncRouter, asyncRouterMap, store.getters.addRouters);
                            if (store.getters.user.userType !== '1') {
                                asyncRouter[0].children = [...asyncRouter[0].children.concat(asyncRouterMap)]
                                console.log('asyncRouterMap', asyncRouterMap);
                                console.log('asyncRouter', asyncRouter);
                            }
                            // console.log("sheme",asyncRouter)
                            routerPackage(asyncRouter)
                            next({...to, replace: true});
                        })
                    })
                    .catch(() => {
                        ElMessage({
                            message: '请求用户信息失败，请重试',
                            type: 'error'
                        })
                        store.dispatch('Logout').then(() => {
                            next({path: loginRoutePath, query: {redirect: to.fullPath}})
                        })
                    })
            } else {
                console.log('route', router);
                next()
            }
        }
    } else {
        console.log('135465');
        if (whiteList.includes(to.name)) {
            // 在免登录白名单，直接进入
            next()
        } else {
            next({path: loginRoutePath, query: {redirect: to.fullPath}})
            NProgress.done() // if current page is login will not trigger afterEach hook, so manually handle it
        }
    }

})

router.afterEach(() => {
    NProgress.done() // finish progress bar
})
