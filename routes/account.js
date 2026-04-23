const express = require('express');
const router = express.Router();

const patientAuthController = require('../controllers/patientAuthController');
const patientAuth = require('../middleware/patientAuth');

router.get('/register', patientAuth.requireGuest, patientAuthController.getRegisterPage);
router.post('/register', patientAuth.requireGuest, patientAuthController.register);

router.get('/login', patientAuth.requireGuest, patientAuthController.getLoginPage);
router.post('/login', patientAuth.requireGuest, patientAuthController.login);

router.get('/logout', patientAuth.requirePatientAuth, patientAuthController.logout);
router.get('/dashboard', patientAuth.requirePatientAuth, patientAuthController.getDashboard);

module.exports = router;
