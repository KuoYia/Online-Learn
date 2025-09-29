<template>
  <el-button type="primary" @click="this.addVisible = true" style="margin-right: 10px">添加用户</el-button>
<!--  <el-upload-->
<!--      class="upload-demo"-->
<!--      ref="upload"-->
<!--      multiple-->
<!--      action=""-->
<!--      style="display:inline;"-->
<!--      :limit="1"-->
<!--      :on-preview="handlePreview"-->
<!--      :on-remove="handleRemove"-->
<!--      :on-change="handleChange"-->
<!--      :http-request="httpRequest"-->
<!--      :file-list="fileList"-->
<!--      :auto-upload="false"-->
<!--  >-->
<!--    <template #trigger>-->
<!--      <el-button size="small" type="primary">选取文件</el-button>-->
<!--    </template>-->
<!--    <el-button-->
<!--        style="margin-left: 10px;"-->
<!--        size="small"-->
<!--        type="success"-->
<!--        @click="submitUpload"-->
<!--        :disabled="fileList.length == 0 ? true : false"-->
<!--    >提交上传-->
<!--    </el-button>-->
<!--  </el-upload>-->
  <el-table :data="tableData" v-loading="loading" stripe style="width: 100%;margin-top: 10px;">
    <el-table-column prop="id" align="center" label="账号"></el-table-column>
    <el-table-column prop="workId" align="center" label="工号"></el-table-column>
    <el-table-column prop="name" align="center" label="姓名"></el-table-column>
    <el-table-column prop="schoolName" align="center" label="学院"></el-table-column>
    <el-table-column align="center" label="操作">
      <template #default="scope">
        <el-button size="mini" type="primary" @click="handleEdit(scope.row)">编辑</el-button>
        <el-popconfirm title="确定删除吗？" @confirm="handleDelete(scope.row.id)">
          <template #reference>
            <el-button size="mini" type="danger">删除</el-button>
          </template>
        </el-popconfirm>
      </template>
    </el-table-column>
  </el-table>
  <div style="text-align: center">
    <el-pagination
        @size-change="handleSizeChange"
        @current-change="handleCurrentChange"
        :current-page="currentPage"
        :page-sizes="[5, 10, 20]"
        :page-size="pageSize"
        layout="total, sizes, prev, pager, next, jumper"
        :total="total">
    </el-pagination>
  </div>

  <el-dialog title="添加用户" v-model="addVisible" width="30%">
    <el-form ref="form" :model="form" label-width="80px">
      <el-form-item label="账号">
        <el-input v-model="form.id"></el-input>
      </el-form-item>
      <el-form-item label="密码">
        <el-input v-model="form.pwd"></el-input>
      </el-form-item>
      <el-form-item label="工号">
        <el-input v-model="form.workId"></el-input>
      </el-form-item>
      <el-form-item label="姓名">
        <el-input v-model="form.name"></el-input>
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
      <el-form-item>
        <el-radio-group v-model="form.userType" fill="#7858C0">
          <el-radio-button label="3">学生</el-radio-button>
          <el-radio-button label="2">教师</el-radio-button>
          <el-radio-button label="1">管理员</el-radio-button>
        </el-radio-group>
      </el-form-item>
      <el-button type="primary" @click="handleadd">立即创建</el-button>
    </el-form>
  </el-dialog>

  <el-dialog title="编辑用户" v-model="editVisible" width="30%">
    <el-form ref="form" :model="editForm" label-width="80px">
      <el-form-item label="账号">
        <el-input v-model="editForm.id" disabled></el-input>
      </el-form-item>
      <el-form-item label="密码">
        <el-input v-model="editForm.pwd"></el-input>
      </el-form-item>
      <el-form-item label="工号">
        <el-input v-model="editForm.workId"></el-input>
      </el-form-item>
      <el-form-item label="姓名">
        <el-input v-model="editForm.name"></el-input>
      </el-form-item>
      <el-form-item label="学院">
        <el-select v-model="editForm.schoolId" class="m-2" placeholder="Select">
          <el-option
              v-for="item in this.school"
              :key="item.schoolId"
              :label="item.name"
              :value="item.schoolId"
          />
        </el-select>
      </el-form-item>
      <el-form-item>
        <el-radio-group v-model="editForm.userType" fill="#7858C0">
          <el-radio-button label="3">学生</el-radio-button>
          <el-radio-button label="2">教师</el-radio-button>
          <el-radio-button label="1">管理员</el-radio-button>
        </el-radio-group>
      </el-form-item>
      <el-button type="primary" @click="handleUpdate">保存修改</el-button>
    </el-form>
  </el-dialog>
</template>

<script>
import request from "@/utils/request";
import fileDownload from "js-file-download";
import E from 'wangeditor'
import {h} from "vue";

let editor
export default {
  name: "CourseHomework",
  data() {
    return {
      fileList: [],
      uploadFileList: [],
      user: {},
      loading: true,
      form: {},
      addVisible: false,
      search: '',
      currentPage: 1,
      pageSize: 10,
      total: 0,
      tableData: [],
      ids: [],
      vis: false,
      detail: {},
      editVisible: false,
      editForm: {},
      school: []
    }
  },
  created() {
    let userStr = sessionStorage.getItem("user")
    this.user = JSON.parse(userStr)
    this.load()
  },
  computed: {},
  methods: {
    httpRequest(param) {
      console.log(param)
      let fileObj = param.file
      let fd = new FormData()
      fd.append('file', fileObj)
      let config = {
        headers: {
          'Content-Type': 'multipart/form-data'
        }
      }
      request.post('/manage/import', fd, config).then(res => {
        if (res.code === '0') {
          this.$message({
            type: "success",
            message: "导入成功"
          })
          this.load()
          this.fileList = []
        } else {
          this.$message({
            type: "error",
            message: res.msg
          })
        }
      })
    },
    submitUpload() {
      this.$refs.upload.submit()
    },
    handleRemove(file, fileList) {
      this.fileList = fileList
    },
    handleChange(file, fileList) {
      this.fileList = fileList
    },
    handlePreview(file) {
      console.log(file)
    },
    handleadd() {
      request.post('/manage/add', null, {
        params: {
          id: this.form.id,
          workId: this.form.workId,
          name: this.form.name,
          schoolId: this.form.schoolId,
          pwd: this.form.pwd,
          userType: this.form.userType,
        }
      }).then(res => {
        if (res.code === '0') {
          this.$message({
            type: "success",
            message: "新增成功"
          })
        } else {
          this.$message({
            type: "error",
            message: res.msg
          })
        }
        this.addVisible = false
        this.form = {}
        this.load()
      })
    },
    handleEdit(row) {
      this.editForm = JSON.parse(JSON.stringify(row))
      this.editVisible = true
    },
    handleUpdate() {
      console.log('this.editForm', this.editForm)
      request.post('/manage/update', null, {
        params: {
          id: this.editForm.id,
          name: this.editForm.name,
          schoolId: this.editForm.schoolId,
          schoolName: this.editForm.schoolName,
          workId: this.editForm.workId,
          pwd: this.editForm.pwd,
          userType: this.editForm.userType,
        }
      }).then(res => {
            if (res.code === '0') {
              this.$message({
                type: "success",
                message: "修改成功"
              })
            } else {
              this.$message({
                type: "error",
                message: res.msg
              })
            }
            this.load() // 刷新表格的数据
          }
      )
      this.editVisible = false
    },
    handleDelete(id) {
      request.post('/manage/delete', null, {params: {id: id}}).then(res => {
            if (res.code === '0') {
              this.$message({
                type: "success",
                message: "删除成功"
              })
            } else {
              this.$message({
                type: "error",
                message: res.msg
              })
            }
            this.load() // 刷新表格的数据
          }
      )
    },
    load() {
      this.loading = true
      request.get("/manage/all", {
        params: {
          pageNum: this.currentPage,
          pageSize: this.pageSize,
        }
      }).then(res => {
        this.loading = false
        this.tableData = res.data.records
        this.total = res.data.total
      })

      request.get("/manage/school/all", {
        params: {
          pageNum: 1,
          pageSize: 100,
        }
      }).then(res => {
        console.log('res.data', res.data.records)
        this.school = res.data.records
      })
    },
    handleSizeChange(pageSize) {   // 改变当前每页的个数触发
      this.pageSize = pageSize
      this.load()
    },
    handleCurrentChange(pageNum) {  // 改变当前页码触发
      this.currentPage = pageNum
      this.load()
    }
  }
}
</script>

<style scoped>

</style>
