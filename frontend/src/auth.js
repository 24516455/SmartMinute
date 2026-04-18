import { apiRequest } from './api';

export function getToken() {
  return localStorage.getItem('smartminute_token');
}

export function setToken(token) {
  localStorage.setItem('smartminute_token', token);
}

export function clearToken() {
  localStorage.removeItem('smartminute_token');
}

export async function login(username, password) {
  const data = await apiRequest('/auth/login', {
    method: 'POST',
    body: JSON.stringify({ username, password }),
  });
  setToken(data.access_token);
  return data;
}

export async function register(payload) {
  const data = await apiRequest('/auth/register', {
    method: 'POST',
    body: JSON.stringify(payload),
  });
  setToken(data.access_token);
  return data;
}

export async function getCurrentUser() {
  return apiRequest('/users/me');
}
