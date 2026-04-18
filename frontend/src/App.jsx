import { useEffect, useState } from 'react';
import { Box } from '@mui/material';
import { clearToken, getCurrentUser } from './auth';
import AuthCard from './components/AuthCard';
import Dashboard from './components/Dashboard';
import Workspace from './components/Workspace';

export default function App() {
  const [user, setUser] = useState(null);
  const [ready, setReady] = useState(false);

  useEffect(() => {
    getCurrentUser()
      .then(setUser)
      .catch(() => setUser(null))
      .finally(() => setReady(true));
  }, []);

  const handleLogout = () => {
    clearToken();
    setUser(null);
  };

  if (!ready) return null;
  if (!user) {
    return (
      <Box sx={{ minHeight: '100vh', display: 'grid', placeItems: 'center', bgcolor: '#f8fafc', px: 2 }}>
        <AuthCard onSuccess={async () => setUser(await getCurrentUser())} />
      </Box>
    );
  }

  const isAdmin = (user.roles || []).includes('admin');
  return isAdmin ? <Dashboard user={user} onLogout={handleLogout} /> : <Workspace user={user} onLogout={handleLogout} />;
}
