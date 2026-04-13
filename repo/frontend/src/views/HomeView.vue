<template>
  <div class="home-container">
    <div class="home-box">
      <div class="header">
        <h1 class="title">用户管理系统</h1>
        <div class="user-info">
          <span class="welcome-text">欢迎，{{ user?.username }}</span>
          <el-button type="danger" size="small" @click="handleLogout">退出登录</el-button>
        </div>
      </div>
      
      <div class="content">
        <el-result
          icon="success"
          title="登录成功"
          sub-title="您已成功登录系统，可以开始使用各项功能"
        >
          <template #extra>
            <el-button type="primary" @click="handleTestApi">测试后端 API</el-button>
          </template>
        </el-result>
        
        <div v-if="testResult" class="test-result">
          <h3>API 测试结果：</h3>
          <pre>{{ testResult }}</pre>
        </div>
      </div>
      
      <div class="footer">
        <p>当前用户角色：{{ user?.role }}</p>
        <p>账号状态：{{ user?.status === 'active' ? '正常' : '禁用' }}</p>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, onMounted } from 'vue';
import { useRouter } from 'vue-router';
import { ElMessage } from 'element-plus';
import type { User } from '@/types';

const router = useRouter();
const user = ref<User | null>(null);
const testResult = ref<string>('');

onMounted(() => {
  const userData = localStorage.getItem('user');
  if (userData) {
    user.value = JSON.parse(userData);
  } else {
    router.push('/');
  }
});

const handleLogout = () => {
  localStorage.removeItem('user');
  ElMessage.success('已退出登录');
  router.push('/');
};

const handleTestApi = async () => {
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
    ElMessage.success('API 调用成功');
  } catch (error) {
    testResult.value = 'API 调用失败：' + error;
    ElMessage.error('API 调用失败');
  }
};
</script>

<style scoped>
.home-container {
  display: flex;
  justify-content: center;
  align-items: center;
  min-height: 100vh;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
}

.home-box {
  width: 600px;
  padding: 40px;
  background: white;
  border-radius: 10px;
  box-shadow: 0 10px 40px rgba(0, 0, 0, 0.2);
}

.header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding-bottom: 20px;
  border-bottom: 1px solid #eee;
  margin-bottom: 20px;
}

.title {
  color: #333;
  font-size: 24px;
  margin: 0;
}

.user-info {
  display: flex;
  align-items: center;
  gap: 15px;
}

.welcome-text {
  color: #666;
  font-size: 14px;
}

.content {
  text-align: center;
  padding: 20px 0;
}

.test-result {
  margin-top: 20px;
  padding: 20px;
  background: #f5f7fa;
  border-radius: 5px;
  text-align: left;
}

.test-result h3 {
  margin-bottom: 10px;
  color: #333;
  font-size: 14px;
}

.test-result pre {
  background: #2d2d2d;
  color: #f8f8f2;
  padding: 15px;
  border-radius: 5px;
  overflow-x: auto;
  font-size: 12px;
  margin: 0;
}

.footer {
  margin-top: 20px;
  padding-top: 20px;
  border-top: 1px solid #eee;
  text-align: center;
}

.footer p {
  margin: 5px 0;
  color: #666;
  font-size: 14px;
}
</style>
