import { Box, Typography } from '@mui/material';

export default function EmptyState({ title = '暂无数据', description = '当前没有可显示的内容' }) {
  return (
    <Box sx={{ py: 6, textAlign: 'center', color: 'text.secondary' }}>
      <Typography variant="h6" fontWeight={800} color="#0f172a">
        {title}
      </Typography>
      <Typography variant="body2" sx={{ mt: 1 }}>
        {description}
      </Typography>
    </Box>
  );
}
