import { useEffect, useMemo, useState } from 'react';
import {
  Alert,
  Box,
  Button,
  Chip,
  Dialog,
  DialogActions,
  DialogContent,
  DialogTitle,
  IconButton,
  InputAdornment,
  Paper,
  Stack,
  Table,
  TableBody,
  TableCell,
  TableHead,
  TablePagination,
  TableRow,
  TextField,
  Typography,
} from '@mui/material';
import { Delete, Edit, Search } from '@mui/icons-material';
import { apiRequest } from '../api';
import SectionShell from './SectionShell';
import EmptyState from './EmptyState';

export default function MeetingSection() {
  const [meetings, setMeetings] = useState([]);
  const [form, setForm] = useState({ title: '', raw_notes: '', summary: '' });
  const [error, setError] = useState('');
  const [open, setOpen] = useState(false);
  const [mode, setMode] = useState('create');
  const [editingMeeting, setEditingMeeting] = useState(null);
  const [search, setSearch] = useState('');
  const [page, setPage] = useState(0);
  const [rowsPerPage, setRowsPerPage] = useState(5);

  const loadMeetings = async () => {
    try {
      const data = await apiRequest('/meetings');
      setMeetings(data);
    } catch (err) {
      setError(err.message || '会议加载失败');
    }
  };

  useEffect(() => {
    loadMeetings();
  }, []);

  const filteredMeetings = useMemo(() => {
    const keyword = search.trim().toLowerCase();
    return meetings.filter((meeting) => !keyword || [meeting.title, meeting.summary, meeting.raw_notes].some((value) => (value || '').toLowerCase().includes(keyword)));
  }, [meetings, search]);

  const pagedMeetings = useMemo(() => filteredMeetings.slice(page * rowsPerPage, page * rowsPerPage + rowsPerPage), [filteredMeetings, page, rowsPerPage]);

  const openCreate = () => {
    setMode('create');
    setEditingMeeting(null);
    setForm({ title: '', raw_notes: '', summary: '' });
    setOpen(true);
  };

  const openEdit = (meeting) => {
    setMode('edit');
    setEditingMeeting(meeting);
    setForm({ title: meeting.title, raw_notes: meeting.raw_notes || '', summary: meeting.summary || '' });
    setOpen(true);
  };

  const submitMeeting = async () => {
    try {
      if (mode === 'create') {
        await apiRequest('/meetings', { method: 'POST', body: JSON.stringify(form) });
      } else if (editingMeeting) {
        await apiRequest(`/meetings/${editingMeeting.id}`, { method: 'PUT', body: JSON.stringify(form) });
      }
      setOpen(false);
      await loadMeetings();
    } catch (err) {
      setError(err.message || '保存会议失败');
    }
  };

  const removeMeeting = async (meetingId) => {
    if (!window.confirm('确认删除该会议吗？')) return;
    await apiRequest(`/meetings/${meetingId}`, { method: 'DELETE' });
    await loadMeetings();
  };

  return (
    <SectionShell
      title="会议管理"
      description="支持搜索、分页、创建、编辑和删除"
      actions={<Button variant="contained" onClick={openCreate}>新建会议</Button>}
    >
      <Stack spacing={2} sx={{ mb: 2 }}>
        <TextField
          value={search}
          onChange={(e) => { setSearch(e.target.value); setPage(0); }}
          placeholder="搜索会议标题 / 纪要 / 原始记录"
          fullWidth
          InputProps={{ startAdornment: <InputAdornment position="start"><Search /></InputAdornment> }}
        />
        {error && <Alert severity="error">{error}</Alert>}
      </Stack>

      <Box sx={{ overflowX: 'auto' }}>
        <Table sx={{ minWidth: 900 }}>
          <TableHead>
            <TableRow sx={{ '& th': { bgcolor: '#f8fafc' } }}>
              <TableCell>标题</TableCell>
              <TableCell>纪要</TableCell>
              <TableCell>原始记录</TableCell>
              <TableCell align="right">操作</TableCell>
            </TableRow>
          </TableHead>
          <TableBody>
            {pagedMeetings.length === 0 ? (
              <TableRow>
                <TableCell colSpan={4}>
                  <EmptyState />
                </TableCell>
              </TableRow>
            ) : pagedMeetings.map((meeting) => (
              <TableRow key={meeting.id} hover>
                <TableCell sx={{ fontWeight: 600 }}>{meeting.title}</TableCell>
                <TableCell>{meeting.summary || '-'}</TableCell>
                <TableCell sx={{ maxWidth: 360 }}>
                  <Typography variant="body2" noWrap title={meeting.raw_notes || ''} color="text.secondary">
                    {meeting.raw_notes || '-'}
                  </Typography>
                </TableCell>
                <TableCell align="right">
                  <IconButton onClick={() => openEdit(meeting)}><Edit /></IconButton>
                  <IconButton onClick={() => removeMeeting(meeting.id)}><Delete /></IconButton>
                </TableCell>
              </TableRow>
            ))}
          </TableBody>
        </Table>
      </Box>

      <TablePagination
        component="div"
        count={filteredMeetings.length}
        page={page}
        onPageChange={(_, newPage) => setPage(newPage)}
        rowsPerPage={rowsPerPage}
        onRowsPerPageChange={(e) => { setRowsPerPage(parseInt(e.target.value, 10)); setPage(0); }}
        rowsPerPageOptions={[5, 10, 20]}
      />

      <Dialog open={open} onClose={() => setOpen(false)} fullWidth maxWidth="md">
        <DialogTitle>{mode === 'create' ? '新建会议' : '编辑会议'}</DialogTitle>
        <DialogContent>
          <Stack spacing={2} sx={{ mt: 1 }}>
            <TextField label="会议标题" value={form.title} onChange={(e) => setForm({ ...form, title: e.target.value })} fullWidth />
            <TextField label="会议原始记录" value={form.raw_notes} onChange={(e) => setForm({ ...form, raw_notes: e.target.value })} fullWidth multiline minRows={6} />
            <TextField label="纪要" value={form.summary} onChange={(e) => setForm({ ...form, summary: e.target.value })} fullWidth multiline minRows={4} />
          </Stack>
        </DialogContent>
        <DialogActions>
          <Button onClick={() => setOpen(false)}>取消</Button>
          <Button variant="contained" onClick={submitMeeting}>保存</Button>
        </DialogActions>
      </Dialog>
    </SectionShell>
  );
}
