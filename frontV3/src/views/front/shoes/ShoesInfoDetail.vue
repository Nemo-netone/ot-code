<template>
  <div class="shoes-detail">
    <div class="detail-container" v-if="currentInfo">
      <div class="image-section">
        <!-- <img :src="currentInfo.imageUrlList" :alt="currentInfo.title"> -->
        <!-- Element UI 轮播图 -->
        <el-carousel :interval="3000" height="600px">
          <el-carousel-item v-for="(imageUrl, index) in currentInfo.imageUrlList" :key="index">
            <el-image
            style="width: 100%; height: 100%"
            :src="imageUrl"
            fit="fill">
            </el-image>
            <!-- <img :src="imageUrl" :alt="`${currentInfo.title} - Image ${index + 1}`" class="carousel-image" /> -->
          </el-carousel-item>
        </el-carousel>
      </div>
      <div class="content-section">
        <h1>{{ currentInfo.title }}</h1>
        <!-- <div class="info-meta">
          <span class="date">{{ currentInfo.date }}</span>
          <span class="author">{{ currentInfo.author }}</span>
        </div> -->
        <div class="content" v-html="currentInfo.content"></div>
      </div>
    </div>
  </div>
</template>

<script>
import { shoesInfoData } from '@/api/mock/shoesInfoData'

export default {
  name: 'ShoesInfoDetail',
  data() {
    return {
      shoesInfoData: []
    }
  },
  created() {
    this.shoesInfoData = shoesInfoData
  },
  computed: {
    currentInfo() {
      const id = parseInt(this.$route.params.id)
      return this.shoesInfoData.find(item => item.id === id)
    }
  }
}
</script>

<style scoped>
.shoes-detail {
  padding: 20px;
}

.detail-container {
  max-width: 1000px;
  margin: 0 auto;
  background: white;
  border-radius: 8px;
  box-shadow: 0 2px 12px rgba(0, 0, 0, 0.1);
  overflow: hidden;
}

.image-section {
  width: 100%;
  height: 600px;
  overflow: hidden;
}

.image-section img {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.content-section {
  padding: 30px;
}

h1 {
  margin: 0 0 20px;
  font-size: 28px;
  color: #303133;
}

.info-meta {
  margin-bottom: 20px;
  color: #909399;
  font-size: 14px;
}

.info-meta span {
  margin-right: 20px;
}

.content {
  line-height: 1.8;
  color: #606266;
}

.content h2 {
  margin: 24px 0 16px;
  font-size: 22px;
  color: #303133;
}

.content h3 {
  margin: 20px 0 12px;
  font-size: 18px;
  color: #409EFF;
}

.content p {
  margin: 16px 0;
}

.content ul {
  margin: 16px 0;
  padding-left: 20px;
}

.content li {
  margin: 8px 0;
}

.carousel-image {
  width: 100%;
  height: 100%;
  /* object-fit: cover; 让图片覆盖容器，可能会裁剪部分图片 */
  object-fit: contain; /* 让图片完整显示在容器内，可能会有空白 */
}
</style> 