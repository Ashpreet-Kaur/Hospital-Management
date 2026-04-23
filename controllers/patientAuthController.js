const { Op } = require('sequelize');
const crypto = require('crypto');
const { Patient, Appointment, Doctor } = require('../models');

function hashPassword(password) {
  return crypto.createHash('sha256').update(String(password)).digest('hex');
}

exports.getRegisterPage = (req, res) => {
  res.render('account/register', {
    title: 'Create Account',
    error: null,
    formData: {},
  });
};

exports.register = async (req, res) => {
  try {
    const { name, email, password, contactInformation, age, gender } = req.body;

    if (!name || !email || !password || !contactInformation) {
      return res.status(400).render('account/register', {
        title: 'Create Account',
        error: 'Name, email, password, and contact number are required.',
        formData: req.body,
      });
    }

    const normalizedEmail = String(email).toLowerCase().trim();
    const existing = await Patient.findOne({ where: { email: normalizedEmail } });
    if (existing) {
      return res.status(400).render('account/register', {
        title: 'Create Account',
        error: 'This email is already registered. Please log in instead.',
        formData: req.body,
      });
    }

    const passwordHash = hashPassword(password);

    const patient = await Patient.create({
      name,
      email: normalizedEmail,
      passwordHash,
      contactInformation,
      age: age || null,
      gender: gender || null,
      medicalHistory: null,
      insuranceDetails: null,
    });

    req.session.patientId = patient.id;
    req.session.patientName = patient.name;

    res.redirect('/account/dashboard');
  } catch (error) {
    console.error(error);
    res.status(500).render('account/register', {
      title: 'Create Account',
      error: 'Failed to register. Please try again.',
      formData: req.body || {},
    });
  }
};

exports.getLoginPage = (req, res) => {
  res.render('account/login', {
    title: 'Patient Login',
    error: null,
    formData: {},
  });
};

exports.login = async (req, res) => {
  try {
    const { email, password } = req.body;

    if (!email || !password) {
      return res.status(400).render('account/login', {
        title: 'Patient Login',
        error: 'Email and password are required.',
        formData: req.body,
      });
    }

    const normalizedEmail = String(email).toLowerCase().trim();
    const patient = await Patient.findOne({ where: { email: normalizedEmail } });
    if (!patient || !patient.passwordHash) {
      return res.status(401).render('account/login', {
        title: 'Patient Login',
        error: 'Invalid email or password.',
        formData: req.body,
      });
    }

    const expectedHash = hashPassword(password);
    if (patient.passwordHash !== expectedHash) {
      return res.status(401).render('account/login', {
        title: 'Patient Login',
        error: 'Invalid email or password.',
        formData: req.body,
      });
    }

    req.session.patientId = patient.id;
    req.session.patientName = patient.name;

    res.redirect('/account/dashboard');
  } catch (error) {
    console.error(error);
    res.status(500).render('account/login', {
      title: 'Patient Login',
      error: 'Failed to log in. Please try again.',
      formData: req.body || {},
    });
  }
};

exports.logout = (req, res) => {
  req.session.destroy(() => {
    res.redirect('/account/login');
  });
};

exports.getDashboard = async (req, res) => {
  try {
    const patient = await Patient.findByPk(req.session.patientId);
    if (!patient) {
      req.session.destroy(() => {
        res.redirect('/account/login');
      });
      return;
    }

    const now = new Date();

    const [upcomingAppointments, previousAppointments] = await Promise.all([
      Appointment.findAll({
        where: {
          PatientId: patient.id,
          appointmentDateTime: { [Op.gte]: now },
        },
        include: [{ model: Doctor, as: 'doctor' }],
        order: [['appointmentDateTime', 'ASC']],
      }),
      Appointment.findAll({
        where: {
          PatientId: patient.id,
          appointmentDateTime: { [Op.lt]: now },
        },
        include: [{ model: Doctor, as: 'doctor' }],
        order: [['appointmentDateTime', 'DESC']],
      }),
    ]);

    res.render('account/dashboard', {
      title: 'My Dashboard',
      patient,
      upcomingAppointments,
      previousAppointments,
    });
  } catch (error) {
    console.error(error);
    res.status(500).render('error', { message: 'Failed to load dashboard.' });
  }
};
