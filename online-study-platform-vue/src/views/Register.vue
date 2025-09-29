<template>
  <div class="login" style="width: 100%; height: 100vh; overflow: hidden">
    <div class="login_card" style="width: 400px; margin: 50px auto 20px auto">
      <div style="font-size: 30px; text-align: center; ">
        <img :src="titleUrl" style="width:50%;height: 50%;"/>
      </div>
      <el-form ref="form" :model="form" size="normal" :rules="rules" style="padding: 0 5%  3%  5% ">
        <el-form-item prop="id" label="账号" class="regItem">
          <el-input prefix-icon="el-icon-user-solid" v-model="form.id"></el-input>
        </el-form-item>
        <el-form-item prop="workId" label="学工号" class="regItem">
          <el-input prefix-icon="el-icon-user-solid" v-model="form.workId"></el-input>
        </el-form-item>
        <el-form-item prop="pwd" label="密码" class="regItem">
          <el-input prefix-icon="el-icon-lock" v-model="form.pwd" show-password></el-input>
        </el-form-item>
        <el-form-item prop="confirm" label="确认密码" class="regItem">
          <el-input prefix-icon="el-icon-lock" v-model="form.confirm" show-password></el-input>
        </el-form-item>

        <el-form-item prop="name" label="姓名" class="regItem">
          <el-input prefix-icon="el-icon-user-solid" v-model="form.name"></el-input>
        </el-form-item>
        <el-form-item label="学院">
          <el-select v-model="form.schoolId" class="m-2" placeholder="Select">
            <el-option
                v-for="item in this.school"
                :key="item.schoolId"
                :label="item.name"
                :value="item.schoolId"
            />
          </el-select>
        </el-form-item>

        <div style="text-align: center;margin-bottom: 20px">
          <el-radio-group v-model="form.userType" fill="#7858C0">
            <el-radio-button label="3">学生</el-radio-button>
            <el-radio-button label="2">教师</el-radio-button>
            <el-radio-button label="1">管理员</el-radio-button>
          </el-radio-group>
        </div>
        <el-form-item>
          <el-button style="width: 100%" type="primary" @click="register">注册</el-button>
        </el-form-item>
        <el-form-item>
          <el-button type="text" @click="$router.push('/login')">前往登录 >></el-button>
        </el-form-item>
      </el-form>
    </div>
    <div class="footer">
      <p>Copyright© 2025.&nbsp;&nbsp;&nbsp; 党史学习平台.&nbsp;&nbsp;All rights reserved.</p>
    </div>
  </div>
</template>

<script>
import request from "@/utils/request";

export default {
  name: "Register",
  data() {
    return {
      titleUrl: require("../assets/logo_main.png"),
      form: {userType: '3'},
      school: [
        {schoolId: '1', name: '人工智能与大数据学院'},
        {schoolId: '2', name: '先进制造工程学院'},
        {schoolId: '3', name: '外国语学院'},
      ],
      rules: {
        username: [
          {required: true, message: '请输入用户名', trigger: 'blur'},
        ],
        password: [
          {required: true, message: '请输入密码', trigger: 'blur'},
        ],
        confirm: [
          {required: true, message: '请确认密码', trigger: 'blur'},
        ],
      }
    }
  },
  methods: {
    register() {

      if (this.form.pwd !== this.form.confirm) {
        this.$message({
          type: "error",
          message: '2次密码输入不一致！'
        })
        return
      }

      this.$refs['form'].validate((valid) => {
        if (valid) {
          let account = {
            id: this.form.id,
            pwd: this.form.pwd,
            userType: this.form.userType,
            user: {
              id: this.form.id,
              workId: this.form.workId,
              name: this.form.name,
              schoolId: this.form.schoolId,
              avatar: '',
            }
          }
          request.post("/register", account).then(res => {
            if (res.code === '0') {
              this.$message({
                type: "success",
                message: "注册成功"
              })
              this.$router.push("/login")  //登录成功之后进行页面的跳转，跳转到主页
            } else {
              this.$message({
                type: "error",
                message: res.msg
              })
            }
          })
        }
      })
    }
  }
}
</script>

<style scoped>
@import '../assets/css/style.css';

>>> .el-form-item__label {
  color: #2d2b38;
  font-size: 18px;
}
</style>
