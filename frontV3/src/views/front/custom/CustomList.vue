<template>
  <div class="custom-boots-page">
    <!-- 左边：预览图和完成定制按钮 -->
    <div class="preview-section">
      <img :src="previewImage" alt="雪地靴预览" class="preview-image" />
      <button @click="submitCustomization" class="submit-button">
        完成定制
      </button>
    </div>

    <!-- 右边：定制选项 -->
    <div class="customization-section">
      <!-- 鞋帮款式 -->
      <div class="option-group">
        <h3>鞋帮款式</h3>
        <div class="option-images">
          <div
            v-for="style in shoeStyles"
            :key="style.name"
            class="option-item"
            @click="selectShoeStyle(style.value)"
          >
            <img
              :src="style.image"
              :alt="style.name"
              :class="{ selected: selectedShoeStyle === style.value }"
              class="option-image"
            />
            <span class="option-text">{{ style.name }}</span>
          </div>
        </div>
      </div>

      <!-- 鞋底款式 -->
      <div class="option-group">
        <h3>鞋底款式</h3>
        <div class="option-images">
          <div
            v-for="sole in soleStyles"
            :key="sole.name"
            class="option-item"
            @click="selectSoleStyle(sole.value)"
          >
            <img
              :src="sole.image"
              :alt="sole.name"
              :class="{ selected: selectedSoleStyle === sole.value }"
              class="option-image"
            />
            <span class="option-text">{{ sole.name }}</span>
          </div>
        </div>
      </div>

      <!-- 鞋面颜色 -->
      <div class="option-group">
        <h3>鞋面颜色</h3>
        <div class="color-options">
          <div
            v-for="color in upperColors"
            :key="color"
            :style="{ backgroundColor: color }"
            :class="{ selected: selectedUpperColor === color }"
            @click="selectUpperColor(color)"
            class="color-option"
          ></div>
        </div>
      </div>

      <!-- 鞋底颜色 -->
      <div class="option-group">
        <h3>鞋底颜色</h3>
        <div class="color-options">
          <div
            v-for="color in soleColors"
            :key="color"
            :style="{ backgroundColor: color }"
            :class="{ selected: selectedSoleColor === color }"
            @click="selectSoleColor(color)"
            class="color-option"
          ></div>
          <div class="color-option">
            <el-button :class="{ 'is-active-btn': selectSoleColor === 'custom' }" @click="selectSoleColor('custom')">跟随鞋面</el-button>
          </div>
        </div>
      </div>

      <!-- 鞋码选择 -->
      <div class="option-group" style="display: flex;align-items: center;">
        <h3 style="">鞋码：</h3>
        <input
          type="number"
          v-model="selectedSize"
          placeholder="请输入鞋码"
          class="size-input"
          min="20"
          max="48"
          style="width: 50%"
        />
      </div>
    </div>
  </div>
</template>

<script>
import moment from 'moment';
export default {
  data() {
    return {
      // 鞋帮款式选项
      shoeStyles: [
        {
          value: 'db',
          name: "低帮",
          image:
            "http://localhost:9191/file/custom/db.png",
        },
        {
          value: 'zb',
          name: "中帮",
          image:
            "http://localhost:9191/file/custom/zb.png",
        },
      ],
      // 鞋底款式选项
      soleStyles: [
        {
          value: 'pd',
          name: "平底",
          image:
            "http://localhost:9191/file/custom/pd.png",
        },
        {
          value: 'hd',
          name: "厚底",
          image:
            "http://localhost:9191/file/custom/hd.png",
        },
      ],
      // 鞋面颜色选项
      upperColors: [
        "#9A2A2A", // 红色
        "#CFCFCF", // 灰色
        "#CD7F32", // 栗色
        "#988558", // 羚羊棕色
        "#808000", // 绿色
        "#8B008B", // 紫色
        "#80461B", // 棕色
      ],
      // 鞋底颜色选项
      soleColors: [
        "#CD7F32", // 栗色
      ],
      // 当前选中的选项
      selectedShoeStyle: "db",
      selectedSoleStyle: "pd",
      selectedUpperColor: "#9A2A2A", // 默认红色
      selectedSoleColor: "#CD7F32", // 默认栗色
      selectedSize: 35, // 鞋码
    };
  },
  computed: {
    // 根据当前选项生成预览图
    previewImage() {
      // 这里可以根据选中的款式和颜色动态生成预览图
      let upperColor = this.selectedUpperColor.replace('#', '');
      let soleColor = this.selectedSoleColor.replace('#', '');
      if(this.selectedSoleColor == 'custom') {
        soleColor = upperColor;
      } 
      return `http://localhost:9191/file/custom/${this.selectedShoeStyle}-${this.selectedSoleStyle}-${upperColor}-${soleColor}.png`;
    },
  },
  methods: {
    // 选择鞋帮款式
    selectShoeStyle(style) {
      this.selectedShoeStyle = style;
    },
    // 选择鞋底款式
    selectSoleStyle(style) {
      this.selectedSoleStyle = style;
    },
    // 选择鞋面颜色
    selectUpperColor(color) {
      this.selectedUpperColor = color;
    },
    // 选择鞋底颜色
    selectSoleColor(color) {
      this.selectedSoleColor = color;
    },
    // 提交定制
    async submitCustomization() {
      if (!this.selectedSize) {
        this.$message.warning("请选择鞋码！");
        return;
      }

      let upperColor = this.selectedUpperColor.replace('#', '');
      let soleColor = this.selectedSoleColor.replace('#', '');
      if(this.selectedSoleColor == 'custom') {
        soleColor = upperColor;
      } 

      const customizationData = {
        name: "专属定制雪地靴",
        description: "专属定制雪地靴",
        discount: 1,
        createTime: moment().format('YYYY-MM-DD HH:mm:ss'),
        categoryId: 12,
        imgs: `/file/custom/${this.selectedShoeStyle}-${this.selectedSoleStyle}-${upperColor}-${soleColor}.png`,
        standard: this.selectedSize,
        isDelete: true,
        num: 1,
        standard: this.selectedSize,
      };
      this.$message.success("完成定制");

      this.$router.push({
          name: "preOrder",
          query: {
              good: JSON.stringify(customizationData),
              realPrice: 500,
              num: 1,
              standard: this.selectedSize,
          },
      });
    },
  },
};
</script>

<style scoped>
.is-active-btn {
  background-color: #409EFF; /* Element UI的primary颜色 */
  color: white;
}
.custom-boots-page {
  display: flex;
  /* padding: 20px; */
  background-color: #f9f9f9;
  border-radius: 10px;
  box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
}

.preview-section {
  flex: 1;
  margin-right: 20px;
  margin-left: 20px;
  margin-top: 80px;
  display: flex;
  flex-direction: column;
  align-items: center;
}

.preview-image {
  max-width: 100%;
  height: auto;
  border: 1px solid #ccc;
  border-radius: 10px;
  margin-bottom: 20px;
}

.customization-section {
  flex: 1;
  padding: 20px;
  background-color: #fff;
  border-radius: 10px;
  box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
}

.option-group {
  margin-bottom: 20px;
}

.option-group h3 {
  margin-bottom: 10px;
  font-size: 18px;
  color: #333;
}

.option-item {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 8px; /* 图片和文字之间的间距 */
}

.option-text {
  font-size: 14px;
  color: #333;
  text-align: center;
}

.option-images {
  display: flex;
  gap: 10px;
}

.option-image {
  width: 100px;
  height: 100px;
  cursor: pointer;
  border: 2px solid transparent;
  border-radius: 10px;
  transition: border-color 0.3s ease;
}

.option-image.selected {
  border-color: #007bff;
}

.color-options {
  display: flex;
  gap: 10px;
  flex-wrap: wrap;
}

.color-option {
  width: 40px;
  height: 40px;
  cursor: pointer;
  border: 2px solid transparent;
  border-radius: 50%;
  transition: border-color 0.3s ease;
}

.color-option.selected {
  border-color: #007bff;
}

.size-input {
  width: 100%;
  padding: 10px;
  border: 1px solid #ccc;
  border-radius: 5px;
  font-size: 16px;
}

.submit-button {
  width: 200px;
  padding: 12px;
  background-color: #007bff;
  color: #fff;
  border: none;
  border-radius: 25px; /* 圆角按钮 */
  font-size: 16px;
  cursor: pointer;
  transition: background-color 0.3s ease, transform 0.2s ease;
  box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
}

.submit-button:hover {
  background-color: #0056b3;
  transform: translateY(-2px); /* 悬停时轻微上移 */
}

.submit-button:active {
  transform: translateY(0); /* 点击时恢复原位 */
}
</style>