import { useMemo, useState } from 'react';
import { AppBar, Box, Button, Container, Grid, Paper, Toolbar, Typography } from '@mui/material';
import { Badge, VerifiedUser, Person, Login } from '@mui/icons-material';
import MeetingSection from './MeetingSection';
import TaskSection from './TaskSection';
import UsersSection from './UsersSection';
import RolesSection from './RolesSection';
import PermissionsSection from './PermissionsSection';
import Sidebar from './Sidebar';
import AudioSection from './AudioSection';

export default function Dashboard({ user, onLogout }) {
  const [active, setActive] = useState('meetings');

  const metrics = useMemo(() => [
    { label: '当前用户', value: user?.username || '-', icon: <Person sx={{ color: '#2563eb' }} />, tint: '#eff6ff' },
    { label: '角色', value: (user?.roles || []).length || 0, icon: <Badge sx={{ color: '#7c3aed' }} />, tint: '#f5f3ff' },
    { label: '权限', value: (user?.permissions || []).length || 0, icon: <VerifiedUser sx={{ color: '#059669' }} />, tint: '#ecfdf5' },
    { label: '登录状态', value: '已登录', icon: <Login sx={{ color: '#ea580c' }} />, tint: '#fff7ed' },
  ], [user]);

  const renderContent = () => {
    switch (active) {
      case 'tasks':
        return <TaskSection />;
      case 'audio':
        return <AudioSection />;
      case 'users':
        return <UsersSection />;
      case 'roles':
        return <RolesSection />;
      case 'permissions':
        return <PermissionsSection />;
      case 'meetings':
      default:
        return <MeetingSection />;
    }
  };

  return (
    <Box sx={{ minHeight: '100vh', bgcolor: '#f8fafc', display: 'flex' }}>
      <Sidebar active={active} onChange={setActive} />
      <Box sx={{ flex: 1 }}>
        <AppBar position="sticky" elevation={0} sx={{ bgcolor: 'rgba(248,250,252,0.85)', backdropFilter: 'blur(10px)', borderBottom: '1px solid #e2e8f0' }}>
          <Toolbar>
            <Box sx={{ flexGrow: 1 }} />
            <Typography sx={{ mr: 2 }} color="text.secondary">
              {user?.username}
            </Typography>
            <Button variant="outlined" onClick={onLogout}>
              退出登录
            </Button>
          </Toolbar>
        </AppBar>

        <Container maxWidth="xl" sx={{ py: 3 }}>
          <Grid container spacing={2} sx={{ mb: 3 }}>
            {metrics.map((item) => (
              <Grid item xs={12} sm={6} md={3} key={item.label}>
                <Paper
                  sx={{
                    p: 2.5,
                    borderRadius: 2,
                    boxShadow: '0 12px 28px rgba(15,23,42,0.07)',
                    background: `linear-gradient(135deg, ${item.tint} 0%, #ffffff 100%)`,
                    border: '1px solid rgba(148,163,184,0.18)',
                    position: 'relative',
                    overflow: 'hidden',
                  }}
                >
                  <Box sx={{ display: 'flex', alignItems: 'center', justifyContent: 'space-between' }}>
                    <Box>
                      <Typography variant="body2" color="text.secondary">
                        {item.label}
                      </Typography>
                      <Typography variant="h5" fontWeight={800} sx={{ mt: 0.5, color: '#0f172a' }}>
                        {item.value}
                      </Typography>
                    </Box>
                    <Box
                      sx={{
                        width: 44,
                        height: 44,
                        borderRadius: 2,
                        display: 'grid',
                        placeItems: 'center',
                        bgcolor: 'rgba(255,255,255,0.72)',
                        boxShadow: 'inset 0 0 0 1px rgba(148,163,184,0.14)',
                      }}
                    >
                      {item.icon}
                    </Box>
                  </Box>
                </Paper>
              </Grid>
            ))}
          </Grid>

          {renderContent()}
        </Container>
      </Box>
    </Box>
  );
}
