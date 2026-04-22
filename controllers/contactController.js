const Contact = require('../models/contact');

// Controller method for rendering the contact page
exports.getContactPage = (req, res) => {
  res.render('contact/index', { title: 'Contact Us', success: false, error: null });
};

// Controller method for handling contact form submissions
exports.submitContactForm = (req, res) => {
  const { name, email, phoneNumber, message } = req.body;

  const newContact = new Contact({
    name,
    email,
    phoneNumber,
    message
  });

  newContact.save()
    .then(() => {
      res.render('contact/index', { title: 'Contact Us', success: true, error: null });
    })
    .catch(err => {
      console.error(err);
      res.render('contact/index', { title: 'Contact Us', success: false, error: 'Failed to send your message. Please try again.' });
    });
};
