// Simple session-based admin authentication middleware.
// In production, replace ADMIN_USER / ADMIN_PASS with environment variables
// and use a proper hashed password (e.g. bcrypt).

const ADMIN_USER = process.env.ADMIN_USER || 'admin';
const ADMIN_PASS = process.env.ADMIN_PASS || 'admin123';

// Protect every /admin route — redirect to login if not authenticated
exports.requireAdminAuth = (req, res, next) => {
  if (req.session && req.session.isAdmin) {
    return next();
  }
  res.redirect('/admin/login');
};

// Handle login form submission
exports.loginAdmin = (req, res) => {
  const { username, password } = req.body;
  if (username === ADMIN_USER && password === ADMIN_PASS) {
    req.session.isAdmin = true;
    return res.redirect('/admin');
  }
  res.render('admin/login', { title: 'Admin Login', error: 'Invalid username or password.' });
};

// Handle logout
exports.logoutAdmin = (req, res) => {
  req.session.destroy(() => {
    res.redirect('/admin/login');
  });
};
