import { useEffect, useMemo, useRef, useState } from 'react';
import { Button, Chip, Dialog, DialogActions, DialogContent, DialogTitle, Paper, Stack, Typography } from '@mui/material';

export default function AudioDetailDialog({ open, onClose, audio, audioSrc }) {
  const audioRef = useRef(null);
  const [currentTime, setCurrentTime] = useState(0);
  const [activeSegmentId, setActiveSegmentId] = useState(null);

  const segments = audio?.segments || [];

  const currentSegment = useMemo(() => {
    return segments.find((segment) => currentTime >= segment.start_seconds && currentTime < segment.end_seconds) || null;
  }, [segments, currentTime]);

  useEffect(() => {
    setCurrentTime(0);
    setActiveSegmentId(null);
  }, [open, audio?.id]);

  useEffect(() => {
    if (currentSegment) {
      setActiveSegmentId(currentSegment.id);
    }
  }, [currentSegment]);

  const handleSegmentClick = (segment) => {
    if (audioRef.current) {
      audioRef.current.currentTime = segment.start_seconds;
      audioRef.current.play().catch(() => {});
      setCurrentTime(segment.start_seconds);
      setActiveSegmentId(segment.id);
    }
  };

  return (
    <Dialog open={open} onClose={onClose} fullWidth maxWidth="md">
      <DialogTitle>音频转写详情</DialogTitle>
      <DialogContent>
        <Stack spacing={2} sx={{ mt: 1 }}>
          <Paper variant="outlined" sx={{ p: 2 }}>
            <Typography variant="body2" color="text.secondary">原始文件名</Typography>
            <Typography fontWeight={700}>{audio?.original_filename || '-'}</Typography>
          </Paper>
          <Paper variant="outlined" sx={{ p: 2 }}>
            <Typography variant="body2" color="text.secondary">状态</Typography>
            <Typography fontWeight={700}>{audio?.status || '-'}</Typography>
          </Paper>
          {audioSrc && (
            <Paper variant="outlined" sx={{ p: 2 }}>
              <Typography variant="body2" color="text.secondary" sx={{ mb: 1 }}>音频播放</Typography>
              <audio
                ref={audioRef}
                controls
                src={audioSrc}
                style={{ width: '100%' }}
                onTimeUpdate={(e) => setCurrentTime(e.currentTarget.currentTime)}
                onLoadedMetadata={() => setCurrentTime(0)}
              />
              <Typography variant="caption" color="text.secondary" sx={{ display: 'block', mt: 1 }}>
                当前播放时间 {currentTime.toFixed(1)}s
                {currentSegment ? ` · 对应片段 ${currentSegment.start_seconds.toFixed(1)}s - ${currentSegment.end_seconds.toFixed(1)}s` : ''}
              </Typography>
            </Paper>
          )}
          <Paper variant="outlined" sx={{ p: 2 }}>
            <Typography variant="body2" color="text.secondary" sx={{ mb: 1 }}>完整转写文本</Typography>
            {segments.length ? (
              <Stack spacing={1.25}>
                {segments.map((segment) => {
                  const isActive = activeSegmentId === segment.id;
                  return (
                    <Paper
                      key={segment.id}
                      variant="outlined"
                      onClick={() => handleSegmentClick(segment)}
                      sx={{
                        p: 1.5,
                        cursor: 'pointer',
                        borderColor: isActive ? 'primary.main' : 'divider',
                        bgcolor: isActive ? 'rgba(37, 99, 235, 0.06)' : 'transparent',
                        '&:hover': { bgcolor: '#f8fafc' },
                      }}
                    >
                      <Stack direction="row" spacing={1} alignItems="center" sx={{ mb: 0.5 }}>
                        <Chip size="small" color={isActive ? 'primary' : 'default'} label={`${segment.start_seconds.toFixed(1)}s - ${segment.end_seconds.toFixed(1)}s`} />
                        <Typography variant="body2" color="text.secondary">点击可跳转播放</Typography>
                      </Stack>
                      <Typography sx={{ whiteSpace: 'pre-wrap', lineHeight: 1.8 }}>
                        {segment.text || '暂无文本'}
                      </Typography>
                    </Paper>
                  );
                })}
              </Stack>
            ) : (
              <Typography sx={{ whiteSpace: 'pre-wrap', lineHeight: 1.8 }}>
                {audio?.transcript_text || '暂无转写结果'}
              </Typography>
            )}
          </Paper>
        </Stack>
      </DialogContent>
      <DialogActions>
        <Button onClick={onClose}>关闭</Button>
      </DialogActions>
    </Dialog>
  );
}
