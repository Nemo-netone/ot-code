<template>
  <div class="snowboot-customizer">
    <!-- <h1>雪地靴定制</h1> -->
    <!-- 鞋舌款式选择 -->
    <div class="customizer-section">
      <h2>选择鞋帮款式</h2>
      <div class="tongue-options">
        <div
          v-for="(tongue, index) in tongueStyles"
          :key="index"
          :class="['tongue-option', { selected: selectedTongue === index }]"
          @click="selectTongue(index)"
        >
          <img :src="tongue.image" :alt="tongue.name" />
          <p>{{ tongue.name }}</p>
        </div>
      </div>
    </div>

    <!-- 鞋底选择 -->
    <div class="customizer-section">
      <h2>选择鞋底款式</h2>
      <div class="sole-options">
        <div
          v-for="(sole, index) in soleOptions"
          :key="index"
          :class="['sole-option', { selected: selectedSole === index }]"
          @click="selectSole(index)"
        >
          <img :src="sole.image" :alt="sole.name" />
          <p>{{ sole.name }}</p>
        </div>
      </div>
    </div>

    <!-- 颜色选择 -->
    <div class="customizer-section">
      <h2>选择颜色</h2>
      <div class="color-options">
        <div
          v-for="color in colors"
          :key="color"
          :class="['color-option', { selected: selectedColor === color }]"
          :style="{ backgroundColor: color }"
          @click="selectColor(color)"
        ></div>
      </div>
    </div>

    <!-- 预览 -->
    <div class="preview-section">
      <h2>预览</h2>
      <div class="snowboot-preview">
        <el-image style="width: 50%; height: 400px" :src="getSnowbootImage" alt="定制雪地靴" />
      </div>
    </div>
  </div>
</template>

<script>
export default {
  data() {
    return {
      colors: ["#FFFFFF", "#FFD700", "#FF6347", "#008000", "#4682B4", "#800080"],
      selectedColor: "#FFFFFF",
      tongueStyles: [
        { name: "经典款", image: "http://localhost:9191/file/b4ac53ed62c74c298366619399c39f99.jpg" },
        { name: "运动款", image: "http://localhost:9191/file/b4ac53ed62c74c298366619399c39f99.jpg" },
        { name: "时尚款", image: "http://localhost:9191/file/b4ac53ed62c74c298366619399c39f99.jpg" },
      ],
      selectedTongue: 0,
      laceOptions: [
        { name: "白色鞋带", image: "http://localhost:9191/file/8dc5354c7332454796c614bb4a0572fb.jpg" },
        { name: "黑色鞋带", image: "http://localhost:9191/file/8dc5354c7332454796c614bb4a0572fb.jpg" },
        { name: "红色鞋带", image: "http://localhost:9191/file/8dc5354c7332454796c614bb4a0572fb.jpg" },
      ],
      selectedLace: 0,
      soleOptions: [
        { name: "橡胶鞋底", image: "http://localhost:9191/file/0afa4eb1c51943808f6e83cd9ced25e8.jpg" },
        { name: "防滑鞋底", image: "http://localhost:9191/file/0afa4eb1c51943808f6e83cd9ced25e8.jpg" },
      ],
      selectedSole: 0,
      upperOptions: [
        { name: "皮革鞋面", image: "http://localhost:9191/file/b4ac53ed62c74c298366619399c39f99.jpg" },
        { name: "绒面鞋面", image: "http://localhost:9191/file/b4ac53ed62c74c298366619399c39f99.jpg" },
      ],
      selectedUpper: 0,
    };
  },
  computed: {
    getSnowbootImage() {
      // 根据选择的颜色、鞋舌、鞋带、鞋底和鞋面生成对应的图片路径
      const colorCode = this.selectedColor.replace("#", "");
    //   return `path/to/snowboot-${colorCode}-${this.selectedTongue}-${this.selectedLace}-${this.selectedSole}-${this.selectedUpper}.png`;
      return `http://localhost:9191/file/0afa4eb1c51943808f6e83cd9ced25e8.jpg`;
    },
  },
  methods: {
    selectColor(color) {
      this.selectedColor = color;
    },
    selectTongue(index) {
      this.selectedTongue = index;
    },
    selectLace(index) {
      this.selectedLace = index;
    },
    selectSole(index) {
      this.selectedSole = index;
    },
    selectUpper(index) {
      this.selectedUpper = index;
    },
  },
};
</script>

<style scoped>
.snowboot-customizer {
  font-family: Arial, sans-serif;
  text-align: center;
  padding: 20px;
}

.customizer-section {
  margin-bottom: 20px;
}

.color-options {
  display: flex;
  justify-content: center;
  gap: 10px;
}

.color-option {
  width: 50px;
  height: 50px;
  border: 2px solid #ccc;
  border-radius: 50%;
  cursor: pointer;
}

.color-option.selected {
  border-color: #007bff;
}

.tongue-options,
.lace-options,
.sole-options,
.upper-options {
  display: flex;
  justify-content: center;
  gap: 20px;
}

.tongue-option,
.lace-option,
.sole-option,
.upper-option {
  display: flex;
  flex-direction: column;
  align-items: center;
  cursor: pointer;
}

.tongue-option.selected,
.lace-option.selected,
.sole-option.selected,
.upper-option.selected {
  border: 2px solid #007bff;
}

.tongue-option img,
.lace-option img,
.sole-option img,
.upper-option img {
  width: 200px;
  height: 200px;
  object-fit: cover;
}

.preview-section {
  margin-top: 20px;
}

</style>