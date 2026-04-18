USE smartminute;

INSERT INTO permissions (name, description) VALUES
('meeting:create', 'Create meetings'),
('meeting:update', 'Update meetings'),
('meeting:delete', 'Delete meetings'),
('task:manage', 'Manage tasks'),
('user:manage', 'Manage users')
ON DUPLICATE KEY UPDATE description = VALUES(description);

INSERT INTO roles (name, description) VALUES
('admin', 'Administrator'),
('manager', 'Manager'),
('member', 'Member'),
('viewer', 'Viewer')
ON DUPLICATE KEY UPDATE description = VALUES(description);

INSERT INTO users (username, full_name, email, hashed_password, is_active) VALUES
('admin', 'System Admin', 'admin@smartminute.local', '$pbkdf2-sha256$29000$kFKKUQqhlBICwJhzLgWgtA$DU3jIkxpfWpWVSpO.GyrEDStKPbLJAkG89IiXLKsNzs', TRUE)
ON DUPLICATE KEY UPDATE full_name = VALUES(full_name), email = VALUES(email), hashed_password = VALUES(hashed_password), is_active = VALUES(is_active);

INSERT INTO user_roles (user_id, role_id)
SELECT u.id, r.id
FROM users u
JOIN roles r ON u.username = 'admin' AND r.name = 'admin'
ON DUPLICATE KEY UPDATE user_id = user_id;

INSERT INTO role_permissions (role_id, permission_id)
SELECT r.id, p.id
FROM roles r
JOIN permissions p
WHERE r.name = 'admin'
ON DUPLICATE KEY UPDATE role_id = role_id;

INSERT INTO role_permissions (role_id, permission_id)
SELECT r.id, p.id
FROM roles r
JOIN permissions p
WHERE r.name = 'manager' AND p.name IN ('meeting:create', 'meeting:update', 'task:manage')
ON DUPLICATE KEY UPDATE role_id = role_id;

INSERT INTO role_permissions (role_id, permission_id)
SELECT r.id, p.id
FROM roles r
JOIN permissions p
WHERE r.name = 'member' AND p.name IN ('meeting:create', 'task:manage')
ON DUPLICATE KEY UPDATE role_id = role_id;

INSERT INTO role_permissions (role_id, permission_id)
SELECT r.id, p.id
FROM roles r
JOIN permissions p
WHERE r.name = 'viewer' AND p.name IN ('meeting:create')
ON DUPLICATE KEY UPDATE role_id = role_id;
