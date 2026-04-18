import { Box, Paper, Stack, Typography } from '@mui/material';

export default function SectionShell({ title, description, actions, children }) {
  return (
    <Paper sx={{ p: 3, borderRadius: 2, boxShadow: '0 12px 32px rgba(15,23,42,0.08)' }}>
      <Stack direction={{ xs: 'column', md: 'row' }} justifyContent="space-between" alignItems={{ md: 'center' }} spacing={2} sx={{ mb: 2 }}>
        <Box>
          <Typography variant="h5" fontWeight={800} color="#0f172a">
            {title}
          </Typography>
          {description && (
            <Typography variant="body2" color="text.secondary" sx={{ mt: 0.5 }}>
              {description}
            </Typography>
          )}
        </Box>
        {actions}
      </Stack>
      {children}
    </Paper>
  );
}
