# 工单管理系统 (Ticket System)

一个基于 React + TypeScript + Vite + Tailwind CSS 的企业内部工单管理系统。

## 快速启动

```bash
# 安装依赖
npm install

# 开发模式 (端口 3999)
npm run dev

# 生产构建
npm run build

# 预览生产版本
npm run preview
```

## 访问地址

- 开发环境: http://localhost:3999
- 生产环境: http://localhost:3999 (运行 preview 后)

## 测试账号

| 角色 | 用户名 | 密码 | 权限说明 |
|------|--------|------|----------|
| 管理员 | admin | admin123 | 全部权限 |
| 普通用户 | user1 | user123 | 创建工单、查看自己的工单 |
| 统计员 | stat1 | stat123 | 仅查看统计数据 |
| 接待员 | recv1 | recv123 | 接收处理工单 |

## 主要功能

- **工单管理**: 创建、查看、编辑、关闭工单
- **权限控制**: 基于角色的细粒度权限管理
- **数据统计**: 工单数量、状态、类型等多维度统计
- **系统设置**: 用户管理、部门管理、工单类型配置

## 技术栈

- React 18 + TypeScript
- Vite 5
- Tailwind CSS
- React Router
- Lucide Icons
- localStorage 数据持久化
