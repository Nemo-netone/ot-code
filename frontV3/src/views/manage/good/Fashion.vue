<template>
  <div>
    <div style="padding: 5px 0">
      <el-input v-model="searchText" @keyup.enter.native="load" style="width: 200px"> <i slot="prefix" class="el-input__icon iconfont icon-r-find"></i></el-input>
      
      <br>
      <el-button @click="load" type="primary" style="margin: 5px">
        
        搜索
      </el-button>
      <el-button @click="reset" type="warning" style="margin: 5px">
        
        重置
      </el-button>
      <el-button @click="add" type="success" style="margin: 5px;">
        
        新增
      </el-button>
    </div>

    <el-table :data="tableData" border stripe style="width: 100%">
      <el-table-column prop="id" label="文章id" width="80px"></el-table-column>
      <el-table-column prop="title" label="文章标题"></el-table-column>
      <el-table-column label="商品图片" width="120px">
        <template slot-scope="scope">
          <img :src="baseApi + scope.row.imgs" style="width: 90px;height: 80px">
        </template>
      </el-table-column>
      <el-table-column prop="content" label="文章内容" show-overflow-tooltip>
        <template slot-scope="scope">
          <div class="detail-content">{{ scope.row.content.slice(0,100) }}</div>
        </template>
      </el-table-column>
      <el-table-column
          fixed="right"
          label="操作"
          width="250">
        <template slot-scope="scope">
          <el-button type="primary" style="font-size: 18px;"  @click="edit(scope.row)">
             修改
          </el-button>
          <el-popconfirm
              @confirm="del(scope.row.id)"
              title="确定删除？"
          >
            <el-button type="danger" slot="reference" style="font-size: 18px;margin-left: 10px">
               删除
            </el-button>
          </el-popconfirm>
        </template>
      </el-table-column>
    </el-table>
    <div style="margin-top: 10px">
      <el-pagination
        @size-change="handleSizeChange"
        @current-change="handleCurrentChange"
        :current-page="pageNum"
        :page-size="pageSize"
        :page-sizes="[3, 5, 8, 10]"
        layout="total, sizes, prev, pager, next, jumper"
        :total="total"
      >
      </el-pagination>
    </div>
  </div>
</template>

<script>
import API from '../../../utils/request'
const url = "/api/fashion/"


export default {
  name: "Goods",
  data() {
    return {
      baseApi: this.$store.state.baseApi,
      fileList: [],
      searchText: '',
      user: {},
      tableData: [],
      pageNum: 1,
      pageSize: 5,
      entity: {},
      total: 0,
      dialogFormVisible: false
    };
  },
  created() {
    this.user = localStorage.getItem("user") ? JSON.parse(localStorage.getItem("user")) : {}
    this.load()

  },
  methods: {

    handleSizeChange(pageSize) {
      this.pageSize = pageSize
      this.load()
    },
    handleCurrentChange(pageNum) {
      this.pageNum = pageNum
      this.load()
    },
    load() {
       API.get(url + "fullPage", {
          params: {
            pageNum: this.pageNum,
            pageSize: this.pageSize,
            searchText: this.searchText
          }
       }).then(res => {
          this.tableData = res.data.records
          this.total = res.data.total
          
       })
    },
    reset(){
      this.searchText = '';
      this.load()
    },
    add() {
      this.$router.push("fashionInfo")
    },
    edit(obj) {
      this.entity = JSON.parse(JSON.stringify(obj))
      this.$router.push({name: 'fashionInfo',query:{fashion: JSON.stringify(this.entity)}})
    },
    handleImgSuccess(res){
      this.entity.imgs = res.data;
      API.post(url, this.entity).then(res2 => {
        if (res2.code === '200') {
          this.$message({
            type: "success",
            message: "操作成功"
          })
        } else {
          this.$message({
            type: "error",
            message: res2.msg
          })
        }
        this.load()
        this.dialogFormVisible = false
      })
    },
    save() {
      console.log(this.fileList)
      //上传图片
      if(this.fileList.length!==0){
        console.log('上传中')
        this.$refs.upload.submit();
      }else{
        //不上传图片
        console.log(this.entity)
        API.post(url, this.entity).then(res2 => {
          if (res2.code === '200') {
            this.$message({
              type: "success",
              message: "操作成功"
            })
          } else {
            this.$message({
              type: "error",
              message: res2.msg
            })
          }
          this.load()
          this.dialogFormVisible = false
        })
      }
    },
    del(id) {
      API.delete(url + id).then(res => {
        this.$message({
          type: "success",
          message: "操作成功"
        })
        this.load()
      })
    },
    handleChange(file, fileList){
      this.fileList = fileList.slice(-3);
    },

  }

};
</script>

<style scoped>
.detail-content {
  font-size: 16px;
  line-height: 1.8;
  color: #606266;
  white-space: pre-line;
}
</style>
