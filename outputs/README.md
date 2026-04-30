# 大都汇彩票平台

## 快速部署到 Vercel

### 方法一：GitHub + Vercel（推荐）

1. 创建新的 GitHub 仓库
2. 上传以下文件到仓库：
   - `dist/` 文件夹（包含 index.html, bundle.js, admin.html）
   - `package.json`
   - `vercel.json`

3. 去 [vercel.com](https://vercel.com) 登录
4. 点击 "Add New Project"
5. 选择你的 GitHub 仓库
6. 点击 Deploy
7. 等待部署完成，获得链接

### 方法二：直接拖拽上传

1. 去 [vercel.com](https://vercel.com) 登录
2. 点击 "Add New Project"
3. 在页面中找到 "Import Git Repository" 区域
4. 点击下方的 "or drag and drop" 链接
5. 把 `dist` 文件夹直接拖进去
6. 等待部署完成

## 访问地址

- 前台首页：`https://你的域名.vercel.app/`
- 后台管理：`https://你的域名.vercel.app/#/admin`

## 后端 API

后端已部署到 Meoo Cloud，前端会自动调用。

## 文件说明

- `dist/` - 构建好的前端文件
- `src/` - 源代码
- `functions/` - 后端 API
- `migrations/` - 数据库迁移