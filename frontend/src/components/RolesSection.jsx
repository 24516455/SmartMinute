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
  IconButton,
  InputAdornment,
  InputLabel,
  MenuItem,
  Select,
  Stack,
  Table,
  TableBody,
  TableCell,
  TableHead,
  TablePagination,
  TableRow,
  TextField,
} from '@mui/material';
import { Delete, Edit, Key, Search } from '@mui/icons-material';
import { apiRequest } from '../api';
import SectionShell from './SectionShell';
import EmptyState from './EmptyState';

const emptyForm = { name: '', description: '' };

export default function RolesSection() {
  const [roles, setRoles] = useState([]);
  const [permissions, setPermissions] = useState([]);
  const [error, setError] = useState('');
  const [open, setOpen] = useState(false);
  const [mode, setMode] = useState('create');
  const [editingRole, setEditingRole] = useState(null);
  const [form, setForm] = useState(emptyForm);
  const [permDialogOpen, setPermDialogOpen] = useState(false);
  const [permTarget, setPermTarget] = useState(null);
  const [selectedPermissionIds, setSelectedPermissionIds] = useState([]);
  const [search, setSearch] = useState('');
  const [page, setPage] = useState(0);
  const [rowsPerPage, setRowsPerPage] = useState(5);

  const loadRoles = async () => {
    try {
      const data = await apiRequest('/roles');
      setRoles(data);
    } catch (err) {
      setError(err.message || '角色加载失败');
    }
  };

  const loadPermissions = async () => {
    try {
      const data = await apiRequest('/permissions');
      setPermissions(data);
    } catch (err) {
      setError(err.message || '权限加载失败');
    }
  };

  useEffect(() => {
    loadRoles();
    loadPermissions();
  }, []);

  const filteredRoles = useMemo(() => {
    const keyword = search.trim().toLowerCase();
    return roles.filter((role) => !keyword || [role.name, role.description].some((value) => (value || '').toLowerCase().includes(keyword)));
  }, [roles, search]);

  const pagedRoles = useMemo(() => filteredRoles.slice(page * rowsPerPage, page * rowsPerPage + rowsPerPage), [filteredRoles, page, rowsPerPage]);

  const openCreate = () => {
    setMode('create');
    setEditingRole(null);
    setForm(emptyForm);
    setOpen(true);
  };

  const openEdit = (role) => {
    setMode('edit');
    setEditingRole(role);
    setForm({ name: role.name, description: role.description || '' });
    setOpen(true);
  };

  const submitRole = async () => {
    try {
      if (mode === 'create') {
        await apiRequest('/roles', { method: 'POST', body: JSON.stringify(form) });
      } else if (editingRole) {
        await apiRequest(`/roles/${editingRole.id}`, { method: 'PUT', body: JSON.stringify(form) });
      }
      setOpen(false);
      await loadRoles();
    } catch (err) {
      setError(err.message || '保存角色失败');
    }
  };

  const removeRole = async (roleId) => {
    if (!window.confirm('确认删除该角色吗？')) return;
    await apiRequest(`/roles/${roleId}`, { method: 'DELETE' });
    await loadRoles();
  };

  const openPermissionDialog = (role) => {
    setPermTarget(role);
    setSelectedPermissionIds((role.permissions || []).map((name) => permissions.find((p) => p.name === name)?.id).filter(Boolean));
    setPermDialogOpen(true);
  };

  const savePermissions = async () => {
    await apiRequest(`/roles/${permTarget.id}/permissions`, { method: 'PUT', body: JSON.stringify({ permission_ids: selectedPermissionIds }) });
    setPermDialogOpen(false);
    await loadRoles();
  };

  return (
    <SectionShell
      title="角色管理"
      description="支持搜索、分页、新增编辑、删除和权限分配"
      actions={<Button variant="contained" onClick={openCreate}>新建角色</Button>}
    >
      <TextField
        value={search}
        onChange={(e) => { setSearch(e.target.value); setPage(0); }}
        placeholder="搜索角色名 / 描述"
        fullWidth
        sx={{ mb: 2 }}
        InputProps={{ startAdornment: <InputAdornment position="start"><Search /></InputAdornment> }}
      />

      {error && <Alert severity="error" sx={{ mb: 2 }}>{error}</Alert>}
      <Box sx={{ overflowX: 'auto' }}>
        <Table sx={{ minWidth: 900 }}>
          <TableHead>
            <TableRow sx={{ '& th': { bgcolor: '#f8fafc' } }}>
              <TableCell>角色名</TableCell>
              <TableCell>描述</TableCell>
              <TableCell>权限数量</TableCell>
              <TableCell>权限</TableCell>
              <TableCell align="right">操作</TableCell>
            </TableRow>
          </TableHead>
          <TableBody>
            {pagedRoles.length === 0 ? (
              <TableRow>
                <TableCell colSpan={5}>
                  <EmptyState />
                </TableCell>
              </TableRow>
            ) : pagedRoles.map((role) => (
              <TableRow key={role.id} hover>
                <TableCell sx={{ fontWeight: 600 }}>{role.name}</TableCell>
                <TableCell>{role.description || '-'}</TableCell>
                <TableCell><Chip size="small" label={(role.permissions || []).length} /></TableCell>
                <TableCell>{(role.permissions || []).join('、') || '-'}</TableCell>
                <TableCell align="right">
                  <IconButton onClick={() => openPermissionDialog(role)}><Key /></IconButton>
                  <IconButton onClick={() => openEdit(role)}><Edit /></IconButton>
                  <IconButton onClick={() => removeRole(role.id)}><Delete /></IconButton>
                </TableCell>
              </TableRow>
            ))}
          </TableBody>
        </Table>
      </Box>

      <TablePagination
        component="div"
        count={filteredRoles.length}
        page={page}
        onPageChange={(_, newPage) => setPage(newPage)}
        rowsPerPage={rowsPerPage}
        onRowsPerPageChange={(e) => { setRowsPerPage(parseInt(e.target.value, 10)); setPage(0); }}
        rowsPerPageOptions={[5, 10, 20]}
      />

      <Dialog open={open} onClose={() => setOpen(false)} fullWidth maxWidth="sm">
        <DialogTitle>{mode === 'create' ? '新建角色' : '编辑角色'}</DialogTitle>
        <DialogContent>
          <Stack spacing={2} sx={{ mt: 1 }}>
            <TextField label="角色名" value={form.name} onChange={(e) => setForm({ ...form, name: e.target.value })} fullWidth />
            <TextField label="描述" value={form.description} onChange={(e) => setForm({ ...form, description: e.target.value })} fullWidth />
          </Stack>
        </DialogContent>
        <DialogActions>
          <Button onClick={() => setOpen(false)}>取消</Button>
          <Button variant="contained" onClick={submitRole}>保存</Button>
        </DialogActions>
      </Dialog>

      <Dialog open={permDialogOpen} onClose={() => setPermDialogOpen(false)} fullWidth maxWidth="sm">
        <DialogTitle>分配权限 - {permTarget?.name}</DialogTitle>
        <DialogContent>
          <Stack spacing={2} sx={{ mt: 1 }}>
            <FormControl fullWidth>
              <InputLabel>选择权限</InputLabel>
              <Select multiple value={selectedPermissionIds} label="选择权限" onChange={(e) => setSelectedPermissionIds(typeof e.target.value === 'string' ? e.target.value.split(',') : e.target.value)}>
                {permissions.map((permission) => (
                  <MenuItem key={permission.id} value={permission.id}>{permission.name}</MenuItem>
                ))}
              </Select>
            </FormControl>
          </Stack>
        </DialogContent>
        <DialogActions>
          <Button onClick={() => setPermDialogOpen(false)}>取消</Button>
          <Button variant="contained" onClick={savePermissions}>保存</Button>
        </DialogActions>
      </Dialog>
    </SectionShell>
  );
}
