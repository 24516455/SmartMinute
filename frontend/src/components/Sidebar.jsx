import { Badge, HomeWork, ManageAccounts, VerifiedUser, ViewList } from '@mui/icons-material';
import { Box, Divider, Drawer, List, ListItemButton, ListItemIcon, ListItemText, Toolbar, Typography } from '@mui/material';

const drawerWidth = 250;

const items = [
  { key: 'meetings', label: '会议管理', icon: <HomeWork fontSize="small" /> },
  { key: 'tasks', label: '任务管理', icon: <ViewList fontSize="small" /> },
  { key: 'users', label: '用户管理', icon: <ManageAccounts fontSize="small" /> },
  { key: 'roles', label: '角色管理', icon: <Badge fontSize="small" /> },
  { key: 'permissions', label: '权限管理', icon: <VerifiedUser fontSize="small" /> },
];

export default function Sidebar({ active, onChange }) {
  return (
    <Drawer
      variant="permanent"
      sx={{
        width: drawerWidth,
        flexShrink: 0,
        '& .MuiDrawer-paper': {
          width: drawerWidth,
          boxSizing: 'border-box',
          borderRight: '1px solid #e2e8f0',
          bgcolor: '#0f172a',
          color: '#e2e8f0',
        },
      }}
    >
      <Toolbar sx={{ minHeight: 88, px: 3 }}>
        <Box>
          <Typography variant="h6" fontWeight={800} letterSpacing={0.5}>
            SmartMinute
          </Typography>
          <Typography variant="body2" sx={{ opacity: 0.75 }}>
            管理后台
          </Typography>
        </Box>
      </Toolbar>

      <Divider sx={{ borderColor: 'rgba(226,232,240,0.12)' }} />

      <List sx={{ px: 1.5, py: 2 }}>
        {items.map((item) => (
          <ListItemButton
            key={item.key}
            selected={active === item.key}
            onClick={() => onChange(item.key)}
            sx={{
              mb: 0.5,
              borderRadius: 2,
              color: '#cbd5e1',
              '&.Mui-selected': {
                bgcolor: 'rgba(59,130,246,0.18)',
                color: '#fff',
                '&:hover': { bgcolor: 'rgba(59,130,246,0.22)' },
              },
              '&:hover': { bgcolor: 'rgba(148,163,184,0.12)' },
            }}
          >
            <ListItemIcon sx={{ minWidth: 38, color: 'inherit' }}>{item.icon}</ListItemIcon>
            <ListItemText primary={item.label} />
          </ListItemButton>
        ))}
      </List>
    </Drawer>
  );
}
