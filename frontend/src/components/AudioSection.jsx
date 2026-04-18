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
  InputAdornment,
  LinearProgress,
  MenuItem,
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
import { CloudUpload, Science, Search, Visibility } from '@mui/icons-material';
import { apiRequest } from '../api';
import SectionShell from './SectionShell';
import EmptyState from './EmptyState';
import AudioDetailDialog from './AudioDetailDialog';

export default function AudioSection() {
  const [audios, setAudios] = useState([]);
  const [meetings, setMeetings] = useState([]);
  const [error, setError] = useState('');
  const [search, setSearch] = useState('');
  const [page, setPage] = useState(0);
  const [rowsPerPage, setRowsPerPage] = useState(5);
  const [uploadOpen, setUploadOpen] = useState(false);
  const [processingId, setProcessingId] = useState(null);
  const [form, setForm] = useState({ meeting_id: '', file: null });
  const [uploading, setUploading] = useState(false);
  const [refreshing, setRefreshing] = useState(false);
  const [detailOpen, setDetailOpen] = useState(false);
  const [selectedAudio, setSelectedAudio] = useState(null);
  const [audioSrc, setAudioSrc] = useState('');
  const [audioLoading, setAudioLoading] = useState(false);

  const loadAudios = async () => {
    try {
      setRefreshing(true);
      const data = await apiRequest('/audio-list');
      setAudios(data);
    } catch (err) {
      setError(err.message || '音频加载失败');
    } finally {
      setRefreshing(false);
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
    loadAudios();
    loadMeetings();
  }, []);

  useEffect(() => {
    return () => {
      if (audioSrc) URL.revokeObjectURL(audioSrc);
    };
  }, [audioSrc]);

  const filteredAudios = useMemo(() => {
    const keyword = search.trim().toLowerCase();
    return audios.filter((audio) => !keyword || [audio.original_filename, audio.filename, audio.status, String(audio.meeting_id)].some((value) => (value || '').toLowerCase().includes(keyword)));
  }, [audios, search]);

  const pagedAudios = useMemo(() => filteredAudios.slice(page * rowsPerPage, page * rowsPerPage + rowsPerPage), [filteredAudios, page, rowsPerPage]);

  const handleUpload = async () => {
    if (!form.file || !form.meeting_id) {
      setError('请选择会议和音频文件');
      return;
    }
    try {
      setUploading(true);
      const body = new FormData();
      body.append('meeting_id', form.meeting_id);
      body.append('file', form.file);
      const token = localStorage.getItem('smartminute_token');
      const response = await fetch('http://localhost:8000/api/audio/upload', {
        method: 'POST',
        headers: token ? { Authorization: `Bearer ${token}` } : undefined,
        body,
      });
      if (!response.ok) {
        throw new Error(await response.text());
      }
      setUploadOpen(false);
      setForm({ meeting_id: '', file: null });
      await loadAudios();
    } catch (err) {
      setError(err.message || '上传失败');
    } finally {
      setUploading(false);
    }
  };

  const processAudio = async (audioId) => {
    try {
      setProcessingId(audioId);
      await apiRequest(`/audio/${audioId}/process`, { method: 'POST' });
      await loadAudios();
    } catch (err) {
      setError(err.message || '处理失败');
    } finally {
      setProcessingId(null);
    }
  };

  const openDetail = async (audio) => {
    try {
      setAudioLoading(true);
      const detail = await apiRequest(`/audio/${audio.id}`);
      const segments = await apiRequest(`/audio/${audio.id}/segments`).catch(() => []);
      const token = localStorage.getItem('smartminute_token');
      const response = await fetch(`http://localhost:8000/api/audio/${audio.id}/file`, {
        headers: token ? { Authorization: `Bearer ${token}` } : undefined,
      });
      if (!response.ok) {
        throw new Error(await response.text());
      }
      const blob = await response.blob();
      const blobUrl = URL.createObjectURL(blob);
      setSelectedAudio({ ...detail, segments });
      setAudioSrc((prev) => {
        if (prev) URL.revokeObjectURL(prev);
        return blobUrl;
      });
      setDetailOpen(true);
    } catch (err) {
      setError(err.message || '加载详情失败');
    } finally {
      setAudioLoading(false);
    }
  };

  return (
    <SectionShell
      title="音频转写"
      description="支持长音频上传、预处理和转写结果查看"
      actions={<Button variant="contained" startIcon={<CloudUpload />} onClick={() => setUploadOpen(true)}>上传音频</Button>}
    >
      <Stack direction={{ xs: 'column', md: 'row' }} spacing={2} sx={{ mb: 2 }}>
        <TextField
          value={search}
          onChange={(e) => { setSearch(e.target.value); setPage(0); }}
          placeholder="搜索文件名 / 状态 / 会议 ID"
          fullWidth
          InputProps={{ startAdornment: <InputAdornment position="start"><Search /></InputAdornment> }}
        />
        <Button variant="outlined" onClick={loadAudios} disabled={refreshing}>
          {refreshing ? '刷新中' : '刷新列表'}
        </Button>
      </Stack>

      {error && <Alert severity="error" sx={{ mb: 2 }}>{error}</Alert>}
      <Box sx={{ overflowX: 'auto' }}>
        <Table sx={{ minWidth: 1100 }}>
          <TableHead>
            <TableRow sx={{ '& th': { bgcolor: '#f8fafc' } }}>
              <TableCell>原始文件名</TableCell>
              <TableCell>会议</TableCell>
              <TableCell>大小</TableCell>
              <TableCell>状态</TableCell>
              <TableCell>转写结果</TableCell>
              <TableCell align="right">操作</TableCell>
            </TableRow>
          </TableHead>
          <TableBody>
            {pagedAudios.length === 0 ? (
              <TableRow><TableCell colSpan={6}><EmptyState title="暂无音频" description="先上传一段音频开始转写流程" /></TableCell></TableRow>
            ) : pagedAudios.map((audio) => (
              <TableRow key={audio.id} hover>
                <TableCell sx={{ fontWeight: 600 }}>{audio.original_filename}</TableCell>
                <TableCell>{audio.meeting_id}</TableCell>
                <TableCell>{(audio.file_size / 1024 / 1024).toFixed(2)} MB</TableCell>
                <TableCell><Chip size="small" label={audio.status} color={audio.status === 'transcribed' ? 'success' : 'default'} /></TableCell>
                <TableCell sx={{ maxWidth: 360 }}>
                  <Typography variant="body2" noWrap title={audio.transcript_text || ''} color="text.secondary">
                    {audio.transcript_text ? '已生成转写文本' : '暂无转写结果'}
                  </Typography>
                </TableCell>
                <TableCell align="right">
                  <Button size="small" sx={{ mr: 1 }} variant="text" startIcon={<Visibility />} onClick={() => openDetail(audio)}>
                    详情
                  </Button>
                  <Button size="small" variant="outlined" startIcon={<Science />} onClick={() => processAudio(audio.id)} disabled={processingId === audio.id}>
                    {processingId === audio.id ? '处理中' : '预处理+转写'}
                  </Button>
                </TableCell>
              </TableRow>
            ))}
          </TableBody>
        </Table>
      </Box>

      <TablePagination
        component="div"
        count={filteredAudios.length}
        page={page}
        onPageChange={(_, newPage) => setPage(newPage)}
        rowsPerPage={rowsPerPage}
        onRowsPerPageChange={(e) => { setRowsPerPage(parseInt(e.target.value, 10)); setPage(0); }}
        rowsPerPageOptions={[5, 10, 20]}
      />

      <Dialog open={uploadOpen} onClose={() => setUploadOpen(false)} fullWidth maxWidth="sm">
        <DialogTitle>上传音频</DialogTitle>
        <DialogContent>
          <Stack spacing={2} sx={{ mt: 1 }}>
            <TextField select label="会议" value={form.meeting_id} onChange={(e) => setForm({ ...form, meeting_id: e.target.value })} fullWidth>
              {meetings.map((meeting) => (
                <MenuItem key={meeting.id} value={meeting.id}>{meeting.title}</MenuItem>
              ))}
            </TextField>
            <Button variant="outlined" component="label">
              选择文件
              <input hidden type="file" accept="audio/*" onChange={(e) => setForm({ ...form, file: e.target.files?.[0] || null })} />
            </Button>
            {form.file && <Typography variant="body2" color="text.secondary">已选择：{form.file.name}</Typography>}
            {uploading && <LinearProgress />}
          </Stack>
        </DialogContent>
        <DialogActions>
          <Button onClick={() => setUploadOpen(false)}>取消</Button>
          <Button variant="contained" onClick={handleUpload} disabled={uploading}>上传</Button>
        </DialogActions>
      </Dialog>

      <AudioDetailDialog
        open={detailOpen}
        onClose={() => setDetailOpen(false)}
        audio={selectedAudio}
        audioSrc={audioSrc}
      />
      {audioLoading && <LinearProgress sx={{ mt: 1 }} />}
    </SectionShell>
  );
}
