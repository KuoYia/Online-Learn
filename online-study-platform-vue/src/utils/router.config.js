// eslint-disable-next-line

const RouteView = {
    name: 'RouteView',
    render: (h) => h('router-view')
}

export const asyncRouterMap = [
    {
        path: '/coursePage',
        name: 'CoursePage',
        component: () => import('@/views/CoursePage'),
        redirect: "/coursePage/video",
        parent: "BasicLayout",
        meta: {
            title: '无'
        },
        key: 'CoursePage',
        children: [
            {
                path: '/coursePage/material',
                name: 'material',
                parent: "CoursePage",
                key: 'material',
                meta: {
                    title: '无'
                },
                component: () => import('@/views/CourseMaterial')
            },
            {
                path: '/coursePage/homework',
                name: 'homework',
                parent: "CoursePage",
                key: 'homework',
                meta: {
                    title: '无'
                },
                component: () => import('@/views/CourseHomework')
            },
            {
                path: '/coursePage/video',
                name: 'video',
                parent: "CoursePage",
                key: 'video',
                meta: {
                    title: '无'
                },
                component: () => import('@/views/CourseVideo')
            },
            {
                path: '/coursePage/discuss',
                name: 'discuss',
                parent: "CoursePage",
                key: 'discuss',
                meta: {
                    title: '无'
                },
                component: () => import('@/views/CourseDiscuss')
            },
            {
                path: '/coursePage/homeworkList',
                name: 'homeworkList',
                parent: "CoursePage",
                key: 'homeworkList',
                meta: {
                    title: '无'
                },
                component: () => import('@/views/HomeworkList')
            },
            {
                path: '/coursePage/videoList',
                name: 'videoList',
                parent: "CoursePage",
                key: 'videoList',
                meta: {
                    title: '无'
                },
                component: () => import('@/views/VideoList')
            }
        ]
    },
    {
        path: '/exam',
        name: 'exam',
        parent: "BasicLayout",
        key: 'exam',
        meta: {
            title: '无'
        },
        component: () => import('@/views/Exam')
    },
    {
        path: '/editExam',
        name: 'editExam',
        parent: "BasicLayout",
        key: 'editExam',
        meta: {
            title: '无'
        },
        component: () => import('@/views/ExamEditor')
    },
    {
        path: '/doExam',
        name: 'doExam',
        parent: "BasicLayout",
        key: 'doExam',
        meta: {
            title: '无'
        },
        component: () => import('@/views/ExamEnter')
    },
    {
        path: '/ProblemList',
        name: 'ProblemList',
        parent: "BasicLayout",
        key: 'ProblemList',
        meta: {
            title: '无'
        },
        component: () => import('@/views/ProblemList')
    }
]

/**
 * 基础路由
 * @type { *[] }
 */
export const constantRouterMap = [
    // {
    //     path: '/',
    //     component: UserLayout,
    //     redirect: '/user/login',
    //     hidden: true,
    //     children: [
    //         {
    //             path: '/user/login',
    //             name: 'login',
    //             component: () => import(/* webpackChunkName: "user" */ '@/views/Login')
    //         },
    //     ]
    // }
    {
        path: '/',
        redirect: '/login',
        component: () => import("@/views/Login")
    },
    {
        path: '/login',
        name: 'login',
        component: () => import("@/views/Login")
    },
    {
        path: '/about',
        name: 'about',
        component: () => import('@/views/About.vue')
    },
    {
        path: '/register',
        name: 'register',
        component: () => import("@/views/Register")
    }
]
