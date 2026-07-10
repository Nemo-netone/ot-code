<template>
  <div style="width: 1000px; margin: 50px auto">
    <el-form :model="fashion">
      <el-form-item label="标题" label-width="150px">
        <el-input
          v-model="fashion.title"
          autocomplete="off"
          style="width: 80%"
        ></el-input>
      </el-form-item>
      <el-form-item label="文章图片" label-width="150px">
        <el-upload
          class="upload-demo"
          ref="upload"
          :action="baseApi + '/file/upload'"
          :file-list="fileList"
          :on-change="handleChange"
          :limit="1"
          :on-remove="handleRemove"
          :on-success="handleImgSuccess"
          :auto-upload="false"
        >
          <el-button slot="trigger" size="small" type="primary"
            >选取文件</el-button
          >
          <div slot="tip" class="el-upload__tip">
            只能上传一个jpg/png文件，且不超过500kb
          </div>
        </el-upload>
      </el-form-item>
      <el-form-item label="文章内容" label-width="150px">
        <el-input
          type="textarea"
          :rows="15"
          v-model="fashion.content"
          style="width: 80%"
        ></el-input>
      </el-form-item>
      
      <el-form-item label-width="150px">
        <el-button type="success" @click="submit" style="font-size: 20px;">
          提交</el-button>
      </el-form-item>
    </el-form>
  </div>
</template>

<script>
import API from "@/utils/request";
const url = "/api/fashion";
export default {
  name: "FashionInfo",
  data() {
    return {
      baseApi: this.$store.state.baseApi,
      fashion: {
        title: "",
        content: "",
      },
      fileList: [],
    };
  },
  created() {
    if (this.$route.query.fashion) {
      this.fashion = JSON.parse(this.$route.query.fashion);
      console.log('fashion',this.fashion)
      this.fileList = [{ name: "原始图片", url: this.fashion.imgs }];
    }
  },
  methods: {
    /*
    文件上传操作
     */
    handleImgSuccess(res) {
      this.fashion.imgs = res.data;
      this.save();
    },
    handleChange(file, fileList) {
      this.fileList = fileList.slice(-3);
    },
    handleRemove() {
      this.fileList.pop();
    },
    /*
    保存数据操作
     */
    //点击提交按钮
    submit() {
      if (this.fashion.title == undefined || this.fashion.title.trim() == "") {
        this.$message({
          type: "error",
          message: "请输入文章标题",
          showClose: true,
        });
        return false;
      }
      if (
        this.fashion.content == undefined ||
        this.fashion.content.trim() == ""
      ) {
        this.$message({
          type: "error",
          message: "请输入文章内容",
          showClose: true,
        });
        return false;
      }
      if (this.fileList.length === 0) {
        this.$message({
          type: "error",
          message: "请上传图片",
          showClose: true,
        });
        return false;
      }
      // 先上传图片再保存数据
      if (this.fileList[0].status === "ready") {
        this.$refs.upload.submit();
      } else if (this.fileList[0].status === "success") {
        //没有修改初始的图片。直接保存数据
        this.save();
      }
    },
    //保存数据
    save() {
      console.log(this.fashion)
      API.post(url, this.fashion).then((res2) => {
        if (res2.code === "200") {
          this.fashion.id = res2.data;
          this.$router.go(-1);
        } else {
          this.$message({
            type: "error",
            message: res2.msg,
          });
        }
      });
    },
  },
};
</script>

<style scoped>
</style>