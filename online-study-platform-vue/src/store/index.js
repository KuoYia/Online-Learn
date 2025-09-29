import {createStore} from 'vuex'
import {getInfo, logout} from '@/api/login'
import {TOKEN} from "@/store/mutation-types";
import storage from 'store'
import getters from './getters'
import permission from "@/store/module/async-router";

export default createStore({
    state: {
        user: {},
        curCourseId: '',
        curHomeworkId: '',
        curExamId: '',
        token: ''
    },
    mutations: {
        setUser(state, user) {
            console.log('我存放的user', user);
            state.user = user
        },
        setCourseId(state, courseId) {
            state.curCourseId = courseId
        },
        setHomeworkId(state, homeworkId) {
            state.curHomeworkId = homeworkId
        },
        setExamId(state, examId) {
            state.curExamId = examId
        },
        SET_TOKEN: (state, token) => {
            state.token = token
        }
    },
    actions: {
        GetInfo({commit}, token) {
            return getInfo().then(res => {
                const result = res.data
                console.log("result老师", res)
                sessionStorage.setItem("user", JSON.stringify(result))
                commit('setUser', res.data)
                return res
            }).catch(error => {
                return error
            })
        },
        Logout({commit, state}) {
            return new Promise((resolve) => {
                commit('SET_TOKEN', '')
                commit('setUser', {})
                sessionStorage.removeItem("user")
                storage.remove(TOKEN)
                resolve()
            })
        }
    },
    getters: {
        getUser: (state) => state.user,
        ...getters
    },
    modules: {
        permission
    }
})
