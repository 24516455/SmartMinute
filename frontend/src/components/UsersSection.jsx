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
  FormControl,
  FormControlLabel,
  IconButton,
  InputAdornment,
  InputLabel,
  MenuItem,
  Select,
  Stack,
  Switch,
  Table,
  TableBody,
  TableCell,
  TableHead,
  TablePagination,
  TableRow,
  TextField,
} from '@mui/material';
import { Delete, Edit, Groups, Search } from '@mui/icons-material';
import { apiRequest } from '../api';
import SectionShell from './SectionShell';
import EmptyState from './EmptyState';

const emptyForm = { username: '', full_name: '', email: '', password: '', is_active: true };

export default function UsersSection() {
  const [users, setUsers] = useState([]);
  const [roles, setRoles] = useState([]);
  const [error, setError] = useState('');
  const [open, setOpen] = useState(false);
  const [mode, setMode] = useState('create');
  const [editingUser, setEditingUser] = useState(null);
  const [form, setForm] = useState(emptyForm);
  const [roleDialogOpen, setRoleDialogOpen] = useState(false);
  const [roleTarget, setRoleTarget] = useState(null);
  const [selectedRoleIds, setSelectedRoleIds] = useState([]);
  const [search, setSearch] = useState('');
  const [statusFilter, setStatusFilter] = useState('all');
  const [page, setPage] = useState(0);
  const [rowsPerPage, setRowsPerPage] = useState(5);

  const loadUsers = async () => {
    try {
      const data = await apiRequest('/users');
      setUsers(data);
    } catch (err) {
      setError(err.message || '用户加载失败');
    }
  };

  const loadRoles = async () => {
    try {
      const data = await apiRequest('/roles');
      setRoles(data);
    } catch (err) {
      setError(err.message || '角色加载失败');
    }
  };

  useEffect(() => {
    loadUsers();
    loadRoles();
  }, []);

  const filteredUsers = useMemo(() => {
    const keyword = search.trim().toLowerCase();
    return users.filter((user) => {
      const matchesKeyword = !keyword || [user.username, user.full_name, user.email].some((value) => (value || '').toLowerCase().includes(keyword));
      const matchesStatus = statusFilter === 'all' || (statusFilter === 'active' ? user.is_active : !user.is_active);
      return matchesKeyword && matchesStatus;
    });
  }, [users, search, statusFilter]);

  const pagedUsers = useMemo(() => filteredUsers.slice(page * rowsPerPage, page * rowsPerPage + rowsPerPage), [filteredUsers, page, rowsPerPage]);

  const openCreate = () => {
    setMode('create');
    setEditingUser(null);
    setForm(emptyForm);
    setOpen(true);
  };

  const openEdit = (user) => {
    setMode('edit');
    setEditingUser(user);
    setForm({ username: user.username, full_name: user.full_name || '', email: user.email || '', password: '', is_active: user.is_active });
    setOpen(true);
  };

  const submitUser = async () => {
    try {
      if (mode === 'create') {
        await apiRequest('/users', {
          method: 'POST',
          body: JSON.stringify({ ...form, full_name: form.full_name || null, email: form.email || null }),
        });
      } else if (editingUser) {
        const payload = { full_name: form.full_name || null, email: form.email || null, is_active: form.is_active };
        if (form.password) payload.password = form.password;
        await apiRequest(`/users/${editingUser.id}`, { method: 'PUT', body: JSON.stringify(payload) });
      }
      setOpen(false);
      await loadUsers();
    } catch (err) {
      setError(err.message || '保存用户失败');
    }
  };

  const removeUser = async (userId) => {
    if (!window.confirm('确认删除该用户吗？')) return;
    await apiRequest(`/users/${userId}`, { method: 'DELETE' });
    await loadUsers();
  };

  const openRoleDialog = (user) => {
    setRoleTarget(user);
    setSelectedRoleIds((user.roles || []).map((roleName) => roles.find((role) => role.name === roleName)?.id).filter(Boolean));
    setRoleDialogOpen(true);
  };

  const saveRoles = async () => {
    await apiRequest(`/users/${roleTarget.id}/roles`, { method: 'PUT', body: JSON.stringify({ role_ids: selectedRoleIds }) });
    setRoleDialogOpen(false);
    await loadUsers();
  };

  return (
    <SectionShell
      title="用户管理"
      description="支持搜索、筛选、分页、新增编辑、删除和角色分配"
      actions={<Button variant="contained" onClick={openCreate}>新建用户</Button>}
    >
      <Stack direction={{ xs: 'column', md: 'row' }} spacing={2} sx={{ mb: 2 }}>
        <TextField
          value={search}
          onChange={(e) => { setSearch(e.target.value); setPage(0); }}
          placeholder="搜索用户名 / 姓名 / 邮箱"
          fullWidth
          InputProps={{ startAdornment: <InputAdornment position="start"><Search /></InputAdornment> }}
        />
        <TextField select label="状态" value={statusFilter} onChange={(e) => { setStatusFilter(e.target.value); setPage(0); }} sx={{ minWidth: 160 }}>
          <MenuItem value="all">全部</MenuItem>
          <MenuItem value="active">启用</MenuItem>
          <MenuItem value="inactive">禁用</MenuItem>
        </TextField>
      </Stack>

      {error && <Alert severity="error" sx={{ mb: 2 }}>{error}</Alert>}
      <Box sx={{ overflowX: 'auto' }}>
        <Table sx={{ minWidth: 900 }}>
          <TableHead>
            <TableRow sx={{ '& th': { bgcolor: '#f8fafc' } }}>
              <TableCell>用户名</TableCell>
              <TableCell>姓名</TableCell>
              <TableCell>邮箱</TableCell>
              <TableCell>状态</TableCell>
              <TableCell>角色</TableCell>
              <TableCell align="right">操作</TableCell>
            </TableRow>
          </TableHead>
          <TableBody>
            {pagedUsers.length === 0 ? (
              <TableRow>
                <TableCell colSpan={6}>
                  <EmptyState />
                </TableCell>
              </TableRow>
            ) : pagedUsers.map((user) => (
              <TableRow key={user.id} hover>
                <TableCell sx={{ fontWeight: 600 }}>{user.username}</TableCell>
                <TableCell>{user.full_name || '-'}</TableCell>
                <TableCell>{user.email || '-'}</TableCell>
                <TableCell>
                  <Chip size="small" color={user.is_active ? 'success' : 'default'} label={user.is_active ? '启用' : '禁用'} />
                </TableCell>
                <TableCell>{(user.roles || []).join('、') || '-'}</TableCell>
                <TableCell align="right">
                  <IconButton onClick={() => openRoleDialog(user)}><Groups /></IconButton>
                  <IconButton onClick={() => openEdit(user)}><Edit /></IconButton>
                  <IconButton onClick={() => removeUser(user.id)}><Delete /></IconButton>
                </TableCell>
              </TableRow>
            ))}
          </TableBody>
        </Table>
      </Box>

      <TablePagination
        component="div"
        count={filteredUsers.length}
        page={page}
        onPageChange={(_, newPage) => setPage(newPage)}
        rowsPerPage={rowsPerPage}
        onRowsPerPageChange={(e) => { setRowsPerPage(parseInt(e.target.value, 10)); setPage(0); }}
        rowsPerPageOptions={[5, 10, 20]}
      />

      <Dialog open={open} onClose={() => setOpen(false)} fullWidth maxWidth="sm">
        <DialogTitle>{mode === 'create' ? '新建用户' : '编辑用户'}</DialogTitle>
        <DialogContent>
          <Stack spacing={2} sx={{ mt: 1 }}>
            <TextField label="用户名" value={form.username} disabled={mode === 'edit'} onChange={(e) => setForm({ ...form, username: e.target.value })} fullWidth />
            <TextField label="姓名" value={form.full_name} onChange={(e) => setForm({ ...form, full_name: e.target.value })} fullWidth />
            <TextField label="邮箱" value={form.email} onChange={(e) => setForm({ ...form, email: e.target.value })} fullWidth />
            <TextField label={mode === 'create' ? '密码' : '新密码（可选）'} type="password" value={form.password} onChange={(e) => setForm({ ...form, password: e.target.value })} fullWidth />
            <FormControlLabel control={<Switch checked={form.is_active} onChange={(e) => setForm({ ...form, is_active: e.target.checked })} />} label={form.is_active ? '启用状态' : '禁用状态'} />
          </Stack>
        </DialogContent>
        <DialogActions>
          <Button onClick={() => setOpen(false)}>取消</Button>
          <Button variant="contained" onClick={submitUser}>保存</Button>
        </DialogActions>
      </Dialog>

      <Dialog open={roleDialogOpen} onClose={() => setRoleDialogOpen(false)} fullWidth maxWidth="sm">
        <DialogTitle>分配角色 - {roleTarget?.username}</DialogTitle>
        <DialogContent>
          <Stack spacing={2} sx={{ mt: 1 }}>
            <FormControl fullWidth>
              <InputLabel>选择角色</InputLabel>
              <Select multiple value={selectedRoleIds} label="选择角色" onChange={(e) => setSelectedRoleIds(typeof e.target.value === 'string' ? e.target.value.split(',') : e.target.value)}>
                {roles.map((role) => (
                  <MenuItem key={role.id} value={role.id}>{role.name}</MenuItem>
                ))}
              </Select>
            </FormControl>
          </Stack>
        </DialogContent>
        <DialogActions>
          <Button onClick={() => setRoleDialogOpen(false)}>取消</Button>
          <Button variant="contained" onClick={saveRoles}>保存</Button>
        </DialogActions>
      </Dialog>
    </SectionShell>
  );
}
