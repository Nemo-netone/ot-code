<template>
    <div>
        <div class="main-box">
            <div
                id="recommend"
                style="
                    margin-top: 10px;
                    margin-left: 40px;
                    font-size: 28px;
                    font-weight: 600;
                    color: #ff5e5e;
                "
            >
                甄选商品
            </div>
            <div class="gallery-header">
                <div class="right-section">
                    <span class="show-all" @click="goGoodList">显示全部</span>
                    <div class="navigation-arrows">
                    <div class="arrow-wrapper" @click="previousPage" :class="{ disabled: currentPage === 0 }">
                        <i class="el-icon-arrow-left"></i>
                        <div class="arrow-circle"></div>
                    </div>
                    <div class="arrow-wrapper" @click="nextPage" :class="{ disabled: isLastPage }">
                        <i class="el-icon-arrow-right"></i>
                        <div class="arrow-circle"></div>
                    </div>
                    </div>
                </div>
            </div>

            <div style="margin: 20px 40px">
                <el-row :gutter="20">
                    <el-col
                        :span="6"
                        v-for="good in currentImages"
                        :key="good.id"
                        style="margin-bottom: 20px;"
                    >
                        <router-link :to="'goodview/' + good.id">
                            <el-card
                                :body-style="{
                                    padding: '0px',
                                    background: '#e3f5f4',
                                }"
                            >
                                <img
                                    :src="baseApi + good.imgs"
                                    style="width: 100%; height: 200px"
                                />
                                <div style="padding: 5px 10px">
                                    <span style="font-size: 18px;white-space: nowrap; overflow: hidden; text-overflow: ellipsis;"
                                        ><b>{{ good.name.length > 15 ? good.name.slice(0, 13) + '...' : good.name }}</b></span
                                    ><br />
                                    <span style="color: red; font-size: 15px"
                                        ><b>￥{{ good.price }}</b></span
                                    >
                                </div>
                            </el-card>
                        </router-link>
                    </el-col>
                </el-row>
            </div>

            <FashionStyle></FashionStyle>

            <SnowBootsInfo></SnowBootsInfo>
        </div>
    </div>
</template>

<script>
import search from "../../components/Search";
import FashionStyle from '../fashion/FashionStyle.vue'
import SnowBootsInfo from '../fashion/SnowBootsInfo.vue'

export default {
    name: "TopView",
    data() {
        return {
            //轮播图
            carousels: [],
            //推荐商品
            goodall: [],
            baseApi: this.$store.state.baseApi,

            //分类icon，每个icon包含id、value、categories对象数组.category：id，name
            icons: [],
            //搜索内容
            searchText: "",
            currentPage: 0,
            imagesPerPage: 4
        };
    },
    components: {
        search,
        FashionStyle,
        SnowBootsInfo,
    },
    created() {
        this.request
            .get("/api/good")
            .then((res) => {
                if (res.code === "200") {
                    this.goodall = res.data;
                } else {
                    this.$message.error(res.msg);
                }
            })
            .catch((e) => {
                if (e.response == undefined || e.response.data == undefined) {
                    this.$message({
                        showClose: true,
                        message: e,
                        type: "error",
                        duration: 5000,
                    });
                } else {
                    this.$message({
                        showClose: true,
                        message: e.response.data,
                        type: "error",
                        duration: 5000,
                    });
                }
            });
    },
    computed: {
        currentImages() {
            return this.goodall.slice(this.currentPage, this.currentPage+this.imagesPerPage)
        },
        isLastPage() {
            return this.currentPage >= this.goodall.length - this.imagesPerPage;
        }
    },
    methods: {
        handleSearch(text) {
            this.searchText = text;
            this.$router.push({
                path: "/goodList",
                query: { searchText: this.searchText },
            });
        },
        nextPage() {
            if (!this.isLastPage) {
                this.currentPage++
            }
        },
        previousPage() {
        if (this.currentPage > 0) {
            this.currentPage--
            }
        },
        handleImageClick(image) {
            console.log('图片被点击：', image)
        },
        goGoodList() {
            this.$router.push({
                name: 'goodList',
            })
        }
    },
};
</script>

<style scoped>
.main-box {
    background-color: white;
    /* border: white 2px solid; */
    border-radius: 20px;
    padding: 1px 40px;
    /* margin: 5px auto; */
}
.good-menu {
    float: left;
    height: 370px;
    margin-right: 130px;
}
.good-menu li {
    list-style: none;
    overflow: hidden;
    margin-bottom: 35px;
}
.good-menu li a,
span {
    font-size: 20px;
    color: #6c6969;
}
.good-menu a span:hover {
    color: #00b7ff;
}

/* 箭头的样式 */
.arrow {
  position: absolute;
  top: 10px; /* 根据需要调整 */
  background: none;
  border: none;
  cursor: pointer;
  font-size: 24px; /* 根据需要调整 */
  color: white; /* 根据需要调整 */
}

.left-arrow {
  left: 10px; /* 根据需要调整 */
}

.right-arrow {
  right: 10px; /* 根据需要调整 */
}

.image-gallery {
  padding: 20px;
}

.gallery-header {
  display: flex;
  justify-content: flex-end;
  margin-bottom: 20px;
}

.right-section {
  display: flex;
  align-items: center;
  margin-right: 40px;
  gap: 20px;
}

.show-all {
  color: #606266;
  cursor: pointer;
}

.navigation-arrows {
  display: flex;
  gap: 10px;
}

.arrow-wrapper {
  position: relative;
  cursor: pointer;
  margin-left: 10px;
}

.arrow-wrapper.disabled {
  opacity: 0.5;
  cursor: not-allowed;
}

.arrow-wrapper i {
  font-size: 20px;
  color: #409EFF;
  z-index: 2;
  position: relative;
}

.arrow-circle {
  position: absolute;
  top: 50%;
  left: 50%;
  transform: translate(-50%, -50%);
  width: 30px;
  height: 30px;
  background-color: #F2F6FC;
  border-radius: 50%;
  z-index: 1;
}

.images-container {
  margin: 20px 40px;
}

.image-item {
  width: 100%;
  height: 200px;
  overflow: hidden;
}

.el-image {
  width: 100%;
  height: 100%;
  transition: transform 0.3s;
}

.el-image:hover {
  transform: scale(1.05);
}

.image-item a {
  display: block;
  width: 100%;
  height: 100%;
  text-decoration: none;
}
</style>
