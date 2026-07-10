<template>
  <div class="fashion-style">
    <h2 class="page-title">潮流穿搭</h2>
    <div
      class="carousel-container"
      @mousemove="handleMouseMove"
      @mouseleave="stopAutoPlay"
    >
      <el-carousel
        :interval="0"
        :autoplay="false"
        ref="carousel"
        type="card"
        :initial-index="1"
        height="300px"
      >
        <el-carousel-item v-for="item in fashionItems" :key="item.id">
          <div class="fashion-item" @click="goToDetail(item)">
            <img :src="item.imageUrl" class="fashion-image" />
          </div>
        </el-carousel-item>
      </el-carousel>
    </div>
  </div>
</template>
  
  <script>
export default {
  name: "FashionStyle",
  data() {
    return {
      baseApi: this.$store.state.baseApi,
      autoPlayTimer: null,
      autoPlayDirection: null,
      fashionItems: [],
    };
  },
  created() {
    this.getFashionData();
  },
  methods: {
    getFashionData() {
      this.request
        .get("/api/fashion/fullPage", {
          params: {
            pageNum: 1,
            pageSize: 10,
          },
        })
        .then((res) => {
          if (res.code === "200") {
            this.total = res.data.total;
            const records = res.data.records;
            const resData = [];
            for(let i=0; i<records.length;i++) {
              const item = records[i];
              const type = this.getFileType(item.imgs);
              if(type == 'image') {
                item.imageUrl = this.baseApi + item.imgs;
                resData.push(item)
              }
            }
            console.log(this.baseApi);
            console.log(resData);
            this.fashionItems = resData;
          }
        });
    },
    getFileType(fileName) {
      // 获取文件后缀名
      const ext = this.getFileExtension(fileName);
      // 定义常见的图片和视频后缀
      const imageExtensions = ["jpg", "jpeg", "png", "gif", "bmp"];
      const videoExtensions = ["mp4", "avi", "mov", "wmv", "flv"];

      if (videoExtensions.includes(ext)) {
        return "video";
      } else {
        return "image";
      }
    },
    getFileExtension(fileName) {
      const parts = fileName.split(".");
      if (parts.length > 1) {
        return parts[parts.length - 1].toLowerCase();
      }
      return "";
    },
    handleMouseMove(e) {
      const { clientX } = e;
      const { left, width } = e.currentTarget.getBoundingClientRect();
      const mousePosition = clientX - left;

      // 清除之前的定时器
      if (this.autoPlayTimer) {
        clearInterval(this.autoPlayTimer);
      }

      // 根据鼠标位置决定滚动方向
      if (mousePosition < width / 2) {
        // 鼠标在左半边，向左滚动
        this.startAutoPlay("prev");
      } else {
        // 鼠标在右半边，向右滚动
        this.startAutoPlay("next");
      }
    },
    startAutoPlay(direction) {
      if (this.autoPlayDirection === direction) return;

      this.autoPlayDirection = direction;
      this.autoPlayTimer = setInterval(() => {
        this.$refs.carousel[direction]();
      }, 2000);
    },
    stopAutoPlay() {
      if (this.autoPlayTimer) {
        clearInterval(this.autoPlayTimer);
        this.autoPlayTimer = null;
        this.autoPlayDirection = null;
      }
    },
    goToDetail(item) {
      this.$router.push({
        name: 'fashionDetail',
        params: { id: item.id }
      })
    }
  },
  beforeDestroy() {
    this.stopAutoPlay();
  },
};
</script>
  
  <style scoped>
.fashion-style {
  padding: 20px;
}

.page-title {
  text-align: center;
  margin-bottom: 20px;
  color: #303133;
}

.carousel-container {
  max-width: 1200px;
  margin: 0 auto;
  position: relative;
}

.fashion-item {
  position: relative;
  height: 100%;
  border-radius: 8px;
  overflow: hidden;
}

.fashion-image {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.fashion-info {
  position: absolute;
  bottom: 0;
  left: 0;
  right: 0;
  padding: 15px;
  background: rgba(0, 0, 0, 0.7);
  color: white;
}

.fashion-info h3 {
  margin: 0;
  font-size: 18px;
}

.fashion-info p {
  margin: 8px 0 0;
  font-size: 14px;
  opacity: 0.9;
}

.el-carousel__item {
  border-radius: 8px;
  overflow: hidden;
}
</style> 