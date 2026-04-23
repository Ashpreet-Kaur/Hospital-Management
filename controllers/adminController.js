const { Doctor, Patient, Appointment, Service, Facility, News, Contact } = require('../models/index');

// ── Dashboard ──────────────────────────────────────────────────────────────
exports.getDashboard = async (req, res) => {
  try {
    const [doctors, patients, appointments, services, facilities, news, contacts] =
      await Promise.all([
        Doctor.count(),
        Patient.count(),
        Appointment.count(),
        Service.count(),
        Facility.count(),
        News.count(),
        Contact.count(),
      ]);

    const recentAppointments = await Appointment.findAll({
      include: [
        { model: Doctor,  as: 'doctor' },
        { model: Patient, as: 'patient' },
      ],
      order: [['appointmentDateTime', 'DESC']],
      limit: 5,
    });

    res.render('admin/dashboard', {
      title: 'Admin Dashboard',
      counts: { doctors, patients, appointments, services, facilities, news, contacts },
      recentAppointments,
    });
  } catch (err) {
    console.error(err);
    res.status(500).render('error', { message: 'An error occurred loading the dashboard.' });
  }
};

// ── Login page ─────────────────────────────────────────────────────────────
exports.getLoginPage = (req, res) => {
  if (req.session && req.session.isAdmin) return res.redirect('/admin');
  res.render('admin/login', { title: 'Admin Login', error: null });
};

// ── Doctors ────────────────────────────────────────────────────────────────
exports.getDoctors = async (req, res) => {
  try {
    const doctors = await Doctor.findAll();
    res.render('admin/doctors', { title: 'Manage Doctors', doctors });
  } catch (err) {
    console.error(err);
    res.status(500).render('error', { message: 'An error occurred.' });
  }
};

exports.deleteDoctor = async (req, res) => {
  try {
    await Doctor.destroy({ where: { id: req.params.id } });
    res.redirect('/admin/doctors');
  } catch (err) {
    console.error(err);
    res.status(500).render('error', { message: 'Failed to delete doctor.' });
  }
};

exports.getCreateDoctorForm = (req, res) => {
  res.render('admin/doctor-form', { title: 'Add Doctor', doctor: null, action: '/admin/doctors' });
};

exports.createDoctor = async (req, res) => {
  try {
    const { name, specialties, qualifications, experience, contactInformation } = req.body;
    const specialtiesArr = specialties ? specialties.split(',').map(s => s.trim()).filter(Boolean) : [];
    await Doctor.create({ name, specialties: specialtiesArr, qualifications, experience, contactInformation });
    res.redirect('/admin/doctors');
  } catch (err) {
    console.error(err);
    res.status(500).render('error', { message: 'Failed to create doctor.' });
  }
};

exports.getEditDoctorForm = async (req, res) => {
  try {
    const doctor = await Doctor.findByPk(req.params.id);
    if (!doctor) return res.status(404).render('error', { message: 'Doctor not found' });
    res.render('admin/doctor-form', { title: 'Edit Doctor', doctor, action: `/admin/doctors/${doctor.id}/edit` });
  } catch (err) {
    console.error(err);
    res.status(500).render('error', { message: 'An error occurred.' });
  }
};

exports.updateDoctor = async (req, res) => {
  try {
    const { name, specialties, qualifications, experience, contactInformation } = req.body;
    const specialtiesArr = specialties ? specialties.split(',').map(s => s.trim()).filter(Boolean) : [];
    await Doctor.update({ name, specialties: specialtiesArr, qualifications, experience, contactInformation }, { where: { id: req.params.id } });
    res.redirect('/admin/doctors');
  } catch (err) {
    console.error(err);
    res.status(500).render('error', { message: 'Failed to update doctor.' });
  }
};

// ── Patients ───────────────────────────────────────────────────────────────
exports.getPatients = async (req, res) => {
  try {
    const patients = await Patient.findAll();
    res.render('admin/patients', { title: 'Manage Patients', patients });
  } catch (err) {
    console.error(err);
    res.status(500).render('error', { message: 'An error occurred.' });
  }
};

exports.deletePatient = async (req, res) => {
  try {
    await Patient.destroy({ where: { id: req.params.id } });
    res.redirect('/admin/patients');
  } catch (err) {
    console.error(err);
    res.status(500).render('error', { message: 'Failed to delete patient.' });
  }
};

exports.getCreatePatientForm = (req, res) => {
  res.render('admin/patient-form', { title: 'Add Patient', patient: null, action: '/admin/patients' });
};

exports.createPatient = async (req, res) => {
  try {
    const { name, age, gender, contactInformation, medicalHistory, insuranceDetails } = req.body;
    await Patient.create({ name, age, gender, contactInformation, medicalHistory, insuranceDetails });
    res.redirect('/admin/patients');
  } catch (err) {
    console.error(err);
    res.status(500).render('error', { message: 'Failed to create patient.' });
  }
};

exports.getEditPatientForm = async (req, res) => {
  try {
    const patient = await Patient.findByPk(req.params.id);
    if (!patient) return res.status(404).render('error', { message: 'Patient not found' });
    res.render('admin/patient-form', { title: 'Edit Patient', patient, action: `/admin/patients/${patient.id}/edit` });
  } catch (err) {
    console.error(err);
    res.status(500).render('error', { message: 'An error occurred.' });
  }
};

exports.updatePatient = async (req, res) => {
  try {
    const { name, age, gender, contactInformation, medicalHistory, insuranceDetails } = req.body;
    await Patient.update({ name, age, gender, contactInformation, medicalHistory, insuranceDetails }, { where: { id: req.params.id } });
    res.redirect('/admin/patients');
  } catch (err) {
    console.error(err);
    res.status(500).render('error', { message: 'Failed to update patient.' });
  }
};

// ── Appointments ───────────────────────────────────────────────────────────
exports.getAppointments = async (req, res) => {
  try {
    const appointments = await Appointment.findAll({
      include: [
        { model: Doctor,  as: 'doctor' },
        { model: Patient, as: 'patient' },
      ],
      order: [['appointmentDateTime', 'DESC']],
    });
    res.render('admin/appointments', { title: 'Manage Appointments', appointments });
  } catch (err) {
    console.error(err);
    res.status(500).render('error', { message: 'An error occurred.' });
  }
};

exports.updateAppointmentStatus = async (req, res) => {
  try {
    await Appointment.update({ status: req.body.status }, { where: { id: req.params.id } });
    res.redirect('/admin/appointments');
  } catch (err) {
    console.error(err);
    res.status(500).render('error', { message: 'Failed to update appointment.' });
  }
};

exports.deleteAppointment = async (req, res) => {
  try {
    await Appointment.destroy({ where: { id: req.params.id } });
    res.redirect('/admin/appointments');
  } catch (err) {
    console.error(err);
    res.status(500).render('error', { message: 'Failed to delete appointment.' });
  }
};

// ── Services ───────────────────────────────────────────────────────────────
exports.getServices = async (req, res) => {
  try {
    const services = await Service.findAll();
    res.render('admin/services', { title: 'Manage Services', services });
  } catch (err) {
    console.error(err);
    res.status(500).render('error', { message: 'An error occurred.' });
  }
};

exports.deleteService = async (req, res) => {
  try {
    await Service.destroy({ where: { id: req.params.id } });
    res.redirect('/admin/services');
  } catch (err) {
    console.error(err);
    res.status(500).render('error', { message: 'Failed to delete service.' });
  }
};

exports.getCreateServiceForm = (req, res) => {
  res.render('admin/service-form', { title: 'Add Service', service: null, action: '/admin/services' });
};

exports.createService = async (req, res) => {
  try {
    const { name, description, category, price, duration } = req.body;
    await Service.create({ name, description, category, price, duration });
    res.redirect('/admin/services');
  } catch (err) {
    console.error(err);
    res.status(500).render('error', { message: 'Failed to create service.' });
  }
};

exports.getEditServiceForm = async (req, res) => {
  try {
    const service = await Service.findByPk(req.params.id);
    if (!service) return res.status(404).render('error', { message: 'Service not found' });
    res.render('admin/service-form', { title: 'Edit Service', service, action: `/admin/services/${service.id}/edit` });
  } catch (err) {
    console.error(err);
    res.status(500).render('error', { message: 'An error occurred.' });
  }
};

exports.updateService = async (req, res) => {
  try {
    const { name, description, category, price, duration } = req.body;
    await Service.update({ name, description, category, price, duration }, { where: { id: req.params.id } });
    res.redirect('/admin/services');
  } catch (err) {
    console.error(err);
    res.status(500).render('error', { message: 'Failed to update service.' });
  }
};

// ── Facilities ─────────────────────────────────────────────────────────────
exports.getFacilities = async (req, res) => {
  try {
    const facilities = await Facility.findAll();
    res.render('admin/facilities', { title: 'Manage Facilities', facilities });
  } catch (err) {
    console.error(err);
    res.status(500).render('error', { message: 'An error occurred.' });
  }
};

exports.deleteFacility = async (req, res) => {
  try {
    await Facility.destroy({ where: { id: req.params.id } });
    res.redirect('/admin/facilities');
  } catch (err) {
    console.error(err);
    res.status(500).render('error', { message: 'Failed to delete facility.' });
  }
};

exports.getCreateFacilityForm = (req, res) => {
  res.render('admin/facility-form', { title: 'Add Facility', facility: null, action: '/admin/facilities' });
};

exports.createFacility = async (req, res) => {
  try {
    const { name, description, location, capacity, available, imageUrl } = req.body;
    await Facility.create({ name, description, location, capacity, available: available === 'on', imageUrl });
    res.redirect('/admin/facilities');
  } catch (err) {
    console.error(err);
    res.status(500).render('error', { message: 'Failed to create facility.' });
  }
};

exports.getEditFacilityForm = async (req, res) => {
  try {
    const facility = await Facility.findByPk(req.params.id);
    if (!facility) return res.status(404).render('error', { message: 'Facility not found' });
    res.render('admin/facility-form', { title: 'Edit Facility', facility, action: `/admin/facilities/${facility.id}/edit` });
  } catch (err) {
    console.error(err);
    res.status(500).render('error', { message: 'An error occurred.' });
  }
};

exports.updateFacility = async (req, res) => {
  try {
    const { name, description, location, capacity, available, imageUrl } = req.body;
    await Facility.update({ name, description, location, capacity, available: available === 'on', imageUrl }, { where: { id: req.params.id } });
    res.redirect('/admin/facilities');
  } catch (err) {
    console.error(err);
    res.status(500).render('error', { message: 'Failed to update facility.' });
  }
};

// ── News ───────────────────────────────────────────────────────────────────
exports.getNews = async (req, res) => {
  try {
    const news = await News.findAll({ order: [['publicationDate', 'DESC']] });
    res.render('admin/news', { title: 'Manage News', news });
  } catch (err) {
    console.error(err);
    res.status(500).render('error', { message: 'An error occurred.' });
  }
};

exports.deleteNews = async (req, res) => {
  try {
    await News.destroy({ where: { id: req.params.id } });
    res.redirect('/admin/news');
  } catch (err) {
    console.error(err);
    res.status(500).render('error', { message: 'Failed to delete news article.' });
  }
};

exports.getCreateNewsForm = (req, res) => {
  res.render('admin/news-form', { title: 'Add News Article', article: null, action: '/admin/news' });
};

exports.createNews = async (req, res) => {
  try {
    const { title, description, publicationDate, author, relatedImages } = req.body;
    const images = relatedImages ? relatedImages.split(',').map(s => s.trim()).filter(Boolean) : [];
    await News.create({ title, description, publicationDate, author, relatedImages: images });
    res.redirect('/admin/news');
  } catch (err) {
    console.error(err);
    res.status(500).render('error', { message: 'Failed to create news article.' });
  }
};

exports.getEditNewsForm = async (req, res) => {
  try {
    const article = await News.findByPk(req.params.id);
    if (!article) return res.status(404).render('error', { message: 'News article not found' });
    res.render('admin/news-form', { title: 'Edit News Article', article, action: `/admin/news/${article.id}/edit` });
  } catch (err) {
    console.error(err);
    res.status(500).render('error', { message: 'An error occurred.' });
  }
};

exports.updateNews = async (req, res) => {
  try {
    const { title, description, publicationDate, author, relatedImages } = req.body;
    const images = relatedImages ? relatedImages.split(',').map(s => s.trim()).filter(Boolean) : [];
    await News.update({ title, description, publicationDate, author, relatedImages: images }, { where: { id: req.params.id } });
    res.redirect('/admin/news');
  } catch (err) {
    console.error(err);
    res.status(500).render('error', { message: 'Failed to update news article.' });
  }
};

// ── Contact Submissions ────────────────────────────────────────────────────
exports.getContacts = async (req, res) => {
  try {
    const contacts = await Contact.findAll({ order: [['createdAt', 'DESC']] });
    res.render('admin/contacts', { title: 'Contact Submissions', contacts });
  } catch (err) {
    console.error(err);
    res.status(500).render('error', { message: 'An error occurred.' });
  }
};

exports.deleteContact = async (req, res) => {
  try {
    await Contact.destroy({ where: { id: req.params.id } });
    res.redirect('/admin/contacts');
  } catch (err) {
    console.error(err);
    res.status(500).render('error', { message: 'Failed to delete contact.' });
  }
};

