/*
 Navicat Premium Data Transfer

 Source Server         : localhost_3306
 Source Server Type    : MySQL
 Source Server Version : 80034
 Source Host           : localhost:3306
 Source Schema         : electronic_mall

 Target Server Type    : MySQL
 Target Server Version : 80034
 File Encoding         : 65001

 Date: 21/05/2025 12:18:49
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for address
-- ----------------------------
DROP TABLE IF EXISTS `address`;
CREATE TABLE `address`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `link_user` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '联系人',
  `link_address` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '地址',
  `link_phone` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '电话',
  `user_id` bigint NULL DEFAULT NULL COMMENT '所属用户',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin COMMENT = '地址表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of address
-- ----------------------------
INSERT INTO `address` VALUES (1, '管理员', '上海市人名广场', '13888888888', 1);
INSERT INTO `address` VALUES (2, 'test001', '河南省焦作市孟州市', '13594684555', 11);

-- ----------------------------
-- Table structure for avatar
-- ----------------------------
DROP TABLE IF EXISTS `avatar`;
CREATE TABLE `avatar`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `type` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `size` bigint NULL DEFAULT NULL,
  `url` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `md5` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin COMMENT = '头像表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of avatar
-- ----------------------------
INSERT INTO `avatar` VALUES (1, 'png', 762, '/avatar/757e5cda81704b998b671da8e311ad2b.png', '8258bab972bad2377b30719c1421500c');

-- ----------------------------
-- Table structure for carousel
-- ----------------------------
DROP TABLE IF EXISTS `carousel`;
CREATE TABLE `carousel`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `good_id` bigint NULL DEFAULT NULL COMMENT '对应的商品id',
  `show_order` int NULL DEFAULT NULL COMMENT '播放顺序',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin COMMENT = '轮播图表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of carousel
-- ----------------------------

-- ----------------------------
-- Table structure for cart
-- ----------------------------
DROP TABLE IF EXISTS `cart`;
CREATE TABLE `cart`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `count` int NULL DEFAULT NULL COMMENT '数量',
  `create_time` datetime NULL DEFAULT NULL COMMENT '加入时间',
  `good_id` bigint NULL DEFAULT NULL COMMENT '商品id',
  `standard` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `user_id` bigint NULL DEFAULT NULL COMMENT '用户id',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 17 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin COMMENT = '购物车表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of cart
-- ----------------------------
INSERT INTO `cart` VALUES (6, 1, '2025-02-17 17:39:22', 18, '35', 1);
INSERT INTO `cart` VALUES (7, 1, '2025-02-17 17:39:34', 16, '35', 1);
INSERT INTO `cart` VALUES (8, 1, '2025-02-17 17:59:26', 4, '35', 1);
INSERT INTO `cart` VALUES (9, 1, '2025-02-17 18:01:38', 4, '36', 1);
INSERT INTO `cart` VALUES (12, 1, '2025-03-22 14:28:29', 4, '35', 1);

-- ----------------------------
-- Table structure for category
-- ----------------------------
DROP TABLE IF EXISTS `category`;
CREATE TABLE `category`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '类别名称',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 24 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin COMMENT = '分类表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of category
-- ----------------------------
INSERT INTO `category` VALUES (1, '女装');
INSERT INTO `category` VALUES (2, '男装');
INSERT INTO `category` VALUES (10, '运动鞋');
INSERT INTO `category` VALUES (11, '休闲鞋');
INSERT INTO `category` VALUES (12, '靴子');
INSERT INTO `category` VALUES (13, '办公用品');
INSERT INTO `category` VALUES (14, '书籍');
INSERT INTO `category` VALUES (15, '笔记本');
INSERT INTO `category` VALUES (16, '手机');
INSERT INTO `category` VALUES (17, '平板电脑');
INSERT INTO `category` VALUES (18, '烹饪食材');
INSERT INTO `category` VALUES (19, '白酒');
INSERT INTO `category` VALUES (20, '茶叶');
INSERT INTO `category` VALUES (21, '咖啡');
INSERT INTO `category` VALUES (22, '宠物用品');
INSERT INTO `category` VALUES (23, '宠物饲料');

-- ----------------------------
-- Table structure for fashion
-- ----------------------------
DROP TABLE IF EXISTS `fashion`;
CREATE TABLE `fashion`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `imgs` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `create_time` datetime NULL DEFAULT NULL,
  `is_delete` tinyint NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 23 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of fashion
-- ----------------------------
INSERT INTO `fashion` VALUES (1, '秋季穿搭', '秋季穿搭\n1.穿搭\n2.鞋子\n3.衣服', '/file/9fd2a7c1dc9d4f1eb5f8fb8a9ea8d74a.png', '2025-02-17 14:54:51', 1);
INSERT INTO `fashion` VALUES (2, '5g入秋_我们在穿搭上默契满分', '秋冬季节，恋人们总是喜欢选择一些温暖又有时尚感的情侣装，既能展现甜蜜的默契，又能保持舒适的穿着感。而在这个季节里，橙色弹力靴与棕色系衣服的搭配，绝对是引领潮流的一对“绝配”。\n\n1. 橙色弹力靴：打破沉闷，增添活力\n橙色作为秋冬季节的暖色调，给人一种温暖、活力的感觉。在一身沉稳的棕色系情侣装中，橙色弹力靴不仅能为整体造型增加色彩点缀，还能打破冬季常见的沉闷氛围。其独特的弹力设计，既保证了舒适性，又能勾勒出双腿线条，穿上后让人走路带风，时尚感满满。\n\n2. 棕色系衣服：温暖大地色系的浪漫\n棕色系作为秋冬季节最经典的颜色之一，散发着浓浓的温暖气息。情侣装通常采用一色调或相近的色调来体现和谐与默契，而棕色系恰到好处地展现了这种平衡感。从深棕色到浅驼色，再到柔和的米色，温暖又大气，棕色调的衣服不仅能突显肌肤的温润感，还给人一种低调又优雅的感觉。\n\n无论是情侣款的棕色羊毛大衣，还是温暖的棕色毛衣，搭配上这双橙色弹力靴，整个造型瞬间充满了秋冬的浪漫情怀。\n\n3. 情侣搭配的小心机：颜色协调但不失亮点\n橙色弹力靴与棕色系的衣服组合，巧妙地在情侣装中增添了一些小心机。尽管整体保持了温暖且和谐的色调，但通过橙色靴子的亮眼设计，搭配的情侣服饰就不再单调。你们可以选择简单的棕色外套，内搭一件橙色元素的围巾或配饰，或者通过一条橙色的小包包来呼应鞋子，形成整体搭配的统一感。\n\n4. 场景与搭配建议\n这种配色的情侣装特别适合秋冬季节的约会，尤其是在咖啡馆、街头散步或者周末旅行时。男方可以选择一件棕色系的羊毛大衣搭配橙色弹力靴，而女方则可以穿一条棕色系的呢子裙搭配橙色靴子，完美展现甜蜜的情侣风。\n\n不仅如此，这样的搭配也适合日常的街头潮流，既可以体现情侣间的亲密感，又不失个人的时尚态度。\n\n5. 搭配技巧：细节是关键\n在这种橙色与棕色的搭配中，配件也是不可忽视的细节。比如，选择一条具有棕色元素的围巾，或者佩戴一个橙色小包，能够有效提升整体造型的层次感与时尚感。而对于发型、妆容，也可以选择温暖自然的妆容，柔和的发型更能与这种温暖的色调相契合。', '/file/456763f6f568473fb16c6b40fcbc3126.jpg', '2025-02-17 16:53:10', 0);
INSERT INTO `fashion` VALUES (3, 'ins博主穿搭｜还是这双最保暖', 'ins博主穿搭｜还是这双最保暖', '/file/73fd40478bf1454a83572401b4638c07.jpg', '2025-02-17 16:54:34', 0);
INSERT INTO `fashion` VALUES (4, 'ins博主穿搭｜还是这双最保暖', 'ins博主穿搭｜还是这双最保暖', '/file/cc0253194e4c4b09b67de2409bc9a144.jpg', '2025-02-17 16:54:45', 0);
INSERT INTO `fashion` VALUES (5, 'ins博主穿搭｜还是这双最保暖', 'ins博主穿搭｜还是这双最保暖', '/file/d4cf211ca76941dc957312e691fd2d97.jpg', '2025-02-17 16:54:51', 0);
INSERT INTO `fashion` VALUES (6, 'ins博主穿搭｜还是这双最保暖', 'ins博主穿搭｜还是这双最保暖', '/file/9fe7d26f011b47f6b5068f44deb66389.jpg', '2025-02-17 16:54:59', 0);
INSERT INTO `fashion` VALUES (7, 'ins博主穿搭｜还是这双最保暖', 'ins博主穿搭｜还是这双最保暖', '/file/8d023a06964348b2b8389115f5757cf5.jpg', '2025-02-17 16:55:08', 0);
INSERT INTO `fashion` VALUES (8, 'ins博主穿搭｜还是这双最保暖', 'ins博主穿搭｜还是这双最保暖', '/file/d85de7a5c0f54ed1bd579d93f42b36cf.jpg', '2025-02-17 16:55:15', 0);
INSERT INTO `fashion` VALUES (9, 'ins博主穿搭｜还是这双最保暖', 'ins博主穿搭｜还是这双最保暖', '/file/3d30243802244518917317f459bd5894.jpg', '2025-02-17 16:55:24', 0);
INSERT INTO `fashion` VALUES (10, 'ins博主穿搭｜还是这双最保暖', 'ins博主穿搭｜还是这双最保暖', '/file/cd6d44b99e4049dfa3558cd16a0401ae.jpg', '2025-02-17 16:55:38', 0);
INSERT INTO `fashion` VALUES (11, '12套穿搭合集_北方博主保暖是基础呀', '12套穿搭合集_北方博主保暖是基础呀', '/file/c0ab9c1a058444cfa1d350d65cf03b0d.jpg', '2025-02-17 16:55:59', 0);
INSERT INTO `fashion` VALUES (12, '12套穿搭合集_北方博主保暖是基础呀', '12套穿搭合集_北方博主保暖是基础呀', '/file/222d42dceda145c4af450c77662e4b61.jpg', '2025-02-17 16:56:06', 0);
INSERT INTO `fashion` VALUES (13, '12套穿搭合集_北方博主保暖是基础呀', '12套穿搭合集_北方博主保暖是基础呀', '/file/c039052db76f4255b144a91f819fa250.jpg', '2025-02-17 16:57:35', 0);
INSERT INTO `fashion` VALUES (14, '12套穿搭合集_北方博主保暖是基础呀', '12套穿搭合集_北方博主保暖是基础呀', '/file/b2412f0c53ca4db2843699283808723f.jpg', '2025-02-17 16:57:40', 0);
INSERT INTO `fashion` VALUES (15, '12套穿搭合集_北方博主保暖是基础呀', '12套穿搭合集_北方博主保暖是基础呀', '/file/a877797685c442a88552c207353db2e3.jpg', '2025-02-17 16:57:45', 0);
INSERT INTO `fashion` VALUES (16, '12套穿搭合集_北方博主保暖是基础呀', '12套穿搭合集_北方博主保暖是基础呀', '/file/1f6183cce10f4d14b69066b94e1227af.jpg', '2025-02-17 16:57:50', 0);
INSERT INTO `fashion` VALUES (17, '12套穿搭合集_北方博主保暖是基础呀', '12套穿搭合集_北方博主保暖是基础呀', '/file/6d4fb8efd0cf44109bc4a6ef6dcdf8d8.jpg', '2025-02-17 16:57:56', 0);
INSERT INTO `fashion` VALUES (18, '今年的雪地靴如何搭？', '今年的雪地靴如何搭？', '/file/741ae0e95c0b4d5c81c193d6f80eb8b5.jpg', '2025-02-17 16:58:15', 1);
INSERT INTO `fashion` VALUES (19, '今年的雪地靴如何搭？', '今年的雪地靴如何搭？', '/file/37b8536b297e4077a92fe471aff3138f.jpg', '2025-02-17 16:58:23', 1);
INSERT INTO `fashion` VALUES (20, 'ins博主穿搭｜还是这双最保暖', 'ins博主穿搭｜还是这双最保暖', '/file/cbd1c9ae93cf47be9a4c4f519af26b42.jpg', '2025-02-17 17:09:27', 1);
INSERT INTO `fashion` VALUES (21, 'ins博主穿搭｜还是这双最保暖', 'ins博主穿搭｜还是这双最保暖', '/file/16e2fbe0968e4866a5fa1388cd20bdb1.jpg', '2025-02-17 17:09:38', 0);
INSERT INTO `fashion` VALUES (22, '撒大苏打', '的法国士大夫', '/file/f837f3e5a1574bc8a8c332d16869abe2.jpg', '2025-02-17 18:20:38', 1);

-- ----------------------------
-- Table structure for good
-- ----------------------------
DROP TABLE IF EXISTS `good`;
CREATE TABLE `good`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '商品名称',
  `description` varchar(1600) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '描述',
  `discount` double(10, 2) NOT NULL DEFAULT 1.00 COMMENT '折扣',
  `sales` bigint NOT NULL DEFAULT 0 COMMENT '销量',
  `sale_money` double(10, 2) NULL DEFAULT 0.00 COMMENT '销售额',
  `category_id` bigint NULL DEFAULT NULL COMMENT '分类id',
  `imgs` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '商品图片',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `recommend` tinyint(1) NOT NULL DEFAULT 0 COMMENT '是否推荐。0不推荐，1推荐',
  `is_delete` tinyint(1) NOT NULL DEFAULT 0 COMMENT '是否删除，0未删除，1删除',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 31 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin COMMENT = '商品表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of good
-- ----------------------------
INSERT INTO `good` VALUES (1, '雪地靴1', '雪地靴1', 1.00, 1, 100.00, 12, '/file/9ba24a6c653441bf9e2c784a09c84111.png', '2025-02-17 14:53:23', 1, 1);
INSERT INTO `good` VALUES (2, '专属定制雪地靴', '专属定制雪地靴', 1.00, 1, 500.00, 12, '/file/custom/zb-pd-808000-808000.png', '2025-02-17 15:07:00', 0, 1);
INSERT INTO `good` VALUES (3, '高帮女神靴', '冬日里的美拉德 好穿舒适 时髦洋气 主推栗色 ', 1.00, 0, 0.00, 12, '/file/0f305e716e6044aa8a94100f23aa35ae.jpg', '2025-02-17 16:27:23', 1, 1);
INSERT INTO `good` VALUES (4, '阿尔派雪地靴', '阿尔派雪地靴采用缝线工艺，鞋更立体。', 1.00, 6, 900.00, 12, '/file/c7e4115615764567b6f2b5e17279fa3e.jpg', '2025-02-17 16:30:06', 1, 0);
INSERT INTO `good` VALUES (5, '雪地靴星拖', '暖和，冬天穿久了也不臭脚，完美冬日拖鞋', 1.00, 0, 0.00, 12, '/file/fe0ea17b4b2545cf8fbc7e6156b852c1.jpg', '2025-02-17 16:33:29', 1, 0);
INSERT INTO `good` VALUES (6, '黑色雪地靴弹力靴', '时尚款式雪地靴， 这价格性价比也很高了，值得购买', 1.00, 0, 0.00, 12, '/file/944a2b836857448cbf01a02951cc8941.jpg', '2025-02-17 16:38:07', 1, 0);
INSERT INTO `good` VALUES (7, '阿尔派拖鞋', '阿尔派拖鞋休闲百搭，适合在家里穿', 1.00, 1, 100.00, 12, '/file/ad4c2aeaf40b4757ac40491c02742bf5.jpg', '2025-02-17 16:39:59', 1, 0);
INSERT INTO `good` VALUES (8, '高筒弹力靴', '温暖冬日必备！软绵绵的内里，穿上就不想脱', 1.00, 0, 0.00, 12, '/file/1de3774386e54a0da30207a3a38cf4c5.jpg', '2025-02-17 16:43:36', 0, 0);
INSERT INTO `good` VALUES (9, '双丝带雪地靴', '冬天的温暖包裹感，脚感超软，走路不累！', 1.00, 0, 0.00, 12, '/file/b74264d2da754fe8be2a7311c722aa7b.jpg', '2025-02-17 16:44:13', 0, 0);
INSERT INTO `good` VALUES (10, '木扣雪地靴', '简约大气的设计，轻松搭配各种冬季穿搭！', 1.00, 0, 0.00, 12, '/file/4081548ba8ff4927b1438cdbcbef898d.jpg', '2025-02-17 16:44:50', 0, 0);
INSERT INTO `good` VALUES (11, '高筒人鱼靴', '高帮设计，包裹感强，穿着舒适又保暖！', 1.00, 0, 0.00, 12, '/file/a3e5b6f8f61c4dc78c1c716d1828317d.jpg', '2025-02-17 16:46:01', 0, 0);
INSERT INTO `good` VALUES (12, '美丽杨拖鞋', '软萌的雪地靴，给你冬季加倍的温暖和舒适！', 1.00, 0, 0.00, 12, '/file/0441f9c883da4fa0a9b750e2f2bdd8a3.jpg', '2025-02-17 16:46:31', 0, 0);
INSERT INTO `good` VALUES (13, '小贝雪地靴', '经典款雪地靴，轻松搭配牛仔裤或裙子，超好看！', 1.00, 0, 0.00, 12, '/file/352a3c304e6544e79f1a6d40ef5da142.jpg', '2025-02-17 16:46:56', 0, 0);
INSERT INTO `good` VALUES (14, '轮胎底雪地靴', '防滑底设计，走路更稳，冬天再也不怕滑倒！', 1.00, 0, 0.00, 12, '/file/24df9c9d9a48472a9a4ca323c875138e.jpg', '2025-02-17 16:47:24', 1, 0);
INSERT INTO `good` VALUES (15, '翻毛雪地靴', '穿上它，立马告别寒冷，温暖一整天！', 1.00, 0, 0.00, 12, '/file/4a77c9edf2fe46a2974e858787a51dd0.jpg', '2025-02-17 16:47:57', 1, 0);
INSERT INTO `good` VALUES (16, '黑色木扣', '经典深色系，百搭又耐脏，冬天出门必备！', 1.00, 0, 0.00, 12, '/file/e66b53eb15ac4a94ba44ad982eb3f0d1.jpg', '2025-02-17 16:48:25', 1, 0);
INSERT INTO `good` VALUES (17, '民族风', '丝绒质感外表，软绵内里，走出舒适与时尚！', 1.00, 1, 140.00, 12, '/file/9bd2751ba169420790ee2470eb4830e7.jpg', '2025-02-17 16:48:53', 1, 0);
INSERT INTO `good` VALUES (18, '侧拉链雪地靴', '纯色设计，搭配任何衣服都好看，温暖不将就！', 1.00, 3, 450.00, 12, '/file/b5ed416646644f94b916e8a9cb5ceb36.jpg', '2025-02-17 16:49:23', 1, 0);
INSERT INTO `good` VALUES (19, '专属定制雪地靴', '专属定制雪地靴', 1.00, 1, 500.00, 12, '/file/custom/db-hd-CFCFCF-CFCFCF.png', '2025-02-17 17:40:57', 0, 1);
INSERT INTO `good` VALUES (20, '专属定制雪地靴', '专属定制雪地靴', 1.00, 1, 500.00, 12, '/file/custom/zb-hd-8B008B-CD7F32.png', '2025-02-17 18:14:43', 0, 1);
INSERT INTO `good` VALUES (21, '雪地靴啦啦啦', '拉啊拉啊了', 1.00, 0, 0.00, 12, '/file/c7e4115615764567b6f2b5e17279fa3e.jpg', '2025-02-17 18:18:54', 0, 1);
INSERT INTO `good` VALUES (22, '专属定制雪地靴', '专属定制雪地靴', 1.00, 1, 500.00, 12, '/file/custom/zb-hd-CFCFCF-CFCFCF.png', '2025-04-06 21:24:46', 0, 1);
INSERT INTO `good` VALUES (23, '博肯鞋', '这双博肯鞋是夏天必备！', 1.00, 0, 0.00, 12, '/file/22f880872754413eb5d35502ae960ec6.webp', '2025-04-06 21:28:12', 0, 1);
INSERT INTO `good` VALUES (24, '博肯', '这双博肯是夏天必备', 1.00, 0, 0.00, 12, '/file/da66a9b4425b49b3b9dca3d600b2a75b.png', '2025-04-06 21:29:43', 0, 1);
INSERT INTO `good` VALUES (25, '博肯鞋测试修改', '这双博肯是夏天必备！！', 1.00, 0, 0.00, 12, '/file/da66a9b4425b49b3b9dca3d600b2a75b.png', '2025-04-30 21:53:46', 0, 1);
INSERT INTO `good` VALUES (26, '博肯鞋测试修改', '这双博肯鞋是夏日必备！！', 1.00, 0, 0.00, 12, '/file/da66a9b4425b49b3b9dca3d600b2a75b.png', '2025-04-30 22:12:40', 0, 0);
INSERT INTO `good` VALUES (27, '专属定制雪地靴', '专属定制雪地靴', 1.00, 1, 500.00, 12, '/file/custom/db-hd-CFCFCF-CD7F32.png', '2025-04-30 22:17:24', 0, 1);
INSERT INTO `good` VALUES (28, '专属定制雪地靴', '专属定制雪地靴', 1.00, 1, 500.00, 12, '/file/custom/db-hd-CFCFCF-CD7F32.png', '2025-05-08 20:27:15', 0, 1);
INSERT INTO `good` VALUES (29, '专属定制雪地靴', '专属定制雪地靴', 1.00, 1, 500.00, 12, '/file/custom/db-pd-CFCFCF-CFCFCF.png', '2025-05-08 20:33:23', 0, 1);
INSERT INTO `good` VALUES (30, 'ceshi', 'ceshi', 1.00, 0, 0.00, 12, '/file/49f7512f572f4ed4a830b8b005488d45.png', '2025-05-08 20:35:12', 0, 1);

-- ----------------------------
-- Table structure for good_standard
-- ----------------------------
DROP TABLE IF EXISTS `good_standard`;
CREATE TABLE `good_standard`  (
  `good_id` bigint NULL DEFAULT NULL COMMENT '商品id',
  `value` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '规格',
  `price` decimal(10, 2) NULL DEFAULT NULL COMMENT '价格',
  `store` bigint NULL DEFAULT NULL COMMENT '库存'
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin COMMENT = '商品规格表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of good_standard
-- ----------------------------
INSERT INTO `good_standard` VALUES (1, '38', 100.00, 9);
INSERT INTO `good_standard` VALUES (2, '40', 500.00, 0);
INSERT INTO `good_standard` VALUES (4, '35', 150.00, 10);
INSERT INTO `good_standard` VALUES (4, '36', 150.00, 4);
INSERT INTO `good_standard` VALUES (4, '37', 150.00, 10);
INSERT INTO `good_standard` VALUES (4, '38', 150.00, 10);
INSERT INTO `good_standard` VALUES (4, '39', 150.00, 10);
INSERT INTO `good_standard` VALUES (3, '35', 150.00, 10);
INSERT INTO `good_standard` VALUES (5, '35', 150.00, 10);
INSERT INTO `good_standard` VALUES (6, '35', 150.00, 10);
INSERT INTO `good_standard` VALUES (6, '36', 150.00, 10);
INSERT INTO `good_standard` VALUES (6, '37', 150.00, 10);
INSERT INTO `good_standard` VALUES (7, '35', 100.00, 9);
INSERT INTO `good_standard` VALUES (8, '35', 150.00, 10);
INSERT INTO `good_standard` VALUES (9, '35', 100.00, 10);
INSERT INTO `good_standard` VALUES (10, '35', 150.00, 10);
INSERT INTO `good_standard` VALUES (11, '35', 160.00, 10);
INSERT INTO `good_standard` VALUES (12, '35', 150.00, 10);
INSERT INTO `good_standard` VALUES (13, '35', 140.00, 10);
INSERT INTO `good_standard` VALUES (14, '35', 180.00, 10);
INSERT INTO `good_standard` VALUES (16, '35', 140.00, 10);
INSERT INTO `good_standard` VALUES (17, '35', 140.00, 9);
INSERT INTO `good_standard` VALUES (18, '35', 150.00, 7);
INSERT INTO `good_standard` VALUES (19, '35', 500.00, 0);
INSERT INTO `good_standard` VALUES (20, '35', 500.00, 0);
INSERT INTO `good_standard` VALUES (21, '36', 150.00, 10);
INSERT INTO `good_standard` VALUES (15, '35', 120.00, 0);
INSERT INTO `good_standard` VALUES (22, '35', 500.00, 0);
INSERT INTO `good_standard` VALUES (23, '35', 130.00, 10);
INSERT INTO `good_standard` VALUES (24, '35', 1000.00, 10);
INSERT INTO `good_standard` VALUES (25, '35', 150.00, 10);
INSERT INTO `good_standard` VALUES (26, '35', 150.00, 10);
INSERT INTO `good_standard` VALUES (27, '35', 500.00, 0);
INSERT INTO `good_standard` VALUES (28, '36', 500.00, 0);
INSERT INTO `good_standard` VALUES (29, '36', 500.00, 0);
INSERT INTO `good_standard` VALUES (30, '35', 10.00, 10);

-- ----------------------------
-- Table structure for icon
-- ----------------------------
DROP TABLE IF EXISTS `icon`;
CREATE TABLE `icon`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `value` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '图标的识别码',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 22 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin COMMENT = '图标表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of icon
-- ----------------------------
INSERT INTO `icon` VALUES (1, '&#xe600;');
INSERT INTO `icon` VALUES (15, '&#xe617;');
INSERT INTO `icon` VALUES (16, '&#xe709;');
INSERT INTO `icon` VALUES (17, '&#xe601;');
INSERT INTO `icon` VALUES (18, '&#xe618;');
INSERT INTO `icon` VALUES (19, '&#xe602;');
INSERT INTO `icon` VALUES (21, '&#xe606;');

-- ----------------------------
-- Table structure for icon_category
-- ----------------------------
DROP TABLE IF EXISTS `icon_category`;
CREATE TABLE `icon_category`  (
  `category_id` bigint NOT NULL COMMENT '分类id',
  `icon_id` bigint NOT NULL COMMENT '图标id',
  PRIMARY KEY (`category_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin COMMENT = '商品分类 - 图标关联表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of icon_category
-- ----------------------------
INSERT INTO `icon_category` VALUES (1, 1);
INSERT INTO `icon_category` VALUES (2, 1);
INSERT INTO `icon_category` VALUES (10, 15);
INSERT INTO `icon_category` VALUES (11, 15);
INSERT INTO `icon_category` VALUES (12, 15);
INSERT INTO `icon_category` VALUES (13, 16);
INSERT INTO `icon_category` VALUES (14, 16);
INSERT INTO `icon_category` VALUES (15, 17);
INSERT INTO `icon_category` VALUES (16, 17);
INSERT INTO `icon_category` VALUES (17, 17);
INSERT INTO `icon_category` VALUES (18, 18);
INSERT INTO `icon_category` VALUES (19, 19);
INSERT INTO `icon_category` VALUES (20, 19);
INSERT INTO `icon_category` VALUES (21, 19);
INSERT INTO `icon_category` VALUES (22, 21);
INSERT INTO `icon_category` VALUES (23, 21);

-- ----------------------------
-- Table structure for order_goods
-- ----------------------------
DROP TABLE IF EXISTS `order_goods`;
CREATE TABLE `order_goods`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `order_id` bigint NULL DEFAULT NULL COMMENT '订单id',
  `good_id` bigint NULL DEFAULT NULL COMMENT '商品id',
  `count` int NULL DEFAULT NULL COMMENT '数量',
  `standard` varchar(1600) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '规格',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 19 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of order_goods
-- ----------------------------
INSERT INTO `order_goods` VALUES (1, 1, 1, 1, '38');
INSERT INTO `order_goods` VALUES (2, 2, 2, 1, '40');
INSERT INTO `order_goods` VALUES (3, 3, 4, 1, '36');
INSERT INTO `order_goods` VALUES (4, 4, 18, 1, '35');
INSERT INTO `order_goods` VALUES (5, 5, 19, 1, '35');
INSERT INTO `order_goods` VALUES (6, 6, 4, 1, '36');
INSERT INTO `order_goods` VALUES (7, 7, 4, 1, '36');
INSERT INTO `order_goods` VALUES (8, 8, 4, 3, '36');
INSERT INTO `order_goods` VALUES (9, 9, 20, 1, '35');
INSERT INTO `order_goods` VALUES (10, 10, 17, 1, '35');
INSERT INTO `order_goods` VALUES (11, 11, 18, 1, '35');
INSERT INTO `order_goods` VALUES (12, 12, 15, 1, '35');
INSERT INTO `order_goods` VALUES (13, 13, 22, 1, '35');
INSERT INTO `order_goods` VALUES (14, 14, 7, 1, '35');
INSERT INTO `order_goods` VALUES (15, 15, 18, 1, '35');
INSERT INTO `order_goods` VALUES (16, 16, 27, 1, '35');
INSERT INTO `order_goods` VALUES (17, 17, 28, 1, '36');
INSERT INTO `order_goods` VALUES (18, 18, 29, 1, '36');

-- ----------------------------
-- Table structure for standard
-- ----------------------------
DROP TABLE IF EXISTS `standard`;
CREATE TABLE `standard`  (
  `goodId` bigint NOT NULL COMMENT '商品id',
  `value` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '商品规格',
  `price` decimal(10, 2) NULL DEFAULT NULL COMMENT '该规格的价格',
  `store` bigint NULL DEFAULT NULL COMMENT '该规格的库存',
  PRIMARY KEY (`goodId`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin COMMENT = '规格表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of standard
-- ----------------------------

-- ----------------------------
-- Table structure for sys_file
-- ----------------------------
DROP TABLE IF EXISTS `sys_file`;
CREATE TABLE `sys_file`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '文件名称',
  `type` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '文件类型',
  `size` bigint NULL DEFAULT NULL COMMENT '大小',
  `url` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '文件路径',
  `is_delete` tinyint(1) NULL DEFAULT NULL COMMENT '是否删除',
  `enable` tinyint(1) NULL DEFAULT NULL COMMENT '是否启用',
  `md5` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT 'md5值',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 47 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin COMMENT = '系统文件表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_file
-- ----------------------------
INSERT INTO `sys_file` VALUES (1, 'db-hd-8B008B-8B008B.png', 'png', 176, '/file/9ba24a6c653441bf9e2c784a09c84111.png', 0, 0, 'a128a28b0be23503472808346dbee258');
INSERT INTO `sys_file` VALUES (2, '2.png', 'png', 94, '/file/9fd2a7c1dc9d4f1eb5f8fb8a9ea8d74a.png', 0, 0, '8f4d5a0e0482fdb60a6750efb4b8c287');
INSERT INTO `sys_file` VALUES (3, 'i1728115418_278_7.jpg', 'jpg', 357, '/file/0f305e716e6044aa8a94100f23aa35ae.jpg', 0, 0, '0b790e4de2a1880fbd2b667dd8ba11b7');
INSERT INTO `sys_file` VALUES (4, 'i1728115418_278_7.jpg', 'jpg', 357, '/file/0f305e716e6044aa8a94100f23aa35ae.jpg', 0, 0, '0b790e4de2a1880fbd2b667dd8ba11b7');
INSERT INTO `sys_file` VALUES (5, '2fc118dfa178d0cde6dee4c904b83320.jpg', 'jpg', 23, '/file/c7e4115615764567b6f2b5e17279fa3e.jpg', 0, 0, '71b6d5815430865f30d768da9fd6b5da');
INSERT INTO `sys_file` VALUES (6, '2b6e2b3f38c26626ee8066906e2b00d0.jpg', 'jpg', 15, '/file/fe0ea17b4b2545cf8fbc7e6156b852c1.jpg', 0, 0, '32d97bdc38625733c9e50d8e03832ef5');
INSERT INTO `sys_file` VALUES (7, '63f783c771b75c58f0e83e0329f48964.jpg', 'jpg', 16, '/file/944a2b836857448cbf01a02951cc8941.jpg', 0, 0, 'a029e08f66c5d726fe08fd36b7b2a6f9');
INSERT INTO `sys_file` VALUES (8, '8b91807d919a3a062450a9fd505519bc.jpg', 'jpg', 21, '/file/ad4c2aeaf40b4757ac40491c02742bf5.jpg', 0, 0, '9fb5ef2650eb6ebf6d9384a311260a83');
INSERT INTO `sys_file` VALUES (9, '646d7540b20bca1a741078a70d1c5ad5.jpg', 'jpg', 20, '/file/1de3774386e54a0da30207a3a38cf4c5.jpg', 0, 0, '8826230fb6982fb00f630e06dadfd7c5');
INSERT INTO `sys_file` VALUES (10, '81e89d5e9cba68e52cfc39184d246a17.jpg', 'jpg', 27, '/file/b74264d2da754fe8be2a7311c722aa7b.jpg', 0, 0, '7b4efc0215969ab5d94c866c3fe1bfea');
INSERT INTO `sys_file` VALUES (11, 'b49f558602004ef84071608d9eb84e1b.jpg', 'jpg', 24, '/file/4081548ba8ff4927b1438cdbcbef898d.jpg', 0, 0, '95e61e5703ff7d044a5f76d9d8b7c557');
INSERT INTO `sys_file` VALUES (12, '59773a91b435eac3cd8f4fef4717ebc1.jpg', 'jpg', 32, '/file/a3e5b6f8f61c4dc78c1c716d1828317d.jpg', 0, 0, '218b4b4279caf27bf0e08319984fa67e');
INSERT INTO `sys_file` VALUES (13, '36494af080a7a4079c95fc68b91e735b.jpg', 'jpg', 23, '/file/0441f9c883da4fa0a9b750e2f2bdd8a3.jpg', 0, 0, '0e76554fd3b5c88ddff9a5b572963fb3');
INSERT INTO `sys_file` VALUES (14, 'd220b49e00c7313293f1399a7f589e01.jpg', 'jpg', 19, '/file/352a3c304e6544e79f1a6d40ef5da142.jpg', 0, 0, 'ca2506ed79fd07019fc5bdf599602547');
INSERT INTO `sys_file` VALUES (15, '6661558479248ba8a98b873f964189d5.jpg', 'jpg', 28, '/file/24df9c9d9a48472a9a4ca323c875138e.jpg', 0, 0, '1ea7a7eddd68468118839aae2050d9fd');
INSERT INTO `sys_file` VALUES (16, 'dee5b9bbc82c3a3ed47140cbee099cb5.jpg', 'jpg', 26, '/file/4a77c9edf2fe46a2974e858787a51dd0.jpg', 0, 0, '9272164312a0149ffd6f6c7d51fe18ee');
INSERT INTO `sys_file` VALUES (17, '71c5156651356116a90d35ace2bac3ac.jpg', 'jpg', 20, '/file/e66b53eb15ac4a94ba44ad982eb3f0d1.jpg', 0, 0, '6dcff09e56ec81a0175ca53feb714ef0');
INSERT INTO `sys_file` VALUES (18, 'c67c6763eb172e8e8cc7668b87871eac.jpg', 'jpg', 23, '/file/9bd2751ba169420790ee2470eb4830e7.jpg', 0, 0, '022a2e2b6f4c47e59c63120b4a9e1929');
INSERT INTO `sys_file` VALUES (19, 'dcf1d76d56d02249a8a405e65742215b.jpg', 'jpg', 25, '/file/b5ed416646644f94b916e8a9cb5ceb36.jpg', 0, 0, '8a7118d591c1e2792c806c7d6009cf27');
INSERT INTO `sys_file` VALUES (20, '5g入秋_我们在穿搭上默契满分.jpg', 'jpg', 464, '/file/456763f6f568473fb16c6b40fcbc3126.jpg', 0, 0, '7b1dde58c6b963aa7657ce99bfec2320');
INSERT INTO `sys_file` VALUES (21, 'ins博主穿搭｜还是这双最保暖 UGG雪地靴_2_Inspiration_来自小红书网页版.jpg', 'jpg', 246, '/file/73fd40478bf1454a83572401b4638c07.jpg', 0, 0, '0b607e5eea65787301c4e5f6e24f75ae');
INSERT INTO `sys_file` VALUES (22, 'ins博主穿搭｜还是这双最保暖 UGG雪地靴_3_Inspiration_来自小红书网页版.jpg', 'jpg', 285, '/file/cc0253194e4c4b09b67de2409bc9a144.jpg', 0, 0, 'ad5602b696db9cf0badd3786e10da147');
INSERT INTO `sys_file` VALUES (23, 'ins博主穿搭｜还是这双最保暖 UGG雪地靴_4_Inspiration_来自小红书网页版.jpg', 'jpg', 447, '/file/d4cf211ca76941dc957312e691fd2d97.jpg', 0, 0, 'aa150e6c2aa3c0d31b0325dbec2a082b');
INSERT INTO `sys_file` VALUES (24, 'ins博主穿搭｜还是这双最保暖 UGG雪地靴_6_Inspiration_来自小红书网页版.jpg', 'jpg', 260, '/file/9fe7d26f011b47f6b5068f44deb66389.jpg', 0, 0, 'f661e5bf2d6c4e0b0505a9b30c8724c4');
INSERT INTO `sys_file` VALUES (25, 'ins博主穿搭｜还是这双最保暖 UGG雪地靴_14_Inspiration_来自小红书网页版.jpg', 'jpg', 279, '/file/8d023a06964348b2b8389115f5757cf5.jpg', 0, 0, '920fc7b6e8fc94bb1336035b4bb515d5');
INSERT INTO `sys_file` VALUES (26, 'ins博主穿搭｜还是这双最保暖 UGG雪地靴_8_Inspiration_来自小红书网页版.jpg', 'jpg', 179, '/file/d85de7a5c0f54ed1bd579d93f42b36cf.jpg', 0, 0, '8cbe0ab85ed8dc6be3f7aa96d3f04917');
INSERT INTO `sys_file` VALUES (27, 'ins博主穿搭｜还是这双最保暖 UGG雪地靴_11_Inspiration_来自小红书网页版.jpg', 'jpg', 184, '/file/3d30243802244518917317f459bd5894.jpg', 0, 0, 'de2a12e2f764049fd6d0e862683f3c59');
INSERT INTO `sys_file` VALUES (28, 'ins博主穿搭｜还是这双最保暖 UGG雪地靴_10_Inspiration_来自小红书网页版.jpg', 'jpg', 484, '/file/cd6d44b99e4049dfa3558cd16a0401ae.jpg', 0, 0, '82c9a61e9c79410fd86d749972429ddf');
INSERT INTO `sys_file` VALUES (29, 'UGG_12套穿搭合集_北方博主保暖是基础呀_1_isee芳姐是青春美少女呀_来自小红书网页版.jpg', 'jpg', 453, '/file/c0ab9c1a058444cfa1d350d65cf03b0d.jpg', 0, 0, '2d9fbe9a553ab46f3dd6290f95c90d22');
INSERT INTO `sys_file` VALUES (30, 'UGG_12套穿搭合集_北方博主保暖是基础呀_2_isee芳姐是青春美少女呀_来自小红书网页版.jpg', 'jpg', 436, '/file/222d42dceda145c4af450c77662e4b61.jpg', 0, 0, '1a25dce6a564a71c17039cfc7c7f9c16');
INSERT INTO `sys_file` VALUES (31, 'UGG_12套穿搭合集_北方博主保暖是基础呀_4_isee芳姐是青春美少女呀_来自小红书网页版.jpg', 'jpg', 417, '/file/c039052db76f4255b144a91f819fa250.jpg', 0, 0, 'e1b4a17468a6483fea1b061f3553c392');
INSERT INTO `sys_file` VALUES (32, 'UGG_12套穿搭合集_北方博主保暖是基础呀_5_isee芳姐是青春美少女呀_来自小红书网页版.jpg', 'jpg', 410, '/file/b2412f0c53ca4db2843699283808723f.jpg', 0, 0, '213109bf7b29a830737511c371e44fae');
INSERT INTO `sys_file` VALUES (33, 'UGG_12套穿搭合集_北方博主保暖是基础呀_6_isee芳姐是青春美少女呀_来自小红书网页版.jpg', 'jpg', 440, '/file/a877797685c442a88552c207353db2e3.jpg', 0, 0, '802a05c788e64a9790d15c5ee4c3e1da');
INSERT INTO `sys_file` VALUES (34, 'UGG_12套穿搭合集_北方博主保暖是基础呀_7_isee芳姐是青春美少女呀_来自小红书网页版.jpg', 'jpg', 396, '/file/1f6183cce10f4d14b69066b94e1227af.jpg', 0, 0, '0c25a1155d468473b43d52007cc188ad');
INSERT INTO `sys_file` VALUES (35, 'UGG_12套穿搭合集_北方博主保暖是基础呀_10_isee芳姐是青春美少女呀_来自小红书网页版.jpg', 'jpg', 423, '/file/6d4fb8efd0cf44109bc4a6ef6dcdf8d8.jpg', 0, 0, '8d67fb5fa9df47600ddf55a95cb22493');
INSERT INTO `sys_file` VALUES (36, '今年的雪地靴如何搭？_2_酒染落叶红_来自小红书网页版.jpg', 'jpg', 131, '/file/741ae0e95c0b4d5c81c193d6f80eb8b5.jpg', 0, 0, '4c15c339a3c38c0bed40eecafaeaf671');
INSERT INTO `sys_file` VALUES (37, '今年的雪地靴如何搭？_3_酒染落叶红_来自小红书网页版.jpg', 'jpg', 138, '/file/37b8536b297e4077a92fe471aff3138f.jpg', 0, 0, 'd4b199008e3ef5001f7fb48a2c66b325');
INSERT INTO `sys_file` VALUES (38, 'ins博主穿搭｜还是这双最保暖 UGG雪地靴_12_Inspiration_来自小红书网页版.jpg', 'jpg', 386, '/file/cbd1c9ae93cf47be9a4c4f519af26b42.jpg', 0, 0, '7197cd7885e7c27bb73ed1366cd8ca47');
INSERT INTO `sys_file` VALUES (39, 'ins博主穿搭｜还是这双最保暖 UGG雪地靴_16_Inspiration_来自小红书网页版.jpg', 'jpg', 412, '/file/16e2fbe0968e4866a5fa1388cd20bdb1.jpg', 0, 0, '09034c86a2ffce4845a3d8820edff5bb');
INSERT INTO `sys_file` VALUES (40, '2fc118dfa178d0cde6dee4c904b83320.jpg', 'jpg', 23, '/file/c7e4115615764567b6f2b5e17279fa3e.jpg', 0, 0, '71b6d5815430865f30d768da9fd6b5da');
INSERT INTO `sys_file` VALUES (41, '1bfaa207d60d99ffafc525b8ee1f6140.jpg', 'jpg', 19, '/file/f837f3e5a1574bc8a8c332d16869abe2.jpg', 0, 0, 'b35d0345ec1aaa7416c5152269d59654');
INSERT INTO `sys_file` VALUES (42, '封面.webp', 'webp', 17, '/file/22f880872754413eb5d35502ae960ec6.webp', 0, 0, '657b87ec4e30dfb82c9286b85872269b');
INSERT INTO `sys_file` VALUES (43, '屏幕截图 2025-04-06 212907.png', 'png', 917, '/file/da66a9b4425b49b3b9dca3d600b2a75b.png', 0, 0, 'b79b46389a6539aff63a962c6fdaea2c');
INSERT INTO `sys_file` VALUES (44, '屏幕截图 2025-04-06 212907.png', 'png', 917, '/file/da66a9b4425b49b3b9dca3d600b2a75b.png', 0, 0, 'b79b46389a6539aff63a962c6fdaea2c');
INSERT INTO `sys_file` VALUES (45, '屏幕截图 2025-04-06 212907.png', 'png', 917, '/file/da66a9b4425b49b3b9dca3d600b2a75b.png', 0, 0, 'b79b46389a6539aff63a962c6fdaea2c');
INSERT INTO `sys_file` VALUES (46, 'ceshi.png', 'png', 472, '/file/49f7512f572f4ed4a830b8b005488d45.png', 0, 0, '2cf4746c422cbdc8f945b50cfcaf2f2a');

-- ----------------------------
-- Table structure for sys_user
-- ----------------------------
DROP TABLE IF EXISTS `sys_user`;
CREATE TABLE `sys_user`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `username` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '用户名',
  `password` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '密码',
  `nickname` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '昵称',
  `email` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '邮箱',
  `phone` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '手机号码',
  `address` varchar(1600) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '地址',
  `avatar_url` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '头像链接',
  `role` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '角色',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 12 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin COMMENT = '用户表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_user
-- ----------------------------
INSERT INTO `sys_user` VALUES (1, 'admin', 'e10adc3949ba59abbe56e057f20f883e', '管理员111', '1234545@qq.com', '18888888', '4124', '/avatar/09cd5add81ff4abfbd1ccf91b2e9c820.jpg', 'admin');
INSERT INTO `sys_user` VALUES (4, 'user', '202cb962ac59075b964b07152d234b70', '新用户', '609336936@qq.com', '18539151556', '河南省孟州市', NULL, 'admin');
INSERT INTO `sys_user` VALUES (5, 'ceshi', '202cb962ac59075b964b07152d234b70', '新用户', NULL, NULL, NULL, NULL, 'user');
INSERT INTO `sys_user` VALUES (7, 'cs33', 'e1dcda1b769eee0b33ba49ab9b69d4b1', '新用户', NULL, NULL, NULL, NULL, 'user');
INSERT INTO `sys_user` VALUES (9, '666', 'e10adc3949ba59abbe56e057f20f883e', '666', '123', '123', '123', NULL, 'admin');
INSERT INTO `sys_user` VALUES (10, 'test', 'e10adc3949ba59abbe56e057f20f883e', '新用户', NULL, NULL, NULL, NULL, 'user');

-- ----------------------------
-- Table structure for t_order
-- ----------------------------
DROP TABLE IF EXISTS `t_order`;
CREATE TABLE `t_order`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `order_no` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '订单号',
  `total_price` decimal(10, 2) NULL DEFAULT NULL COMMENT '总价',
  `user_id` bigint NULL DEFAULT NULL COMMENT '用户id',
  `link_user` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '联系人',
  `link_phone` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '联系电话',
  `link_address` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '地址',
  `state` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '订单状态',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 19 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin COMMENT = '订单表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of t_order
-- ----------------------------
INSERT INTO `t_order` VALUES (1, '20250217150046524915', 100.00, 1, '管理员', '13888888888', '上海市人名广场', '已支付', '2025-02-17 15:00:46');
INSERT INTO `t_order` VALUES (2, '20250217150716917601', 500.00, 1, '管理员', '13888888888', '上海市人名广场', '已收货', '2025-02-17 15:07:16');
INSERT INTO `t_order` VALUES (3, '20250217173425009457', 150.00, 1, '管理员', '13888888888', '上海市人名广场', '已收货', '2025-02-17 17:34:25');
INSERT INTO `t_order` VALUES (4, '20250217173912777717', 150.00, 1, '管理员', '13888888888', '上海市人名广场', '已发货', '2025-02-17 17:39:12');
INSERT INTO `t_order` VALUES (5, '20250217174100206458', 500.00, 1, '管理员', '13888888888', '上海市人名广场', '已发货', '2025-02-17 17:41:00');
INSERT INTO `t_order` VALUES (6, '20250217180716529649', 150.00, 1, '管理员', '13888888888', '上海市人名广场', '已收货', '2025-02-17 18:07:16');
INSERT INTO `t_order` VALUES (7, '20250217181051767644', 150.00, 1, '管理员', '13888888888', '上海市人名广场', '已发货', '2025-02-17 18:10:51');
INSERT INTO `t_order` VALUES (8, '20250217181235549389', 450.00, 1, '管理员', '13888888888', '上海市人名广场', '已发货', '2025-02-17 18:12:35');
INSERT INTO `t_order` VALUES (9, '20250217181446078065', 500.00, 1, '管理员', '13888888888', '上海市人名广场', '已收货', '2025-02-17 18:14:46');
INSERT INTO `t_order` VALUES (10, '20250406211926097758', 140.00, 11, 'test001', '13594684555', '河南省焦作市孟州市', '已收货', '2025-04-06 21:19:26');
INSERT INTO `t_order` VALUES (11, '20250406212206443447', 150.00, 11, 'test001', '13594684555', '河南省焦作市孟州市', '已支付', '2025-04-06 21:22:06');
INSERT INTO `t_order` VALUES (12, '20250406212412578264', 120.00, 11, 'test001', '13594684555', '河南省焦作市孟州市', '待付款', '2025-04-06 21:24:12');
INSERT INTO `t_order` VALUES (13, '20250406212450864826', 500.00, 11, 'test001', '13594684555', '河南省焦作市孟州市', '已支付', '2025-04-06 21:24:50');
INSERT INTO `t_order` VALUES (14, '20250406212544228858', 100.00, 11, 'test001', '13594684555', '河南省焦作市孟州市', '已支付', '2025-04-06 21:25:44');
INSERT INTO `t_order` VALUES (15, '20250430141808146273', 150.00, 1, '管理员', '13888888888', '上海市人名广场', '已收货', '2025-04-30 14:18:08');
INSERT INTO `t_order` VALUES (16, '20250430221726264124', 500.00, 1, '管理员', '13888888888', '上海市人名广场', '已支付', '2025-04-30 22:17:26');
INSERT INTO `t_order` VALUES (17, '20250508202718330296', 500.00, 1, '管理员', '13888888888', '上海市人名广场', '已收货', '2025-05-08 20:27:18');
INSERT INTO `t_order` VALUES (18, '20250508203326392164', 500.00, 1, '管理员', '13888888888', '上海市人名广场', '已收货', '2025-05-08 20:33:26');

SET FOREIGN_KEY_CHECKS = 1;
