<template>
  <div style='height: 70px; line-height: 50px; border-bottom: 1px solid #4a389b; display: flex ;background:#ffffff;'>
    <img :src="logoUrl" height="65"/>
    <!--    <div style="width: 400px;margin-top: 20px; padding-left: 30px; font-weight: bold; color:#4a389b">云易学习平台</div>-->
    <div style="flex: 1"></div>

    <div style="width: 300px;margin-top: 30px; color:rgba(74,56,155,0.75);font-size: 20px;" @click="ch"> 欢迎登录！

      {{ user.id + "(" + usersType[parseInt(user.userType) - 1] + ")" }}
    </div>

    <div style="width: 120px ;margin-top: 20px;margin-right: 10px ">

      <el-button type="danger" icon="el-icon-back" @click="exit">Exit</el-button>

    </div>

  </div>


</template>

<script>
import {mapActions} from "vuex";

export default {
  name: "Header",
  props: ['user'],
  data() {
    return {
      logoUrl: require("../../assets/logo_aside1.png"),
      usersType: ["管理员", "教师", "学生",],
    }
  },
  created() {

  },
  methods: {
    ...mapActions(['Logout']),

    ch() {
      console.log("Header")
      console.log(this.user)
    },

    exit() {
      this.Logout().then((res) => {
        this.$router.push("/");
      })
    }
  }
}
</script>
<style scoped>
div >>> {
  font-family: ok;
  font-size: 30px;
}

div >>> .el-dropdown {
  color: #4a389b;
}

.el-dropdown-link {
  cursor: pointer;
}

.el-icon-arrow-down {
  font-size: 12px;
}

</style>
