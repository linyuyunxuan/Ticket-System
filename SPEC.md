# 工单管理系统 - 项目规范

## 1. Concept & Vision

一个专业、高效的工单管理后台系统，采用现代简洁的深色主题设计。界面以深蓝色为主色调，搭配清晰的卡片式布局和流畅的动画过渡，营造专业可信的企业级产品体验。系统强调数据可视化、权限控制和操作效率，让用户能够快速完成工单的全生命周期管理。

### 核心特性
- **多角色权限控制**：管理员、普通用户、统计用户、工单接受者四种角色
- **部门授权机制**：工单接受者可按部门授权，只处理授权部门的工单
- **数据安全保障**：XSS防护、输入验证、密码强度检查
- **响应式设计**：支持桌面端、平板端、移动端

## 2. Design Language

### 色彩系统
- **主色 (Primary)**: `#3B82F6` - 活力蓝，用于主要按钮、链接、激活状态
- **次要色 (Secondary)**: `#6366F1` - 靛蓝，用于次要强调
- **成功色 (Success)**: `#10B981` - 翠绿，用于完成状态、成功提示
- **警告色 (Warning)**: `#F59E0B` - 琥珀，用于待处理、警告状态
- **危险色 (Danger)**: `#EF4444` - 红色，用于紧急、错误状态
- **背景色 (Background)**: `#0F172A` - 深蓝黑，主背景
- **卡片背景**: `#1E293B` - 深灰蓝，卡片容器
- **边框色**: `#334155` - 边框分隔线
- **文本主色**: `#F1F5F9` - 浅白，主文本
- **文本次色**: `#94A3B8` - 灰色，次要文本

### 排版
- **字体**: Inter, -apple-system, BlinkMacSystemFont, sans-serif
- **标题**: 24px (h1), 20px (h2), 16px (h3), 粗体
- **正文**: 14px, 常规
- **辅助文字**: 12px

### 间距系统
- **基础单位**: 4px
- **常用间距**: 8px, 12px, 16px, 24px, 32px
- **卡片内边距**: 24px
- **网格间距**: 24px

### 动效
- **过渡时长**: 200ms - 300ms
- **缓动函数**: cubic-bezier(0.4, 0, 0.2, 1)
- **卡片悬停**: 轻微上移 + 阴影加深
- **按钮悬停**: 背景亮度提升

## 3. Layout & Structure

### 整体布局
- **桌面端 (≥1024px)**: 左侧固定侧边栏 (240px) + 右侧主内容区
- **平板端 (768px-1023px)**: 可折叠侧边栏 + 主内容区
- **移动端 (<768px)**: 顶部导航栏 + 全屏内容

### 页面结构
1. **登录页**: 居中卡片式登录表单，品牌Logo居上
2. **仪表盘**: 顶部统计卡片 + 中部图表 + 底部最近工单列表
3. **工单列表**: 筛选工具栏 + 数据表格（包含创建日期）+ 分页
4. **工单表单**: 分步表单向导 (基本信息 → 问题描述 → 附件 → 提交)
5. **工单详情**: 工单信息 + 反馈记录 + 附件列表
6. **系统设置**: 选项卡式配置界面
7. **工单统计**: 图表统计 + 导出功能

### 侧边栏导航（根据角色动态显示）
- Logo区域
- 主导航: 仪表盘、工单管理、工单统计、系统设置
- 底部: 用户头像、角色标识、退出登录

## 4. Features & Interactions

### 登录功能
- 用户名/密码输入框，带图标
- 密码显示/隐藏切换
- 登录按钮: 加载状态、错误提示
- 错误提示: 输入框下方红色提示文字
- 记住登录状态选项

### 仪表盘
- **统计卡片** (4个): 今日新增、待处理、处理中、已完成
  - 悬停: 卡片轻微上浮，数字高亮
- **工单趋势图表**: 最近7天工单数量折线图
- **工单状态分布**: 饼图显示各状态占比
- **最近工单列表**: 显示最新5条，右侧"查看更多"链接
- **新建工单按钮**: 根据 create_order 权限显示/隐藏

### 工单列表
- **筛选区域**: 
  - 工单状态 (下拉选择: 全部/待处理/处理中/已完成/已关闭/已驳回)
  - 工单类型 (下拉选择)
  - 日期范围选择器
  - 关键词搜索框（支持工单编号、部门、创建人、标题）
  - 重置按钮
- **数据表格**:
  - 列: 工单编号、部门、创建人、工单标题、类型、状态、优先级、创建日期、操作
  - 操作: 查看详情、编辑、删除
  - 行悬停: 背景色变化
  - 支持点击行查看详情
  - 操作按钮根据权限显示
- **分页**: 显示总数、当前页、每页条数选择

### 工单表单 (新建/编辑)
- **基本信息**: 
  - 工单标题(必填，5-200字符)
  - 工单类型(必填)
  - 优先级(必填)
  - 登记部门(必填)
- **问题描述**: 富文本描述框、附件上传
- **附件上传**: 支持图片、文档等，单文件不超过10MB
- **表单操作**: 保存草稿、提交、取消
- **安全验证**: XSS防护、输入长度限制

### 工单详情
- 工单完整信息展示
- 反馈记录列表（工单接受者可添加反馈）
- 附件列表
- 操作记录时间线
- 接受工单按钮（工单接受者）
- 修改状态功能（工单接受者）
- 编辑/删除按钮（根据权限显示）

### 工单状态
- `待处理` - 黄色标签
- `处理中` - 蓝色标签
- `已完成` - 绿色标签
- `已关闭` - 灰色标签
- `已驳回` - 红色标签

### 权限控制矩阵
| 权限 | admin | user | statistician | receiver |
|------|:-----:|:----:|:------------:|:---------:|
| view_dashboard | ✅ | ✅ | ✅ | ✅ |
| view_orders | ✅ | ✅ | ❌ | ✅ |
| create_order | ✅ | ✅ | ❌ | ❌ |
| edit_order | ✅ | ✅ | ❌ | ❌ |
| delete_order | ✅ | ✅ | ❌ | ❌ |
| receive_order | ✅ | ❌ | ❌ | ✅ |
| modify_status | ✅ | ❌ | ❌ | ✅ |
| add_feedback | ✅ | ❌ | ❌ | ✅ |
| view_statistics | ✅ | ❌ | ✅ | ✅ |
| manage_settings | ✅ | ❌ | ❌ | ❌ |
| manage_users | ✅ | ❌ | ❌ | ❌ |
| select_departments | ✅ | ❌ | ✅ | ✅ |

### 部门授权机制
- 工单接受者可以按部门授权
- 未设置授权部门 → 可处理所有部门工单
- 已设置授权部门 → 只处理已授权的部门工单
- 支持为每个工单接受者单独配置

### 系统设置（管理员专用）
#### 工单类型设置
- 管理员可在系统设置中增加、修改、删除工单类型
- 支持自定义类型名称和颜色
- 工单类型用于工单的"工单类型"下拉选择

#### 部门管理
- 管理员可在系统设置中增加、修改、删除部门选项
- 工单登记时需要选择登记部门
- 部门选项用于工单的"登记部门"下拉选择

#### 用户管理
- 管理员可管理系统用户（增加、修改、删除）
- 用户绑定角色（管理员/普通用户/统计用户/工单接受者）
- 用户可直接绑定所属部门
- 不能删除当前登录用户

#### 角色权限管理
- 管理员可配置各角色的权限
- 支持按分类查看和配置权限
- 支持全选、重置功能

#### 工单接受者部门授权
- 为每个工单接受者单独配置授权部门
- 支持全选、清空操作
- 实时显示授权状态

### 数据安全措施
- **输入验证**: 
  - 用户名: 3-20字符，字母数字下划线
  - 密码: 6-32字符，必须包含字母和数字
  - 标题: 5-200字符
  - 描述: 10-10000字符
  - 姓名: 2-50字符，中文字母空格
- **XSS防护**: 
  - 富文本内容清理
  - HTML标签白名单
  - 事件处理器移除
- **文件名安全**: 禁止危险扩展名、路径遍历检查
- **数据隔离**: 基于角色的工单可见性控制

### 工单统计（统计用户、工单接受者、管理员）
- 日期范围筛选（快捷选择+自定义）
- 工单总数、待处理、处理中、已完成、已驳回统计卡片
- 工单创建趋势图
- 状态分布饼图
- 部门分布柱状图
- 工单类型分布图
- 创建人工单统计 Top 10
- 处理人工单统计 Top 10
- CSV导出功能
- 详细报告导出功能

### 交互反馈
- 按钮点击: 缩放动画 + 加载状态
- 表单提交: 加载遮罩 + 成功/失败提示
- 删除确认: 模态对话框
- 路由保护: 无权限自动跳转

## 5. Component Inventory

### Button 按钮
- **变体**: Primary, Secondary, Danger, Ghost
- **尺寸**: Large (48px), Medium (40px), Small (32px)
- **状态**: Default, Hover (亮度提升), Active (缩放0.98), Disabled (透明度50%), Loading (显示旋转图标)

### Input 输入框
- **类型**: Text, Password (带显示/隐藏切换), Search (带搜索图标)
- **状态**: Default, Focus (蓝色边框), Error (红色边框+错误信息), Disabled
- **尺寸**: Large, Medium, Small

### Select 下拉选择
- 带有下拉箭头的输入框样式
- 选项列表: 最大高度320px，支持滚动
- 选中项显示勾选图标

### Table 表格
- **表头**: 固定，可点击排序 (升序/降序图标)
- **表格行**: 悬停高亮，支持选中
- **操作列**: 图标按钮组
- **响应式**: 根据屏幕宽度隐藏次要列

### Card 卡片
- 圆角: 12px
- 阴影: 0 4px 6px rgba(0,0,0,0.3)
- 悬停: 阴影加深，Y轴上移2px

### Modal 模态框
- 半透明黑色遮罩
- 居中显示，带关闭按钮
- 入场动画: 淡入 + 缩放

### Tag 标签
- 圆角胶囊形状
- 5种状态颜色对应工单状态

### Pagination 分页
- 页码按钮组 + 上下一页
- 当前页高亮
- 每页条数选择

### Sidebar 侧边栏
- 固定定位，高度100vh
- 导航项: 图标 + 文字，悬停/激活状态高亮
- 可折叠模式
- 底部用户信息和退出按钮

### Rich Text Editor 富文本编辑器
- 工具栏: 标题、加粗、斜体、颜色、列表、链接、图片
- 深色主题适配
- 自定义样式覆盖

## 6. Technical Approach

### 技术栈
- **框架**: React 18 + TypeScript
- **构建工具**: Vite
- **UI库**: Tailwind CSS + 自定义组件
- **图表**: Recharts
- **路由**: React Router v6
- **状态管理**: React Context
- **图标**: Lucide React
- **富文本**: React Quill

### 数据模拟
- 使用本地 localStorage 模拟后端数据持久化
- 初始化工单数据: 18条示例工单
- 系统设置数据: 部门列表、工单类型
- 用户数据: 4个示例用户（各角色一个）

### 数据模型
```typescript
// 用户
interface User {
  id: string;
  username: string;
  password: string;
  name: string;
  avatar?: string;
  department?: string; // 用户所属部门
  role?: 'admin' | 'user' | 'statistician' | 'receiver';
}

// 工单类型
interface TicketTypeOption {
  value: string;
  label: string;
  color: string;
}

// 附件
interface Attachment {
  id: string;
  name: string;
  size: number;
  type: string;
  url: string;
  uploadedAt: string;
}

// 反馈记录
interface TicketFeedback {
  id: string;
  content: string;
  author: string;
  authorRole?: UserRole;
  attachments?: Attachment[];
  createdAt: string;
}

// 工单
interface Ticket {
  id: string;
  title: string;
  type: string;
  typeLabel?: string;
  status: TicketStatus;
  priority: TicketPriority;
  description: string;
  creator: string;
  creatorId?: string;
  department?: string;
  attachments?: Attachment[];
  receivedBy?: string;
  receivedAt?: string;
  feedbackList?: TicketFeedback[];
  createdAt: string;
  updatedAt: string;
}

// 部门
interface Department {
  id: string;
  name: string;
  createdAt: string;
}

// 部门权限配置
interface DepartmentPermission {
  departmentId: string;
  departmentName: string;
}

// 系统设置
interface SystemSettings {
  departments: Department[];
  ticketTypes: TicketTypeOption[];
  rolePermissions: Record<UserRole, Permission[]>;
  departmentPermissions: Record<string, DepartmentPermission[]>;
}
```

### 响应式断点
- `sm`: 640px
- `md`: 768px
- `lg`: 1024px
- `xl`: 1280px
- `2xl`: 1536px

### 路由结构
```
/login          - 登录页
/dashboard      - 仪表盘 (需登录)
/orders         - 工单列表 (需登录 + view_orders 权限)
/orders/new     - 新建工单 (需登录 + create_order 权限)
/orders/:id     - 工单详情 (需登录 + view_orders 权限)
/orders/:id/edit - 编辑工单 (需登录 + view_orders 权限)
/settings       - 系统设置 (仅管理员)
/statistics     - 工单统计 (需登录 + view_statistics 权限)
```

### 用户角色
- **管理员 (admin)**: 拥有系统设置权限，可管理系统用户、权限、部门、工单类型
- **普通用户 (user)**: 可创建和管理自己的工单
- **统计用户 (statistician)**: 可查看工单统计数据，支持日期范围筛选
- **工单接受者 (receiver)**: 接受和处理工单，添加反馈，按部门授权

### 安全工具函数 (src/utils/security.ts)
- `escapeHtml()` - HTML转义
- `stripHtml()` - 去除HTML标签
- `validateUsername()` - 用户名验证
- `validatePassword()` - 密码强度验证
- `validateTitle()` - 标题验证
- `validateDescription()` - 描述验证
- `validateName()` - 姓名验证
- `validateDepartmentName()` - 部门名称验证
- `validateTicketTypeLabel()` - 工单类型验证
- `sanitizeHtml()` - XSS防护清理
- `generateSecureId()` - 安全ID生成
- `containsSensitivePattern()` - 敏感信息检测
- `isSafeFileName()` - 文件名安全检查
- `generateExportFileName()` - 导出文件名生成

## 7. 角色默认权限

```typescript
const defaultRolePermissions: Record<UserRole, Permission[]> = {
  admin: [
    'view_dashboard', 'view_orders', 'create_order', 'edit_order', 
    'delete_order', 'receive_order', 'modify_status', 'add_feedback', 
    'view_statistics', 'manage_settings', 'manage_users', 'select_departments'
  ],
  user: ['view_dashboard', 'view_orders', 'create_order', 'edit_order', 'delete_order'],
  statistician: ['view_dashboard', 'view_orders', 'view_statistics', 'select_departments'],
  receiver: [
    'view_dashboard', 'view_orders', 'receive_order', 'modify_status', 
    'add_feedback', 'view_statistics', 'select_departments'
  ],
};
```

## 8. 示例账号

| 用户名 | 密码 | 角色 | 说明 |
|--------|------|------|------|
| admin | admin123 | 管理员 | 拥有所有权限 |
| user | user123 | 普通用户 | 可创建和管理自己的工单 |
| stat | stat123 | 统计用户 | 可查看统计数据 |
| receiver | receiver123 | 工单接受者 | 按部门接受工单 |
