<template>
    <div class="about-snow-boots">
      <div class="content-container">
        <div class="video-section">
          <video 
            src="http://localhost:9191/file/shoesVideo.mp4"
            class="intro-video"
            controls
            poster="http://localhost:9191/file/shoesVideoCover.jpg">
          </video>
        </div>
        <div class="divider"></div>
        <div class="text-section">
          <h2>关于雪地靴</h2>
          <div class="intro-content">
            <h3>雪地靴的起源</h3>
            <p>雪地靴最早起源于澳大利亚，是牧羊人为了在寒冷天气中保暖而发明的鞋子。经过多年发展，现已成为冬季必备的时尚单品。</p>
            
            <h3>产品特色</h3>
            <ul>
              <li>采用优质羊毛内里，提供卓越保暖效果</li>
              <li>特制防水鞋面，有效防止雨雪侵蚀</li>
              <li>加厚EVA鞋底，提供出色的防滑性能</li>
              <li>精选环保材料，舒适健康无异味</li>
            </ul>
            
            <h3>使用场景</h3>
            <p>雪地靴适用于多种场景：</p>
            <ul>
              <li>冬季日常出行</li>
              <li>滑雪度假活动</li>
              <li>户外徒步旅行</li>
              <li>寒冷天气工作</li>
            </ul>
            
            <h3>搭配建议</h3>
            <p>雪地靴的搭配技巧：</p>
            <ol>
              <li>可搭配紧身牛仔裤，展现修长腿型</li>
              <li>配合oversized毛衣，打造慵懒文艺风</li>
              <li>搭配羽绒服，营造温暖活力感</li>
              <!-- <li>配短裙加厚袜，展现甜美可爱风</li> -->
            </ol>
          </div>
        </div>
      </div>
    </div>
  </template>
  
  <style scoped>
  .about-snow-boots {
    height: calc(100vh - 100px);
    padding: 0px;
    box-sizing: border-box;
    background: white;
    display: flex;
    align-items: center;
  }
  
  .content-container {
    max-width: 1200px;
    margin: 0 auto;
    height: 90%;
    display: flex;
    align-items: center;
  }
  
  .video-section {
    flex: 1.5;
    height: 100%;
    display: flex;
    align-items: center;
  }
  
  .intro-video {
    width: 100%;
    height: auto;
    max-height: 100%;
  }
  
  .divider {
    width: 1px;
    height: 80%;
    background-color: #dcdfe6;
    margin: 0 40px;
  }
  
  .text-section {
    flex: 1;
    height: 100%;
    font-size: 15px;
  }
  
  .text-section h2 {
    margin: 0 0 20px;
    color: #303133;
    font-size: 24px;
  }
  
  .intro-content h3 {
    margin: 10px 0 10px;
    color: #409EFF;
    font-size: 18px;
  }
  
  .intro-content h3:first-child {
    margin-top: 0;
  }
  
  .intro-content p {
    margin: 10px 0;
    line-height: 1.6;
    color: #606266;
  }
  
  .intro-content ul, 
  .intro-content ol {
    margin: 10px 0;
    padding-left: 20px;
    color: #606266;
    line-height: 1.6;
  }
  
  .intro-content li {
    margin: 6px 0;
  }
  </style> 