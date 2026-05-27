# 校园跑腿服务平台

基于 Vue 3 + Element Plus + Node.js + Express + MySQL 的校园跑腿服务平台。

## 项目结构

```
校园跑腿服务平台/
├── frontend/                 # 前端项目 (Vue 3 + Element Plus)
│   ├── src/
│   │   ├── api/             # API 请求模块
│   │   ├── components/      # 通用组件
│   │   ├── layouts/         # 布局组件
│   │   ├── router/          # 路由配置
│   │   ├── stores/          # Pinia 状态管理
│   │   ├── styles/          # 样式文件
│   │   ├── utils/           # 工具函数
│   │   ├── views/           # 页面组件
│   │   ├── App.vue
│   │   └── main.js
│   ├── index.html
│   ├── package.json
│   └── vite.config.js
│
├── backend/                  # 后端项目 (Node.js + Express)
│   ├── config/              # 配置文件
│   ├── database/            # 数据库脚本
│   ├── src/
│   │   ├── controller/      # 控制器
│   │   ├── dao/             # 数据访问层
│   │   ├── middleware/      # 中间件
│   │   ├── routes/          # 路由
│   │   ├── service/         # 业务逻辑层
│   │   ├── utils/           # 工具函数
│   │   └── app.js           # 应用入口
│   └── package.json
│
├── nginx/                    # Nginx 配置
│   └── campus-runner.conf
│
├── docker-compose.yml        # Docker 部署配置
└── README.md
```

## 技术栈

- **前端**: Vue 3 + Element Plus + Vite + Pinia + Vue Router + ECharts
- **后端**: Node.js + Express + MySQL + JWT + bcrypt
- **部署**: Nginx + PM2 + Docker

## 快速开始

### 环境要求

- Node.js >= 18.x
- MySQL >= 8.0
- Nginx >= 1.20
- PM2 (生产环境)

### 1. 数据库初始化

```bash
# 登录 MySQL
mysql -u root -p

# 执行初始化脚本
source backend/database/init.sql
```

### 2. 后端配置

```bash
cd backend

# 复制环境变量配置文件
cp .env.example .env

# 修改 .env 中的数据库配置
# DB_HOST=localhost
# DB_PORT=3306
# DB_USER=root
# DB_PASSWORD=your_password
# DB_NAME=campus_runner

# 安装依赖
npm install

# 开发环境启动
npm run dev

# 生产环境启动
npm start
```

### 3. 前端配置与启动

```bash
cd frontend

# 安装依赖
npm install

# 开发环境启动
npm run dev

# 生产环境构建
npm run build
```

### 4. Nginx 配置

```bash
# 复制 Nginx 配置
sudo cp nginx/campus-runner.conf /etc/nginx/sites-available/
sudo ln -s /etc/nginx/sites-available/campus-runner.conf /etc/nginx/sites-enabled/

# 测试并重载 Nginx
sudo nginx -t
sudo systemctl reload nginx
```

## Docker 部署

```bash
# 启动所有服务
docker-compose up -d

# 查看服务状态
docker-compose ps

# 查看日志
docker-compose logs -f
```

## 测试账号

| 角色   | 用户名   | 密码      |
|--------|----------|-----------|
| 管理员 | admin    | admin123  |
| 用户   | test001  | admin123  |
| 用户   | test002  | admin123  |

## API 文档

### 认证模块

| 方法 | 路径                      | 描述     | 权限 |
|------|---------------------------|----------|------|
| POST | /api/v1/auth/register     | 用户注册 | 公开 |
| POST | /api/v1/auth/login        | 用户登录 | 公开 |

### 用户模块

| 方法 | 路径                  | 描述           | 权限 |
|------|-----------------------|----------------|------|
| GET  | /api/v1/users/me      | 获取当前用户   | 用户 |
| PUT  | /api/v1/users/me      | 更新用户信息   | 用户 |

### 任务模块

| 方法 | 路径                           | 描述         | 权限 |
|------|--------------------------------|--------------|------|
| GET   | /api/v1/tasks                  | 获取任务列表 | 公开 |
| GET   | /api/v1/tasks/:id              | 获取任务详情 | 公开 |
| POST  | /api/v1/tasks                  | 发布任务     | 用户 |
| POST  | /api/v1/tasks/:id/accept       | 接单         | 用户 |
| PATCH | /api/v1/tasks/:id/status       | 更新状态     | 用户 |
| GET   | /api/v1/tasks/mine             | 获取我的任务 | 用户 |

### 管理模块

| 方法 | 路径                       | 描述         | 权限 |
|------|----------------------------|--------------|------|
| GET  | /api/v1/admin/users        | 用户列表     | 管理员 |
| PATCH| /api/v1/admin/users/:id/status | 更新用户状态 | 管理员 |
| GET  | /api/v1/admin/tasks         | 任务列表     | 管理员 |
| GET  | /api/v1/admin/stats         | 统计数据     | 管理员 |

## 任务状态流转

```
pending (待接单) 
    ├── accept ──> accepted (进行中)
    └── cancel ──> cancelled (已取消)

accepted (进行中)
    ├── complete ──> completed (已完成)
    └── cancel ──> pending (恢复待接单)

completed (已完成)
    └── confirm ──> confirmed (已确认)
```

## 开发指南

### 前端开发

```bash
# 创建新页面
frontend/src/views/

# 创建新组件
frontend/src/components/

# 添加 API
frontend/src/api/

# 添加状态
frontend/src/stores/
```

### 后端开发

```bash
# 添加路由
backend/src/routes/

# 添加控制器
backend/src/controller/

# 添加业务逻辑
backend/src/service/

# 添加数据访问
backend/src/dao/
```

## 生产部署建议

1. 使用 HTTPS
2. 配置防火墙规则
3. 启用 PM2 进程管理
4. 配置 Nginx 缓存
5. 定期备份数据库
6. 启用错误日志监控

## License

MIT
