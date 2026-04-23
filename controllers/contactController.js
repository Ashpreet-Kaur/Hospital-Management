const { Contact } = require('../models/index');

// Render the contact page
exports.getContactPage = (req, res) => {
  res.render('contact/index', { title: 'Contact Us', success: false, error: null });
};

// Handle contact form submissions
exports.submitContactForm = async (req, res) => {
  try {
    const { name, email, phoneNumber, message } = req.body;
    await Contact.create({ name, email, phoneNumber, message });
    res.render('contact/index', { title: 'Contact Us', success: true, error: null });
  } catch (err) {
    console.error(err);
    res.render('contact/index', { title: 'Contact Us', success: false, error: 'Failed to send your message. Please try again.' });
  }
};
