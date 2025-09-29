<template>
  <div>

    <!--查找条件容器-->
    <div class="container">
      <!--  带多选功能的基础表格 -->
      <el-table
          :data="tableData"
          border
          class="table"
          ref="multipleTable"
          header-cell-class-name="table-header"
      >
        <!-- 存放多选框-->
        <el-table-column prop="id" label="ID" align="center"></el-table-column>
        <el-table-column prop="name" label="角色名称" align="center"></el-table-column>
        <el-table-column prop="description" label="角色描述" align="center"></el-table-column>
        <el-table-column label="操作" width="150" align="center">
          <template #default="scope">
            <el-button
                type="text"
                icon="el-icon-edit"
                @click="handleEdit(scope.$index, scope.row)"
            >编辑
            </el-button>
          </template>
        </el-table-column>
      </el-table>
      <div class="pagination">
        <el-pagination
            background
            layout="total, prev, pager, next"
            :current-page="query.currentPage"
            :page-size="query.pageSize"
            :total="pageTotal"
            @current-change="handlePageChange"
        ></el-pagination>
      </div>
    </div>

    <!-- 编辑弹出框 -->
    <el-dialog title="编辑" v-model="editVisible" width="30%">
      <el-form ref="form" :model="form" label-width="70px">
        <el-form-item label="ID" v-if="false">
          <el-input v-model="form.id"></el-input>
        </el-form-item>
        <el-form-item label="角色功能" prop="permission">
          <el-tree
              :data="form.treeData"
              ref="editTree"
              v-model="form.treeData"
              node-key="id"
              default-expand-all
              :props="defaultProps"
              show-checkbox
              :check-on-click-node="true"
          >
            <template #default="{ node, data }">
                        <span class="custom-tree-node">
                            <span>{{ node.label }}</span>
                        </span>
            </template>
          </el-tree>
        </el-form-item>
      </el-form>
      <template #footer>
                <span class="dialog-footer">
                    <el-button @click="editVisible = false">取 消</el-button>
                    <el-button type="primary" @click="saveEdit">确 定</el-button>
                </span>
      </template>
    </el-dialog>
  </div>
</template>

<script>
import {searchRole} from "@/api/role";
import {getAllMenu, getMenuIds, saveRoleMenu} from "@/api/menu";

export default {
  name: "roleInfo",
  data() {
    return {
      query: {
        currentPage: 1,
      },
      tableData: [],
      multipleSelection: [],
      delList: [],
      editVisible: false,
      addVisible: false,
      pageTotal: 0,
      form: {},
      addForm: {
        treeData: [],
      },
      defaultProps: {
        children: 'children',
        label: 'name'
      },
      idx: -1,
      id: -1,
      rules: {
        name: [
          {required: true, message: '角色名称不可为空', trigger: 'blur'}
        ],

      },
    };
  },
  created() {
    this.getData();
  },
  methods: {

    getData() {

      searchRole(this.query).then(res => {
        const data = res.data;
        this.tableData = data.records;
        this.pageTotal = data.total;
        this.pageSize = data.size;
      });
    },

    // 编辑操作
    handleEdit(index, row) {
      const _this = this;
      this.idx = index;
      this.form.name = row.name;
      this.form.id = row.id;
      getAllMenu().then(res => {
        _this.form.treeData = JSON.parse(JSON.stringify(res.data))
        // 禁止将管理员的角色分配权限移除
        if (_this.form.id == '1') {
          let treeData = _this.form.treeData
          for (let i = 0; i < treeData.length; i++) {
            if (treeData[i].name == "系统管理") {
              for (let j = 0; j < treeData[i].children.length; j++) {
                if (treeData[i].children[j].name == "角色分配") {
                  treeData[i].children[j].disabled = true
                  break
                }
              }
              break
            }
          }
          _this.form.treeData = treeData
        }
      })
      getMenuIds({"roleId": this.form.id}).then(res => {
        _this.$refs.editTree.setCheckedKeys(res.data)
      })
      this.editVisible = true;
    },

    // 保存编辑
    saveEdit() {
      this.editVisible = false;
      const _this = this
      saveRoleMenu({"id": _this.form.id, "roleMenuList": _this.$refs.editTree.getCheckedKeys()}).then(res => {
        // console.log(res.data)
        _this.getData()
        _this.$message.success(`修改第 ${this.idx + 1} 行成功`);
        this.$router.go(0)
      })
      // this.$message.success(`修改第 ${this.idx + 1} 行成功`);
      // this.$set(this.tableData, this.idx, this.form);
    },
    // 分页导航
    handlePageChange(val) {
      this.query.currentPage = val
      this.getData();
    }
    ,

    setCheckedNodes() {
      let currentCheckNode;

      this.$refs.tree.setCheckedNodes();
    }

  }
};
</script>

<style scoped>
.handle-box {
  margin-bottom: 20px;
}

.handle-select {
  width: 120px;
}

.handle-input {
  width: 200px;
  display: inline-block;
}

.table {
  width: 100%;
  font-size: 14px;
}

.red {
  color: #ff0000;
}

.mr10 {
  margin-right: 10px;
}

.table-td-thumb {
  display: block;
  margin: auto;
  width: 40px;
  height: 40px;
}

</style>
