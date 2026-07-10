<template>
  <div class="fashion-detail">
    <div class="detail-container">
      <div class="media-section">
        <video v-if="detail.type === 'video'"
               :src="detail.mediaUrl"
               controls
               class="main-media">
        </video>
        <img v-else
             :src="detail.mediaUrl"
             class="main-media">
      </div>
      <div class="content-section">
        <h2 class="detail-title">{{ detail.title }}</h2>
        <div class="detail-content">{{ detail.description }}</div>
      </div>
    </div>
  </div>
</template>

<script>
export default {
  name: 'FashionDetail',
  data() {
    return {
      baseApi: this.$store.state.baseApi,
      detail: {
        id: 1,
        type: 'image',
        mediaUrl: '',
        title: '',
        description: '',
        username: '',
        postTime: ''
      },
      // 模拟数据库数据
      fashionDetails: [
        {
          id: 1,
          type: 'image',
          mediaUrl: 'http://localhost:9191/file/b4ac53ed62c74c298366619399c39f99.jpg',
          title: '春日温柔风穿搭',
          description: '今日分享一套适合约会的温柔风穿搭，充满春天的气息~\n搭配要点：\n1. 选择柔和的米色系\n2. 注意面料的质感\n3. 配饰的点缀很重要',
          username: '穿搭达人',
          postTime: '2024-01-20 14:30'
        },
        {
          id: 2,
          type: 'video',
          mediaUrl: 'https://www.w3schools.com/html/mov_bbb.mp4',
          title: '夏日穿搭技巧',
          description: '3分钟学会清爽夏日穿搭\n要点：\n1. 选择轻薄透气的面料\n2. 注意防晒\n3. 搭配亮色系配饰',
          username: '小红姐姐',
          postTime: '2024-01-21 10:15'
        },
        {
          id: 3,
          type: 'video',
          mediaUrl: 'https://interactive-examples.mdn.mozilla.net/media/cc0-videos/flower.mp4',
          title: '职场穿搭指南',
          description: '教你打造精致职场造型\n重点：\n1. 选择正式但不失时尚的单品\n2. 注重细节搭配\n3. 合适的配饰很重要',
          username: '时尚博主',
          postTime: '2024-01-22 09:30'
        },
        {
          id: 4,
          type: 'image',
          mediaUrl: 'http://localhost:9191/file/b4ac53ed62c74c298366619399c39f99.jpg',
          title: '约会穿搭推荐',
          description: '甜美可爱风约会穿搭\n搭配技巧：\n1. 选择温柔的粉色系\n2. 注意整体协调\n3. 加入可爱元素',
          username: '穿搭小达人',
          postTime: '2024-01-23 15:45'
        }
      ]
    }
  },
  created() {
    const id = parseInt(this.$route.params.id)
    this.fetchDetail(id)
  },
  methods: {
    fetchDetail(id) {
      // 根据 ID 查找对应的详情数据
      // const detail = this.fashionDetails.find(item => item.id === id)
      // if (detail) {
      //   this.detail = detail
      // } else {
      //   // 如果找不到对应的数据，可以跳转到 404 页面或显示错误提示
      //   this.$message.error('未找到对应的内容')
      //   this.$router.push('/fashionStyle')
      // }
      this.request
        .get("/api/fashion/" + id)
        .then((res) => {
          if (res.code === "200") {
            const detail = res.data;
            detail.type = this.getFileType(detail.imgs);
            detail.description = detail.content;
            detail.mediaUrl = this.baseApi + detail.imgs;
            this.detail = detail;
          } else {
            // 如果找不到对应的数据，可以跳转到 404 页面或显示错误提示
            this.$message.error('未找到对应的内容')
            this.$router.push('/fashionStyle')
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
  },
  // 监听路由参数变化，处理用户在详情页面直接修改 URL 的情况
  watch: {
    '$route.params.id': {
      handler(newId) {
        this.fetchDetail(parseInt(newId))
      }
    }
  }
}
</script>

<style scoped>
.fashion-detail {
  padding: 20px;
  background: #f5f7fa;
  min-height: 100vh;
}

.detail-container {
  max-width: 1000px;
  margin: 0 auto;
  background: white;
  border-radius: 8px;
  overflow: hidden;
  box-shadow: 0 2px 12px rgba(0, 0, 0, 0.1);
}

.media-section {
  width: 100%;
  background: #000;
}

.main-media {
  width: 100%;
  max-height: 600px;
  object-fit: contain;
}

.content-section {
  padding: 20px;
}

.user-header {
  display: flex;
  align-items: center;
  margin-bottom: 20px;
}

.user-avatar {
  width: 48px;
  height: 48px;
  border-radius: 50%;
  margin-right: 12px;
}

.user-info {
  flex: 1;
}

.user-info h3 {
  margin: 0;
  font-size: 16px;
}

.post-time {
  margin: 4px 0 0;
  font-size: 12px;
  color: #909399;
}

.detail-title {
  font-size: 24px;
  margin: 0 0 16px;
  color: #303133;
}

.detail-content {
  font-size: 16px;
  line-height: 1.8;
  color: #606266;
  white-space: pre-line;
}
</style> 