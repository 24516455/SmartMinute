import { useState } from 'react';
import { Alert, Box, Button, Paper, Stack, Tab, Tabs, TextField, Typography } from '@mui/material';
import { login, register } from '../auth';

export default function AuthCard({ onSuccess }) {
  const [mode, setMode] = useState('login');
  const [form, setForm] = useState({ username: '', full_name: '', email: '', password: '' });
  const [error, setError] = useState('');
  const [loading, setLoading] = useState(false);

  const handleSubmit = async (event) => {
    event.preventDefault();
    setLoading(true);
    setError('');
    try {
      if (mode === 'login') {
        await login(form.username, form.password);
      } else {
        await register({
          username: form.username,
          full_name: form.full_name || null,
          email: form.email || null,
          password: form.password,
          is_active: true,
        });
        await login(form.username, form.password);
      }
      onSuccess();
    } catch (err) {
      setError(err.message || '操作失败');
    } finally {
      setLoading(false);
    }
  };

  return (
    <Paper sx={{ p: 4, borderRadius: 4, maxWidth: 520, width: '100%' }}>
      <Typography variant="h4" fontWeight={700} gutterBottom>
        SmartMinute
      </Typography>
      {/* <Typography color="text.secondary" sx={{ mb: 3 }}>
        管理后台登录
      </Typography> */}
      <Tabs value={mode} onChange={(_, value) => setMode(value)} sx={{ mb: 2 }}>
        <Tab value="login" label="登录" />
        <Tab value="register" label="注册" />
      </Tabs>
      <Box component="form" onSubmit={handleSubmit}>
        <Stack spacing={2}>
          {mode === 'register' && (
            <>
              <TextField label="姓名" value={form.full_name} onChange={(e) => setForm({ ...form, full_name: e.target.value })} fullWidth />
              <TextField label="邮箱" value={form.email} onChange={(e) => setForm({ ...form, email: e.target.value })} fullWidth />
            </>
          )}
          <TextField label="用户名" value={form.username} onChange={(e) => setForm({ ...form, username: e.target.value })} fullWidth required />
          <TextField label="密码" type="password" value={form.password} onChange={(e) => setForm({ ...form, password: e.target.value })} fullWidth required />
          {error && <Alert severity="error">{error}</Alert>}
          <Button type="submit" variant="contained" size="large" disabled={loading}>
            {loading ? '处理中...' : mode === 'login' ? '登录' : '注册并登录'}
          </Button>
        </Stack>
      </Box>
    </Paper>
  );
}
