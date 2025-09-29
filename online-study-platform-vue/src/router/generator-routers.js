import {BasicLayout, RouteView} from '@/layout'
import {getUserMenu} from "@/api/menu";
import router from "@/router/index";

// 前端路由表
const constantRouterComponents = {
    // 基础页面 layout 必须引入
    BasicLayout: BasicLayout,
    RouteView: RouteView,


    // 你需要动态引入的页面组件
    'Course': () => import(/* webpackChunkName: "about" */ '@/views/Course.vue'),
    'CoursePage': () => import(/* webpackChunkName: "about" */ '@/views/CoursePage'),
    'Material': () => import(/* webpackChunkName: "about" */ '@/views/CourseMaterial'),
    'Homework': () => import(/* webpackChunkName: "about" */ '@/views/CourseHomework'),
    'Video': () => import(/* webpackChunkName: "about" */ '@/views/CourseVideo'),
    'Discuss': () => import(/* webpackChunkName: "about" */ '@/views/CourseDiscuss'),
    'HomeworkList': () => import(/* webpackChunkName: "about" */ '@/views/HomeworkList'),
    'VideoList': () => import(/* webpackChunkName: "about" */ '@/views/VideoList'),
    'Exam': () => import(/* webpackChunkName: "about" */ '@/views/Exam'),
    'EditExam': () => import(/* webpackChunkName: "about" */ '@/views/ExamEditor'),
    'DoExam': () => import(/* webpackChunkName: "about" */ '@/views/ExamEnter'),
    'ProblemList': () => import(/* webpackChunkName: "about" */ '@/views/ProblemList'),
    'Statistics': () => import(/* webpackChunkName: "about" */ '@/views/Statistics'),
    'Manage': () => import(/* webpackChunkName: "about" */ '@/views/Manage'),
    'School': () => import(/* webpackChunkName: "about" */ '@/views/School'),
    'RoleInfo': () => import(/* webpackChunkName: "about" */ '@/views/RoleInfo')
}

// // 前端未找到页面路由（固定不用改）
// const notFoundRouter = {
//   path: '*', redirect: '/404', hidden: true
// }

// 根级菜单
const rootRouter = {
    key: 'BasicLayout',
    name: 'index',
    url: '/index',
    component: 'BasicLayout',
    meta: {
        title: '首页'
    },
    children: []
}

/**
 * 动态生成菜单
 * @param token
 * @returns {Promise<Router>}
 */
export const generatorDynamicRouter = (token) => {
    return new Promise((resolve, reject) => {
        getUserMenu(token).then(res => {
            console.log('路由res', res)
            const result = res.data
            const menuNav = []
            const basicChildrenNav = []
            //      后端数据, 根级树数组,  根级 PID
            const basicList = result.filter(item => item.layout === rootRouter.component)
            // console.log("correctList",correctList)
            listToTree(basicList, basicChildrenNav, 0)
            rootRouter.children = basicChildrenNav
            menuNav.push(rootRouter)
            // console.log('menuNav', menuNav)
            const routers = generator(menuNav)
            // routers.push(notFoundRouter)
            console.log('aaaaaaaaaaaaaaaaaaaaaaaaaaaaa', routers)
            resolve(routers)
        }).catch(err => {
            reject(err)
        })
    })
}

/**
 * 格式化树形结构数据 生成 vue-router 层级路由表
 *
 * @param routerMap
 * @param parent
 * @returns {*}
 */
export const generator = (routerMap, parent) => {
    return routerMap.map(item => {
        const currentRouter = {
            path: item.url,
            name: item.key,
            // 该路由对应页面的 组件 :方案1
            // component: constantRouterComponents[item.component || item.key],
            // 该路由对应页面的 组件 :方案2 (动态加载)
            component: constantRouterComponents[item.children ? item.component : item.key],
            key: item.key,
            // meta: 页面标题, 菜单图标, 页面权限(供指令权限用，可去掉)
            meta: {
                title: item.name,
                icon: item.icon,
            },
            type: item.type,
            parent: parent && parent.key
        }
        // 重定向
        // console.log("是哪个item",item.children)
        item.beforeEnter && (currentRouter.beforeEnter = item.beforeEnter)
        item.children && item.children.length > 0 && (currentRouter.redirect = item.children[0].url)
        // 是否有子菜单，并递归处理
        if (item.children && item.children.length > 0) {
            // Recursion
            currentRouter.children = generator(item.children, currentRouter)
        }
        return currentRouter
    })
}

/**
 * 数组转树形结构
 * @param list 源数组
 * @param tree 树
 * @param parentId 父ID
 */
const listToTree = (list, tree, parentId) => {
    list.forEach(item => {
        // 判断是否为父级菜单
        if (item.parentId === parentId) {
            const child = {
                ...item,
                key: item.key || item.name,
                children: []
            }
            // 迭代 list， 找到当前菜单相符合的所有子菜单
            listToTree(list, child.children, item.id)
            // 删掉不存在 children 值的属性
            if (child.children.length <= 0) {
                delete child.children
            }
            // 加入到树中
            tree.push(child)
        }
    })
}

export const routerPackage = (routers) => {
    routers.filter(itemRouter => {
        const myRouter = {
            path: itemRouter.path,
            name: itemRouter.key,
            component: itemRouter.component,
            meta: itemRouter.meta,
        }
        itemRouter.beforeEnter && (myRouter.beforeEnter = itemRouter.beforeEnter)
        itemRouter.redirect && (myRouter.redirect = itemRouter.redirect)
        // console.log("myRouter",myRouter)
        if (itemRouter.parent === undefined) {
            router.addRoute(myRouter);
        } else {
            router.addRoute(itemRouter.parent, myRouter);
        }
        if (itemRouter.children && itemRouter.children.length) {
            routerPackage(itemRouter.children);
        }
        return true;
    })
}
