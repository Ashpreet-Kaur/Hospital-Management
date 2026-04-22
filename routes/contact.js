const express = require('express');
const router = express.Router();
const contactController = require('../controllers/contactController');

// Route for rendering the contact page
router.get('/', contactController.getContactPage);

// Route for submitting a contact form
router.post('/', contactController.submitContactForm);

module.exports = router;
