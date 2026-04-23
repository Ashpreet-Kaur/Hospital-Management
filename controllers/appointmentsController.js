const { Appointment, Doctor, Patient } = require('../models/index');

// Fetch all appointments
exports.getAllAppointments = async (req, res) => {
  try {
    const appointments = await Appointment.findAll({
      include: [
        { model: Doctor,  as: 'doctor' },
        { model: Patient, as: 'patient' },
      ],
      order: [['appointmentDateTime', 'DESC']],
    });
    res.render('appointments/index', { title: 'Appointments', appointments });
  } catch (err) {
    console.error(err);
    res.status(500).render('error', { message: 'An error occurred' });
  }
};

// Render new appointment form
exports.getNewAppointmentForm = async (req, res) => {
  try {
    const doctors = await Doctor.findAll();
    res.render('appointments/new', {
      title: 'Book Appointment',
      doctors,
      success: req.query.success === '1',
      error: null,
      formData: {},
    });
  } catch (err) {
    console.error(err);
    res.status(500).render('error', { message: 'An error occurred' });
  }
};

// Fetch a single appointment by ID
exports.getAppointmentById = async (req, res) => {
  try {
    const appointment = await Appointment.findByPk(req.params.id, {
      include: [
        { model: Doctor,  as: 'doctor' },
        { model: Patient, as: 'patient' },
      ],
    });
    if (!appointment) return res.status(404).json({ message: 'Appointment not found' });
    res.json(appointment);
  } catch (err) {
    console.error(err);
    res.status(500).send('An error occurred');
  }
};

// Create a new appointment
exports.createAppointment = async (req, res) => {
  try {
    const { DoctorId, appointmentDateTime } = req.body;

    if (!DoctorId || !appointmentDateTime) {
      const doctors = await Doctor.findAll();
      return res.status(400).render('appointments/new', {
        title: 'Book Appointment',
        doctors,
        success: false,
        error: 'Please fill in Doctor and Date & Time.',
        formData: req.body,
      });
    }

    if (!req.session || !req.session.patientId) {
      return res.redirect('/account/login');
    }

    const patient = await Patient.findByPk(req.session.patientId);
    if (!patient) {
      if (req.session) {
        req.session.destroy(() => {});
      }
      return res.redirect('/account/login');
    }

    const doctor = await Doctor.findByPk(DoctorId);
    if (!doctor) {
      const doctors = await Doctor.findAll();
      return res.status(400).render('appointments/new', {
        title: 'Book Appointment',
        doctors,
        success: false,
        error: 'Selected doctor does not exist.',
        formData: req.body,
      });
    }

    // Public users cannot set status; every new booking starts as pending.
    await Appointment.create({
      DoctorId,
      PatientId: patient.id,
      appointmentDateTime,
      status: 'pending',
    });

    res.redirect('/appointments/new?success=1');
  } catch (err) {
    console.error(err);
    try {
      const doctors = await Doctor.findAll();
      res.status(500).render('appointments/new', {
        title: 'Book Appointment',
        doctors,
        success: false,
        error: 'Failed to submit appointment request. Please try again.',
        formData: req.body || {},
      });
    } catch (innerErr) {
      console.error(innerErr);
      res.status(500).render('error', { message: 'An error occurred' });
    }
  }
};

// Update an appointment
exports.updateAppointment = async (req, res) => {
  try {
    const { DoctorId, PatientId, appointmentDateTime, status } = req.body;
    const [updated] = await Appointment.update(
      { DoctorId, PatientId, appointmentDateTime, status },
      { where: { id: req.params.id } }
    );
    if (!updated) return res.status(404).json({ message: 'Appointment not found' });
    res.json({ message: 'Appointment updated' });
  } catch (err) {
    console.error(err);
    res.status(500).send('An error occurred');
  }
};

// Delete an appointment
exports.deleteAppointment = async (req, res) => {
  try {
    await Appointment.destroy({ where: { id: req.params.id } });
    res.redirect('/admin/appointments');
  } catch (err) {
    console.error(err);
    res.status(500).send('An error occurred');
  }
};
