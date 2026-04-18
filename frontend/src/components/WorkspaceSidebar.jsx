import { HomeWork, Mic, PlayArrow, ViewList } from '@mui/icons-material';
import { Box, Divider, Drawer, List, ListItemButton, ListItemIcon, ListItemText, Toolbar, Typography } from '@mui/material';

const drawerWidth = 250;

const items = [
  { key: 'meetings', label: '我的会议', icon: <HomeWork fontSize="small" /> },
  { key: 'tasks', label: '我的任务', icon: <ViewList fontSize="small" /> },
  { key: 'audio', label: '音频转写', icon: <Mic fontSize="small" /> },
  { key: 'minutes', label: '会议纪要', icon: <PlayArrow fontSize="small" /> },
];

export default function WorkspaceSidebar({ active, onChange }) {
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
          bgcolor: '#111827',
          color: '#e5e7eb',
        },
      }}
    >
      <Toolbar sx={{ minHeight: 88, px: 3 }}>
        <Box>
          <Typography variant="h6" fontWeight={800} letterSpacing={0.5}>
            SmartMinute
          </Typography>
          <Typography variant="body2" sx={{ opacity: 0.75 }}>
            用户工作台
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
                bgcolor: 'rgba(16,185,129,0.18)',
                color: '#fff',
                '&:hover': { bgcolor: 'rgba(16,185,129,0.22)' },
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
