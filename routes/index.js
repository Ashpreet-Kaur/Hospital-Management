const express = require('express');
const router = express.Router();

// Index route - render home page
router.get('/', (req, res) => {
  res.render('index', { title: 'Welcome' });
});

// Export the router
module.exports = router;
