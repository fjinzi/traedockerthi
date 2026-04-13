<template>
  <div class="home-container">
    <!-- 顶部导航栏 -->
    <header class="top-header">
      <div class="header-left">
        <div class="logo">
          <el-icon :size="32" color="#409eff"><UserFilled /></el-icon>
          <span class="logo-text">用户管理系统</span>
        </div>
      </div>
      <div class="header-right">
        <div class="user-profile">
          <el-avatar :size="40" :icon="UserFilled" class="user-avatar" />
          <div class="welcome-text-header">
            <span class="welcome-label">欢迎,</span>
            <span class="username">{{ user?.username }}</span>
          </div>
          <el-dropdown @command="handleCommand">
            <el-icon class="dropdown-icon" :size="18"><ArrowDown /></el-icon>
            <template #dropdown>
              <el-dropdown-menu>
                <el-dropdown-item command="profile">个人中心</el-dropdown-item>
                <el-dropdown-item command="settings">系统设置</el-dropdown-item>
                <el-dropdown-item divided command="logout">退出登录</el-dropdown-item>
              </el-dropdown-menu>
            </template>
          </el-dropdown>
        </div>
      </div>
    </header>

    <!-- 主内容区 -->
    <div class="main-content">
      <!-- 左侧侧边栏 -->
      <aside class="sidebar">
        <el-menu
          default-active="1"
          class="sidebar-menu"
          background-color="#1a1a2e"
          text-color="#a0a3bd"
          active-text-color="#409eff"
          :collapse="isCollapse"
          :collapse-transition="false"
        >
          <el-menu-item index="1">
            <el-icon><HomeFilled /></el-icon>
            <template #title><span>首页</span></template>
          </el-menu-item>
          <el-menu-item index="2">
            <el-icon><User /></el-icon>
            <template #title><span>用户管理</span></template>
          </el-menu-item>
          <el-menu-item index="3">
            <el-icon><Setting /></el-icon>
            <template #title><span>系统设置</span></template>
          </el-menu-item>
        </el-menu>
        <div class="collapse-btn" @click="toggleCollapse">
          <el-icon :size="16"><component :is="isCollapse ? ArrowRight : ArrowLeft" /></el-icon>
        </div>
      </aside>

      <!-- 右侧内容区 -->
      <main class="content-area">
        <!-- 欢迎卡片 -->
        <div class="welcome-section">
          <el-card class="welcome-card" shadow="hover">
            <div class="welcome-header">
              <div class="welcome-icon">
                <el-icon :size="56" color="#67c23a"><CircleCheckFilled /></el-icon>
              </div>
              <div class="welcome-text">
                <h1>欢迎回来，{{ user?.username }}！</h1>
                <p>您已成功登录用户管理系统，可以开始使用各项功能</p>
              </div>
            </div>
          </el-card>
        </div>

        <!-- 功能卡片网格 -->
        <div class="feature-grid">
          <el-card class="feature-card" shadow="hover">
            <div class="feature-icon blue">
              <el-icon :size="36"><User /></el-icon>
            </div>
            <div class="feature-info">
              <h3>用户管理</h3>
              <p>管理系统用户信息和权限</p>
            </div>
          </el-card>

          <el-card class="feature-card" shadow="hover">
            <div class="feature-icon green">
              <el-icon :size="36"><DataAnalysis /></el-icon>
            </div>
            <div class="feature-info">
              <h3>数据统计</h3>
              <p>查看系统运行数据报表</p>
            </div>
          </el-card>

          <el-card class="feature-card" shadow="hover">
            <div class="feature-icon orange">
              <el-icon :size="36"><Setting /></el-icon>
            </div>
            <div class="feature-info">
              <h3>系统设置</h3>
              <p>配置系统参数和选项</p>
            </div>
          </el-card>

          <el-card class="feature-card" shadow="hover">
            <div class="feature-icon purple">
              <el-icon :size="36"><Message /></el-icon>
            </div>
            <div class="feature-info">
              <h3>消息中心</h3>
              <p>查看系统通知和消息</p>
            </div>
          </el-card>
        </div>

        <!-- API测试区域 -->
        <el-card class="api-test-card" shadow="hover">
          <template #header>
            <div class="card-header">
              <span><el-icon><Connection /></el-icon> API 连接测试</span>
              <el-button type="primary" size="small" @click="handleTestApi" :loading="testLoading">
                测试后端 API
              </el-button>
            </div>
          </template>
          <div class="api-test-content">
            <div v-if="!testResult" class="test-placeholder">
              <el-icon :size="48" color="#909399"><Monitor /></el-icon>
              <p>点击上方按钮测试后端 API 连接</p>
            </div>
            <div v-else class="test-result">
              <div class="result-header" :class="{ success: testSuccess, error: !testSuccess }">
                <el-icon :size="20"><component :is="testSuccess ? CircleCheckFilled : CircleCloseFilled" /></el-icon>
                <span>{{ testSuccess ? 'API 连接成功' : 'API 连接失败' }}</span>
              </div>
              <pre class="result-code">{{ testResult }}</pre>
            </div>
          </div>
        </el-card>
      </main>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, onMounted } from 'vue';
import { useRouter } from 'vue-router';
import { ElMessage } from 'element-plus';
import {
  UserFilled,
  ArrowDown,
  ArrowLeft,
  ArrowRight,
  HomeFilled,
  User,
  Setting,
  CircleCheckFilled,
  CircleCloseFilled,
  DataAnalysis,
  Message,
  Connection,
  Monitor
} from '@element-plus/icons-vue';
import type { User as UserType } from '@/types';

const router = useRouter();
const user = ref<UserType | null>(null);
const testResult = ref<string>('');
const testSuccess = ref(false);
const testLoading = ref(false);
const isCollapse = ref(false);

onMounted(() => {
  const userData = localStorage.getItem('user');
  if (userData) {
    user.value = JSON.parse(userData);
  } else {
    router.push('/');
  }
});

const toggleCollapse = () => {
  isCollapse.value = !isCollapse.value;
};

const handleCommand = (command: string) => {
  switch (command) {
    case 'logout':
      handleLogout();
      break;
    case 'profile':
      ElMessage.info('个人中心功能开发中');
      break;
    case 'settings':
      ElMessage.info('系统设置功能开发中');
      break;
  }
};

const handleLogout = () => {
  localStorage.removeItem('user');
  ElMessage.success('已退出登录');
  router.push('/');
};

const handleTestApi = async () => {
  testLoading.value = true;
  try {
    const response = await fetch('/api/auth/login', {
      method: 'POST',
      headers: {
        'Content-Type': 'application/json',
      },
      body: JSON.stringify({
        username: 'admin',
        password: '123456',
      }),
    });
    const data = await response.json();
    testResult.value = JSON.stringify(data, null, 2);
    testSuccess.value = data.success === true;
    if (testSuccess.value) {
      ElMessage.success('API 调用成功');
    } else {
      ElMessage.warning('API 返回错误');
    }
  } catch (error) {
    testResult.value = 'API 调用失败：' + error;
    testSuccess.value = false;
    ElMessage.error('API 调用失败');
  } finally {
    testLoading.value = false;
  }
};
</script>

<style scoped>
.home-container {
  min-height: 100vh;
  display: flex;
  flex-direction: column;
  background: #f5f7fa;
}

/* 顶部导航栏 - 增加高度和突出显示 */
.top-header {
  height: 70px;
  background: linear-gradient(135deg, #1a1a2e 0%, #16213e 100%);
  box-shadow: 0 4px 20px rgba(0, 0, 0, 0.15);
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 0 32px;
  z-index: 100;
}

.header-left .logo {
  display: flex;
  align-items: center;
  gap: 14px;
}

.logo-text {
  font-size: 26px;
  font-weight: 700;
  color: #ffffff;
  text-shadow: 0 2px 4px rgba(0, 0, 0, 0.2);
  letter-spacing: 2px;
}

.header-right .user-profile {
  display: flex;
  align-items: center;
  gap: 16px;
  cursor: pointer;
  padding: 10px 18px;
  border-radius: 30px;
  background: rgba(255, 255, 255, 0.1);
  backdrop-filter: blur(10px);
  transition: all 0.3s ease;
  border: 1px solid rgba(255, 255, 255, 0.1);
}

.user-profile:hover {
  background: rgba(255, 255, 255, 0.2);
  transform: translateY(-1px);
  box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2);
}

.user-avatar {
  background: linear-gradient(135deg, #409eff 0%, #1677ff 100%);
  border: 2px solid rgba(255, 255, 255, 0.3);
}

.welcome-text-header {
  display: flex;
  flex-direction: column;
  align-items: flex-start;
  line-height: 1.3;
}

.welcome-label {
  font-size: 12px;
  color: rgba(255, 255, 255, 0.7);
  font-weight: 400;
}

.username {
  font-size: 18px;
  color: #ffffff;
  font-weight: 600;
  text-shadow: 0 1px 2px rgba(0, 0, 0, 0.2);
}

.dropdown-icon {
  color: rgba(255, 255, 255, 0.8);
  transition: transform 0.3s;
}

.user-profile:hover .dropdown-icon {
  transform: rotate(180deg);
}

/* 主内容区 */
.main-content {
  display: flex;
  flex: 1;
  overflow: hidden;
}

/* 侧边栏 - 缩小宽度 */
.sidebar {
  width: v-bind('isCollapse ? "64px" : "180px"');
  background: #1a1a2e;
  flex-shrink: 0;
  transition: width 0.3s ease;
  position: relative;
  display: flex;
  flex-direction: column;
}

.sidebar-menu {
  border-right: none;
  flex: 1;
}

.sidebar-menu:not(.el-menu--collapse) {
  width: 180px;
}

.collapse-btn {
  height: 40px;
  display: flex;
  align-items: center;
  justify-content: center;
  cursor: pointer;
  color: #a0a3bd;
  background: rgba(255, 255, 255, 0.05);
  border-top: 1px solid rgba(255, 255, 255, 0.1);
  transition: all 0.3s;
}

.collapse-btn:hover {
  color: #ffffff;
  background: rgba(255, 255, 255, 0.1);
}

/* 内容区 - 放大并增加内边距 */
.content-area {
  flex: 1;
  padding: 32px 40px;
  overflow-y: auto;
  max-width: 1600px;
  margin: 0 auto;
  width: 100%;
}

/* 欢迎卡片 - 增大并突出显示 */
.welcome-section {
  margin-bottom: 32px;
}

.welcome-card :deep(.el-card__body) {
  padding: 40px 48px;
}

.welcome-header {
  display: flex;
  align-items: center;
  gap: 32px;
}

.welcome-icon {
  width: 100px;
  height: 100px;
  background: linear-gradient(135deg, #f0f9eb 0%, #e6f7d6 100%);
  border-radius: 50%;
  display: flex;
  align-items: center;
  justify-content: center;
  flex-shrink: 0;
  box-shadow: 0 4px 15px rgba(103, 194, 58, 0.2);
}

.welcome-text h1 {
  font-size: 32px;
  color: #1a1a2e;
  margin-bottom: 12px;
  font-weight: 700;
  background: linear-gradient(135deg, #1a1a2e 0%, #409eff 100%);
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
  background-clip: text;
}

.welcome-text p {
  font-size: 16px;
  color: #606266;
  font-weight: 400;
}

/* 功能卡片网格 - 增大卡片 */
.feature-grid {
  display: grid;
  grid-template-columns: repeat(4, 1fr);
  gap: 28px;
  margin-bottom: 32px;
}

.feature-card :deep(.el-card__body) {
  padding: 32px;
  display: flex;
  align-items: center;
  gap: 20px;
}

.feature-icon {
  width: 70px;
  height: 70px;
  border-radius: 16px;
  display: flex;
  align-items: center;
  justify-content: center;
  flex-shrink: 0;
  transition: transform 0.3s ease;
}

.feature-card:hover .feature-icon {
  transform: scale(1.1);
}

.feature-icon.blue {
  background: linear-gradient(135deg, #ecf5ff 0%, #d9ecff 100%);
  color: #409eff;
}

.feature-icon.green {
  background: linear-gradient(135deg, #f0f9eb 0%, #e6f7d6 100%);
  color: #67c23a;
}

.feature-icon.orange {
  background: linear-gradient(135deg, #fdf6ec 0%, #faecd8 100%);
  color: #e6a23c;
}

.feature-icon.purple {
  background: linear-gradient(135deg, #f5f0ff 0%, #ede0ff 100%);
  color: #9254de;
}

.feature-info h3 {
  font-size: 18px;
  color: #303133;
  margin-bottom: 8px;
  font-weight: 600;
}

.feature-info p {
  font-size: 14px;
  color: #909399;
}

/* API测试卡片 */
.api-test-card {
  margin-bottom: 32px;
}

.api-test-card :deep(.el-card__header) {
  padding: 18px 24px;
  background: #fafafa;
}

.card-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  font-weight: 600;
  color: #303133;
  font-size: 16px;
}

.card-header .el-icon {
  margin-right: 10px;
  vertical-align: middle;
}

.api-test-content {
  min-height: 200px;
}

.test-placeholder {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  height: 200px;
  color: #909399;
  gap: 16px;
}

.test-placeholder p {
  font-size: 14px;
}

.test-result {
  border-radius: 8px;
  overflow: hidden;
  border: 1px solid #e4e7ed;
}

.result-header {
  display: flex;
  align-items: center;
  gap: 10px;
  padding: 14px 20px;
  font-size: 15px;
  font-weight: 500;
}

.result-header.success {
  background: #f0f9eb;
  color: #67c23a;
}

.result-header.error {
  background: #fef0f0;
  color: #f56c6c;
}

.result-code {
  background: #1a1a2e;
  color: #a0d2ff;
  padding: 20px;
  margin: 0;
  font-size: 13px;
  line-height: 1.6;
  overflow-x: auto;
  max-height: 300px;
  overflow-y: auto;
  font-family: 'Consolas', 'Monaco', monospace;
}

/* 响应式设计 */
@media (max-width: 1400px) {
  .feature-grid {
    grid-template-columns: repeat(2, 1fr);
  }
}

@media (max-width: 992px) {
  .content-area {
    padding: 24px;
  }

  .welcome-text h1 {
    font-size: 26px;
  }

  .feature-grid {
    grid-template-columns: 1fr;
  }

  .welcome-header {
    flex-direction: column;
    text-align: center;
  }
}

@media (max-width: 768px) {
  .sidebar {
    display: none;
  }

  .top-header {
    padding: 0 16px;
  }

  .logo-text {
    font-size: 20px;
  }

  .welcome-label {
    display: none;
  }
}
</style>
