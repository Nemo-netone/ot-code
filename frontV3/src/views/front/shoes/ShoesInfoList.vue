<template>
  <div class="shoes-info">
    <h2 class="page-title">雪地靴咨询</h2>
    <div class="info-container">
      <!-- 第一行 -->
      <el-row :gutter="20" style="margin-bottom: 20px;">
        <el-col :xs="24" :sm="12" :md="8" :lg="6" v-for="item in firstRowData" :key="item.id">
          <div class="info-card" @click="goToDetail(item)">
            <div class="media-wrapper">
              <img :src="item.imageUrl" class="media-content">
            </div>
            <div class="card-content">
              <h3 class="title">{{ item.title }}</h3>
              <p class="description">{{ item.description }}</p>
            </div>
          </div>
        </el-col>
      </el-row>
      <!-- 第二行 -->
      <el-row :gutter="20">
        <el-col :xs="24" :sm="12" :md="8" :lg="6" v-for="item in secondRowData" :key="item.id">
          <div class="info-card" @click="goToDetail(item)">
            <div class="media-wrapper">
              <img :src="item.imageUrl" class="media-content">
            </div>
            <div class="card-content">
              <h3 class="title">{{ item.title }}</h3>
              <p class="description">{{ item.description }}</p>
            </div>
          </div>
        </el-col>
      </el-row>
    </div>
  </div>
</template>

<script>
import { shoesInfoData } from '@/api/mock/shoesInfoData'

export default {
  name: 'ShoesInfoList',
  data() {
    return {
      shoesInfoItems: []
    }
  },
  created() {
    this.shoesInfoItems = shoesInfoData
  },
  computed: {
    firstRowData() {
      return this.shoesInfoItems.slice(0, 4)
    },
    secondRowData() {
      return this.shoesInfoItems.slice(4, 8)
    }
  },
  methods: {
    goToDetail(item) {
      this.$router.push({
        name: 'shoesInfoDetail',
        params: { id: item.id }
      })
    }
  }
}
</script>

<style scoped>
.shoes-info {
  padding: 0;
  margin-top: -20px;
}

.page-title {
  text-align: center;
  margin-bottom: 20px;
  /* font-size: 24px; */
}

.info-container {
  max-width: 1200px;
  margin: 0 auto;
}

.info-card {
  background: white;
  border-radius: 8px;
  box-shadow: 0 2px 12px rgba(0, 0, 0, 0.1);
  cursor: pointer;
}

.media-wrapper {
  position: relative;
  padding-top: 75%;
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
  padding: 15px;
}

.title, .description {
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.title {
  margin: 0;
  font-weight: bold;
}

.description {
  margin-top: 8px;
  color: #666;
}
</style>