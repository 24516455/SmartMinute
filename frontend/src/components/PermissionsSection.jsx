import { useEffect, useMemo, useState } from 'react';
import {
  Alert,
  Box,
  Button,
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
} from '@mui/material';
import { Delete, Edit, Search } from '@mui/icons-material';
import { apiRequest } from '../api';
import SectionShell from './SectionShell';
import EmptyState from './EmptyState';

export default function PermissionsSection() {
  const [permissions, setPermissions] = useState([]);
  const [error, setError] = useState('');
  const [open, setOpen] = useState(false);
  const [mode, setMode] = useState('create');
  const [editingPermission, setEditingPermission] = useState(null);
  const [form, setForm] = useState({ name: '', description: '' });
  const [search, setSearch] = useState('');
  const [page, setPage] = useState(0);
  const [rowsPerPage, setRowsPerPage] = useState(5);

  const loadPermissions = async () => {
    try {
      const data = await apiRequest('/permissions');
      setPermissions(data);
    } catch (err) {
      setError(err.message || '权限加载失败');
    }
  };

  useEffect(() => {
    loadPermissions();
  }, []);

  const filteredPermissions = useMemo(() => {
    const keyword = search.trim().toLowerCase();
    return permissions.filter((permission) => !keyword || [permission.name, permission.description].some((value) => (value || '').toLowerCase().includes(keyword)));
  }, [permissions, search]);

  const pagedPermissions = useMemo(() => filteredPermissions.slice(page * rowsPerPage, page * rowsPerPage + rowsPerPage), [filteredPermissions, page, rowsPerPage]);

  const openCreate = () => {
    setMode('create');
    setEditingPermission(null);
    setForm({ name: '', description: '' });
    setOpen(true);
  };

  const openEdit = (permission) => {
    setMode('edit');
    setEditingPermission(permission);
    setForm({ name: permission.name, description: permission.description || '' });
    setOpen(true);
  };

  const submitPermission = async () => {
    try {
      if (mode === 'create') {
        await apiRequest('/permissions', { method: 'POST', body: JSON.stringify(form) });
      } else if (editingPermission) {
        await apiRequest(`/permissions/${editingPermission.id}`, { method: 'PUT', body: JSON.stringify(form) });
      }
      setOpen(false);
      await loadPermissions();
    } catch (err) {
      setError(err.message || '保存权限失败');
    }
  };

  const removePermission = async (permissionId) => {
    if (!window.confirm('确认删除该权限吗？')) return;
    await apiRequest(`/permissions/${permissionId}`, { method: 'DELETE' });
    await loadPermissions();
  };

  return (
    <SectionShell
      title="权限管理"
      description="支持搜索、分页、新增编辑和删除"
      actions={<Button variant="contained" onClick={openCreate}>新建权限</Button>}
    >
      <TextField
        value={search}
        onChange={(e) => { setSearch(e.target.value); setPage(0); }}
        placeholder="搜索权限名 / 描述"
        fullWidth
        sx={{ mb: 2 }}
        InputProps={{ startAdornment: <InputAdornment position="start"><Search /></InputAdornment> }}
      />

      {error && <Alert severity="error" sx={{ mb: 2 }}>{error}</Alert>}
      <Box sx={{ overflowX: 'auto' }}>
        <Table sx={{ minWidth: 900 }}>
          <TableHead>
            <TableRow sx={{ '& th': { bgcolor: '#f8fafc' } }}>
              <TableCell>权限名</TableCell>
              <TableCell>描述</TableCell>
              <TableCell align="right">操作</TableCell>
            </TableRow>
          </TableHead>
          <TableBody>
            {pagedPermissions.length === 0 ? (
              <TableRow>
                <TableCell colSpan={3}>
                  <EmptyState />
                </TableCell>
              </TableRow>
            ) : pagedPermissions.map((permission) => (
              <TableRow key={permission.id} hover>
                <TableCell sx={{ fontWeight: 600 }}>{permission.name}</TableCell>
                <TableCell>{permission.description || '-'}</TableCell>
                <TableCell align="right">
                  <IconButton onClick={() => openEdit(permission)}><Edit /></IconButton>
                  <IconButton onClick={() => removePermission(permission.id)}><Delete /></IconButton>
                </TableCell>
              </TableRow>
            ))}
          </TableBody>
        </Table>
      </Box>

      <TablePagination
        component="div"
        count={filteredPermissions.length}
        page={page}
        onPageChange={(_, newPage) => setPage(newPage)}
        rowsPerPage={rowsPerPage}
        onRowsPerPageChange={(e) => { setRowsPerPage(parseInt(e.target.value, 10)); setPage(0); }}
        rowsPerPageOptions={[5, 10, 20]}
      />

      <Dialog open={open} onClose={() => setOpen(false)} fullWidth maxWidth="sm">
        <DialogTitle>{mode === 'create' ? '新建权限' : '编辑权限'}</DialogTitle>
        <DialogContent>
          <Stack spacing={2} sx={{ mt: 1 }}>
            <TextField label="权限名" value={form.name} onChange={(e) => setForm({ ...form, name: e.target.value })} fullWidth />
            <TextField label="描述" value={form.description} onChange={(e) => setForm({ ...form, description: e.target.value })} fullWidth />
          </Stack>
        </DialogContent>
        <DialogActions>
          <Button onClick={() => setOpen(false)}>取消</Button>
          <Button variant="contained" onClick={submitPermission}>保存</Button>
        </DialogActions>
      </Dialog>
    </SectionShell>
  );
}
