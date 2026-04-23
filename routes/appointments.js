const express = require('express');
const router = express.Router();
const appointmentsController = require('../controllers/appointmentsController');
const patientAuth = require('../middleware/patientAuth');

// Route for the new appointment form
router.get('/new', patientAuth.requirePatientAuth, appointmentsController.getNewAppointmentForm);

// Route for fetching all appointments
router.get('/', appointmentsController.getAllAppointments);

// Route for fetching a single appointment by ID
router.get('/:id', appointmentsController.getAppointmentById);

// Route for creating a new appointment
router.post('/', patientAuth.requirePatientAuth, appointmentsController.createAppointment);

// Route for updating an appointment
router.put('/:id', appointmentsController.updateAppointment);

// Route for deleting an appointment
router.delete('/:id', appointmentsController.deleteAppointment);

module.exports = router;
