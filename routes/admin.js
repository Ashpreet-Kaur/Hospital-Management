const express = require('express');
const router = express.Router();
const adminController = require('../controllers/adminController');
const adminAuth = require('../middleware/adminAuth');

// ── Auth routes (no protection) ────────────────────────────────────────────
router.get('/login', adminController.getLoginPage);
router.post('/login', adminAuth.loginAdmin);
router.get('/logout', adminAuth.logoutAdmin);

// ── All routes below require admin login ───────────────────────────────────
router.use(adminAuth.requireAdminAuth);

router.get('/', adminController.getDashboard);

// Doctors
router.get('/doctors',          adminController.getDoctors);
router.get('/doctors/new',      adminController.getCreateDoctorForm);
router.post('/doctors',         adminController.createDoctor);
router.get('/doctors/:id/edit', adminController.getEditDoctorForm);
router.post('/doctors/:id/edit', adminController.updateDoctor);
router.post('/doctors/:id/delete', adminController.deleteDoctor);

// Patients
router.get('/patients',          adminController.getPatients);
router.get('/patients/new',      adminController.getCreatePatientForm);
router.post('/patients',         adminController.createPatient);
router.get('/patients/:id/edit', adminController.getEditPatientForm);
router.post('/patients/:id/edit', adminController.updatePatient);
router.post('/patients/:id/delete', adminController.deletePatient);

// Appointments
router.get('/appointments', adminController.getAppointments);
router.post('/appointments/:id/status', adminController.updateAppointmentStatus);
router.post('/appointments/:id/delete', adminController.deleteAppointment);

// Services
router.get('/services',          adminController.getServices);
router.get('/services/new',      adminController.getCreateServiceForm);
router.post('/services',         adminController.createService);
router.get('/services/:id/edit', adminController.getEditServiceForm);
router.post('/services/:id/edit', adminController.updateService);
router.post('/services/:id/delete', adminController.deleteService);

// Facilities
router.get('/facilities',          adminController.getFacilities);
router.get('/facilities/new',      adminController.getCreateFacilityForm);
router.post('/facilities',         adminController.createFacility);
router.get('/facilities/:id/edit', adminController.getEditFacilityForm);
router.post('/facilities/:id/edit', adminController.updateFacility);
router.post('/facilities/:id/delete', adminController.deleteFacility);

// News
router.get('/news',          adminController.getNews);
router.get('/news/new',      adminController.getCreateNewsForm);
router.post('/news',         adminController.createNews);
router.get('/news/:id/edit', adminController.getEditNewsForm);
router.post('/news/:id/edit', adminController.updateNews);
router.post('/news/:id/delete', adminController.deleteNews);

// Contact submissions
router.get('/contacts', adminController.getContacts);
router.post('/contacts/:id/delete', adminController.deleteContact);

module.exports = router;
