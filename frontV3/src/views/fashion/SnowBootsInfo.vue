<template>
    <div class="snow-boots">
      <h2 class="page-title">雪地靴咨询</h2>
      <div class="image-scroll-container" 
           ref="scrollContainer"
           @mousemove="handleMouseMove"
           @mouseleave="stopScroll">
        <div class="image-wrapper" :style="{ transform: `translateX(${scrollPosition}px)` }">
          <div v-for="item in snowBootsItems" 
               :key="item.id" 
               class="boot-item">
            <div @click="goToDetail(item)">
             <img :src="item.imageUrl" :alt="item.title">
              <div class="boot-info">
                <h3>{{ item.title }}</h3>
                <p>{{ item.description }}</p>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
  </template>
  
  <script>
  import { shoesInfoData } from '@/api/mock/shoesInfoData'

  export default {
    name: 'SnowBootsInfo',
    data() {
      return {
        scrollPosition: 0,
        scrollSpeed: 0,
        scrollInterval: null,
        snowBootsItems: [],
      }
    },
    created() {
      this.snowBootsItems = shoesInfoData;
    },
    methods: {
      handleMouseMove(e) {
        const container = this.$refs.scrollContainer
        const { left, width } = container.getBoundingClientRect()
        const mouseX = e.clientX - left
        const centerX = width / 2
        
        // 计算鼠标位置相对于中心的偏移
        const offset = mouseX - centerX
        
        // 增加滚动速度系数，从0.8改为2
        this.scrollSpeed = (offset / centerX) * 20
        
        if (!this.scrollInterval) {
          this.startScroll()
        }
      },
      
      startScroll() {
        this.scrollInterval = setInterval(() => {
          const container = this.$refs.scrollContainer
          const wrapper = container.querySelector('.image-wrapper')
          const maxScroll = wrapper.scrollWidth - container.clientWidth
          
          // 计算新的滚动位置
          let newPosition = this.scrollPosition - this.scrollSpeed
          
          // 限制滚动范围
          if (newPosition > 0) {
            newPosition = 0
          } else if (newPosition < -maxScroll) {
            newPosition = -maxScroll
          }
          
          this.scrollPosition = newPosition
        }, 16)
      },
       goToDetail(item) {
        this.$router.push({
          name: 'shoesInfoDetail',
          params: { id: item.id }
        })
      },
      
      stopScroll() {
        if (this.scrollInterval) {
          clearInterval(this.scrollInterval)
          this.scrollInterval = null
        }
        this.scrollSpeed = 0
      }
    },
    beforeDestroy() {
      this.stopScroll()
    }
  }
  </script>
  
  <style scoped>
  .snow-boots {
    padding: 20px;
  }
  
  .page-title {
    text-align: center;
    margin-bottom: 20px;
    color: #303133;
  }
  
  .image-scroll-container {
    width: 100%;
    overflow: hidden;
    position: relative;
    padding: 20px 0;
  }
  
  .image-wrapper {
    display: flex;
    transition: transform 0.1s ease-out;
    gap: 20px;
    padding: 0 20px;
  }
  
  .boot-item {
    flex: 0 0 300px;
    border-radius: 8px;
    overflow: hidden;
    box-shadow: 0 2px 12px rgba(0, 0, 0, 0.1);
    transition: transform 0.3s;
  }
  
  .boot-item:hover {
    transform: translateY(-5px);
  }
  
  .boot-item img {
    width: 100%;
    height: 300px;
    object-fit: cover;
  }
  
  .boot-info {
    padding: 15px;
    background: white;
  }
  
  .boot-info h3 {
    margin: 0;
    font-size: 16px;
    color: #303133;
  }
  
  .boot-info p {
    margin: 8px 0 0;
    font-size: 18px;
    color: #f56c6c;
    font-weight: bold;
  }
  </style> 