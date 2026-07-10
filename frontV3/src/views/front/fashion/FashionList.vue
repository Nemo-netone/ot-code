<template>
  <div class="fashion-container">
    <div class="fashion-cards">
      <h2 class="page-title">潮流穿搭精选</h2>
      <div class="cards-container">
        <!-- 第一行 -->
        <el-row :gutter="20" style="margin-bottom: 20px;">
          <el-col :xs="24" :sm="12" :md="8" :lg="6" v-for="item in firstRowData" :key="item.id">
            <div class="fashion-card">
              <div class="media-wrapper" @click="handleMediaClick(item)">
                <video v-if="item.type === 'video'" :src="item.mediaUrl" :poster="item.coverUrl" class="media-content"
                  preload="none">
                </video>
                <img v-else :src="item.mediaUrl" class="media-content">
                <div class="play-icon" v-if="item.type === 'video'">
                  <i class="el-icon-video-play"></i>
                </div>
              </div>
              <div class="card-content" @click="goToDetail(item)">
                <h3 class="title">{{ item.title }}</h3>
                <p class="description">{{ item.description }}</p>
              </div>
            </div>
          </el-col>
        </el-row>
        <!-- 第二行 -->
        <el-row :gutter="20">
          <el-col :xs="24" :sm="12" :md="8" :lg="6" v-for="item in secondRowData" :key="item.id">
            <div class="fashion-card">
              <div class="media-wrapper" @click="handleMediaClick(item)">
                <video v-if="item.type === 'video'" :src="item.mediaUrl" :poster="item.coverUrl" class="media-content"
                  preload="none">
                </video>
                <img v-else :src="item.mediaUrl" class="media-content">
                <div class="play-icon" v-if="item.type === 'video'">
                  <i class="el-icon-video-play"></i>
                </div>
              </div>
              <div class="card-content" @click="goToDetail(item)">
                <h3 class="title">{{ item.title }}</h3>
                <p class="description">{{ item.description }}</p>
              </div>
            </div>
          </el-col>
        </el-row>
      </div>

      <!-- 分页器 -->
      <div class="pagination-container">
        <el-pagination
          background
          @current-change="handlePageChange"
          :current-page.sync="currentPage"
          :page-size="pageSize"
          layout="prev, pager, next"
          :total="fashionItems.length">
        </el-pagination>
      </div>

      <!-- 视频播放弹窗 -->
      <el-dialog :visible.sync="dialogVisible" width="70%" :before-close="handleClose" custom-class="video-dialog"
        center>
        <video v-if="currentVideo" :src="currentVideo.mediaUrl" class="dialog-video" controls autoplay>
        </video>
        <div class="video-info" v-if="currentVideo">
          <h3>{{ currentVideo.title }}</h3>
          <p>{{ currentVideo.description }}</p>
        </div>
      </el-dialog>
    </div>
  </div>
</template>

<script>
import { fashionData } from '@/api/mock/fashionData'

export default {
  name: 'FashionCards',
  data() {
    return {
      baseApi: this.$store.state.baseApi,
      currentPage: 1,
      pageSize: 8,
      dialogVisible: false,
      currentVideo: null,
      fashionItems: []
    }
  },
  computed: {
    currentPageData() {
      const start = (this.currentPage - 1) * this.pageSize
      const end = start + this.pageSize
      return this.fashionItems.slice(start, end)
    },
    firstRowData() {
      return this.currentPageData.slice(0, 4)
    },
    secondRowData() {
      return this.currentPageData.slice(4, 8)
    }
  },
  created() {
    this.getFashionData()
  },
  methods: {
    getFashionData() {
      this.request
        .get("/api/fashion/fullPage", {
          params: {
            pageNum: 1,
            pageSize: 1000,
            searchText: this.searchText,
          },
        })
        .then((res) => {
          if (res.code === "200") {
            this.total = res.data.total;
            const records = res.data.records;
            records.forEach(item => {
              item.type = this.getFileType(item.imgs);
              item.description = item.content;
              item.mediaUrl = this.baseApi + item.imgs;
            });
            this.fashionItems = records;
            console.log(this.fashionItems)
          }
        });
    },
    getFileType(fileName) {
      // 获取文件后缀名
      const ext = this.getFileExtension(fileName);
      // 定义常见的图片和视频后缀
      const imageExtensions = ['jpg', 'jpeg', 'png', 'gif', 'bmp'];
      const videoExtensions = ['mp4', 'avi', 'mov', 'wmv', 'flv'];

      if (videoExtensions.includes(ext)) {
        return 'video';
      }  else {
        return 'image'
      }
    },
    getFileExtension(fileName) {
      const parts = fileName.split('.');
      if (parts.length > 1) {
        return parts[parts.length - 1].toLowerCase();
      }
      return '';
    },
    handlePageChange(page) {
      this.currentPage = page
      // 回到顶部
      window.scrollTo({
        top: 0,
        behavior: 'smooth'
      })
    },
    handleMediaClick(item) {
      if (item.type === 'video') {
        this.currentVideo = item
        this.dialogVisible = true
      } else {
        this.goToDetail(item)
      }
    },
    handleClose(done) {
      if (this.currentVideo) {
        const video = document.querySelector('.dialog-video')
        if (video) {
          video.pause()
        }
      }
      this.currentVideo = null
      done()
    },
    goToDetail(item) {
      this.$router.push({
        name: 'fashionDetail',
        params: { id: item.id }
      })
    }
  }
}
</script>

<style scoped>
.fashion-container {
  padding: 0px;
}

.fashion-cards {
  width: 1200px;
  margin: 0 auto;
  position: relative;
}

.page-title {
  text-align: center;
  margin: 0 0 20px;
  font-size: 24px;
}

.cards-container {
  width: 100%;
}

.pagination-container {
  position: absolute;
  right: 0;
  bottom: -50px;
}

:deep(.el-pagination) {
  display: flex;
  flex-direction: column;
  height: 100px;
}

:deep(.el-pager) {
  display: flex;
  flex-direction: column;
}

:deep(.el-pagination button) {
  display: block;
  margin: 5px 0;
}

.fashion-card {
  height: 100%;
  border-radius: 8px;
  background: white;
  box-shadow: 0 2px 12px rgba(0, 0, 0, 0.1);
  overflow: hidden;
  cursor: pointer;
}

.media-wrapper {
  position: relative;
  padding-top: 75%;
  overflow: hidden;
}

.media-content {
  position: absolute;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.card-content {
  padding: 10px;
}

.title {
  margin: 0;
  font-weight: bold;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.description {
  margin: 6px 0 0;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

/* 视频相关样式 */
.play-icon {
  position: absolute;
  top: 50%;
  left: 50%;
  transform: translate(-50%, -50%);
  background: rgba(0, 0, 0, 0.5);
  border-radius: 50%;
  width: 50px;
  height: 50px;
  display: flex;
  align-items: center;
  justify-content: center;
}

.play-icon i {
  color: white;
  font-size: 24px;
}

:deep(.video-dialog) {
  background: #000;
  padding: 0;
}

.dialog-video {
  width: 100%;
  max-height: 80vh;
}

.video-info {
  background: white;
  padding: 20px;
}
</style>