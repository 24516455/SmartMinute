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
  MenuItem,
  Stack,
  Table,
  TableBody,
  TableCell,
  TableHead,
  TablePagination,
  TableRow,
  TextField,
} from '@mui/material';
import { Delete, Edit, Search } from '@mui/icons-material';
import { apiRequest } from '../api';
import SectionShell from './SectionShell';
import EmptyState from './EmptyState';

export default function TaskSection() {
  const [tasks, setTasks] = useState([]);
  const [meetings, setMeetings] = useState([]);
  const [form, setForm] = useState({ meeting_id: '', title: '', assignee: '', due_date: '', status: 'todo', notes: '' });
  const [error, setError] = useState('');
  const [open, setOpen] = useState(false);
  const [mode, setMode] = useState('create');
  const [editingTask, setEditingTask] = useState(null);
  const [search, setSearch] = useState('');
  const [statusFilter, setStatusFilter] = useState('all');
  const [page, setPage] = useState(0);
  const [rowsPerPage, setRowsPerPage] = useState(5);

  const loadTasks = async () => {
    try {
      const data = await apiRequest('/tasks');
      setTasks(data);
    } catch (err) {
      setError(err.message || '任务加载失败');
    }
  };

  const loadMeetings = async () => {
    try {
      const data = await apiRequest('/meetings');
      setMeetings(data);
    } catch (err) {
      setError(err.message || '会议加载失败');
    }
  };

  useEffect(() => {
    loadTasks();
    loadMeetings();
  }, []);

  const meetingTitleById = useMemo(() => Object.fromEntries(meetings.map((m) => [m.id, m.title])), [meetings]);

  const filteredTasks = useMemo(() => {
    const keyword = search.trim().toLowerCase();
    return tasks.filter((task) => {
      const matchesKeyword = !keyword || [task.title, task.assignee, meetingTitleById[task.meeting_id], String(task.meeting_id)].some((value) => (value || '').toLowerCase().includes(keyword));
      const matchesStatus = statusFilter === 'all' || task.status === statusFilter;
      return matchesKeyword && matchesStatus;
    });
  }, [tasks, search, statusFilter, meetingTitleById]);

  const pagedTasks = useMemo(() => filteredTasks.slice(page * rowsPerPage, page * rowsPerPage + rowsPerPage), [filteredTasks, page, rowsPerPage]);

  const openCreate = () => {
    setMode('create');
    setEditingTask(null);
    setForm({ meeting_id: '', title: '', assignee: '', due_date: '', status: 'todo', notes: '' });
    setOpen(true);
  };

  const openEdit = (task) => {
    setMode('edit');
    setEditingTask(task);
    setForm({ meeting_id: String(task.meeting_id), title: task.title, assignee: task.assignee || '', due_date: task.due_date || '', status: task.status, notes: task.notes || '' });
    setOpen(true);
  };

  const submitTask = async () => {
    try {
      const payload = { ...form, meeting_id: Number(form.meeting_id) };
      if (mode === 'create') {
        await apiRequest('/tasks', { method: 'POST', body: JSON.stringify(payload) });
      } else if (editingTask) {
        await apiRequest(`/tasks/${editingTask.id}`, { method: 'PUT', body: JSON.stringify(payload) });
      }
      setOpen(false);
      await loadTasks();
    } catch (err) {
      setError(err.message || '保存任务失败');
    }
  };

  const removeTask = async (taskId) => {
    if (!window.confirm('确认删除该任务吗？')) return;
    await apiRequest(`/tasks/${taskId}`, { method: 'DELETE' });
    await loadTasks();
  };

  return (
    <SectionShell
      title="任务管理"
      description="支持搜索、状态筛选、分页、创建、编辑和删除"
      actions={<Button variant="contained" onClick={openCreate}>新建任务</Button>}
    >
      <Stack direction={{ xs: 'column', md: 'row' }} spacing={2} sx={{ mb: 2 }}>
        <TextField
          value={search}
          onChange={(e) => { setSearch(e.target.value); setPage(0); }}
          placeholder="搜索任务标题 / 负责人 / 会议"
          fullWidth
          InputProps={{ startAdornment: <InputAdornment position="start"><Search /></InputAdornment> }}
        />
        <TextField select label="状态" value={statusFilter} onChange={(e) => { setStatusFilter(e.target.value); setPage(0); }} sx={{ minWidth: 160 }}>
          <MenuItem value="all">全部</MenuItem>
          <MenuItem value="todo">todo</MenuItem>
          <MenuItem value="doing">doing</MenuItem>
          <MenuItem value="done">done</MenuItem>
        </TextField>
      </Stack>

      {error && <Alert severity="error" sx={{ mb: 2 }}>{error}</Alert>}
      <Box sx={{ overflowX: 'auto' }}>
        <Table sx={{ minWidth: 1000 }}>
          <TableHead>
            <TableRow sx={{ '& th': { bgcolor: '#f8fafc' } }}>
              <TableCell>标题</TableCell>
              <TableCell>会议</TableCell>
              <TableCell>负责人</TableCell>
              <TableCell>截止日期</TableCell>
              <TableCell>状态</TableCell>
              <TableCell align="right">操作</TableCell>
            </TableRow>
          </TableHead>
          <TableBody>
            {pagedTasks.length === 0 ? (
              <TableRow>
                <TableCell colSpan={6}>
                  <EmptyState />
                </TableCell>
              </TableRow>
            ) : pagedTasks.map((task) => (
              <TableRow key={task.id} hover>
                <TableCell sx={{ fontWeight: 600 }}>{task.title}</TableCell>
                <TableCell>{meetingTitleById[task.meeting_id] || task.meeting_id}</TableCell>
                <TableCell>{task.assignee || '-'}</TableCell>
                <TableCell>{task.due_date || '-'}</TableCell>
                <TableCell><Chip size="small" label={task.status} /></TableCell>
                <TableCell align="right">
                  <IconButton onClick={() => openEdit(task)}><Edit /></IconButton>
                  <IconButton onClick={() => removeTask(task.id)}><Delete /></IconButton>
                </TableCell>
              </TableRow>
            ))}
          </TableBody>
        </Table>
      </Box>

      <TablePagination
        component="div"
        count={filteredTasks.length}
        page={page}
        onPageChange={(_, newPage) => setPage(newPage)}
        rowsPerPage={rowsPerPage}
        onRowsPerPageChange={(e) => { setRowsPerPage(parseInt(e.target.value, 10)); setPage(0); }}
        rowsPerPageOptions={[5, 10, 20]}
      />

      <Dialog open={open} onClose={() => setOpen(false)} fullWidth maxWidth="md">
        <DialogTitle>{mode === 'create' ? '新建任务' : '编辑任务'}</DialogTitle>
        <DialogContent>
          <Stack spacing={2} sx={{ mt: 1 }}>
            <TextField select label="会议" value={form.meeting_id} onChange={(e) => setForm({ ...form, meeting_id: e.target.value })} fullWidth>
              {meetings.map((meeting) => (
                <MenuItem key={meeting.id} value={meeting.id}>{meeting.title}</MenuItem>
              ))}
            </TextField>
            <TextField label="任务标题" value={form.title} onChange={(e) => setForm({ ...form, title: e.target.value })} fullWidth />
            <TextField label="负责人" value={form.assignee} onChange={(e) => setForm({ ...form, assignee: e.target.value })} fullWidth />
            <TextField label="截止日期" value={form.due_date} onChange={(e) => setForm({ ...form, due_date: e.target.value })} fullWidth />
            <TextField select label="状态" value={form.status} onChange={(e) => setForm({ ...form, status: e.target.value })} fullWidth>
              <MenuItem value="todo">todo</MenuItem>
              <MenuItem value="doing">doing</MenuItem>
              <MenuItem value="done">done</MenuItem>
            </TextField>
            <TextField label="备注" value={form.notes} onChange={(e) => setForm({ ...form, notes: e.target.value })} fullWidth multiline minRows={4} />
          </Stack>
        </DialogContent>
        <DialogActions>
          <Button onClick={() => setOpen(false)}>取消</Button>
          <Button variant="contained" onClick={submitTask}>保存</Button>
        </DialogActions>
      </Dialog>
    </SectionShell>
  );
}
