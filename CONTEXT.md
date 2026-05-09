# 华唐门窗管理系统 - 项目上下文

## 项目基础信息
- 框架：基于 RuoYi-Vue（springboot2 分支）二次开发
- Spring Boot 2.x + MyBatis + Vue 2 + Element UI
- 数据库：MySQL，库名 ry-vue，用户 root
- 缓存：Redis，localhost:6379，无密码
- 后端端口：8080，前端端口：80
- 默认登录：admin   /  admin123

## 项目结构
- ruoyi-admin/ — 后端启动入口，Controller 层
- ruoyi-system/ — 系统核心业务（用户、角色、菜单）
- ruoyi-common/ — 公共工具类、常量、枚举
- ruoyi-framework/ — 框架核心（Security、Redis、拦截器）
- ruoyi-generator/ — 代码生成器
- ruoyi-quartz/ — 定时任务
- ruoyi-ui/ — 前端 Vue 2 项目

## 业务背景
- 公司：华唐门窗，位于江苏省淮安市
- 产品：移门、平开门、淋浴房、系统窗

## 开发规划
### P0
- [ ] 客户管理
- [ ] 订单管理

### P1
- [ ] 报价管理
- [ ] 产品管理

### P2
- [ ] 数据看板
- [ ] 消息提醒

## 开发规范
- 业务表统一使用 ht_ 前缀
- 前端业务页面放在 views/ht/ 目录下
- 字典类型统一使用 bus_ 前缀
- 使用若依代码生成器生成基础 CRUD，再用 AI 优化

## 开发者信息
- 日常在 Mac 和 Windows 之间切换开发
- 使用 Git 管理代码，切换前必须 commit + push

## 不可修改文件
ruoyi-vue/
├── ruoyi-admin/       # 系统入口（禁止修改）
├── ruoyi-common/      # 公共工具（禁止修改）
├── ruoyi-framework/   # 框架核心（禁止修改）
├── ruoyi-generator/   # 代码生成（禁止修改）
├── ruoyi-quartz/      # 定时任务（禁止修改）
├── ruoyi-system/      # 系统模块（禁止修改）
└── pom.xml

shishis
