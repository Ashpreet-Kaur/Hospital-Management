const Appointment = require('../models/appointment');
const Doctor = require('../models/doctor');

// Controller method for fetching all appointments
exports.getAllAppointments = (req, res) => {
  Appointment.find({})
    .populate('doctor')
    .populate('patient')
    .then(appointments => {
      res.render('appointments/index', { title: 'Appointments', appointments });
    })
    .catch(err => {
      console.error(err);
      res.status(500).render('error', { message: 'An error occurred' });
    });
};

// Controller method for rendering the new appointment form
exports.getNewAppointmentForm = (req, res) => {
  Doctor.find({})
    .then(doctors => {
      res.render('appointments/new', { title: 'Book Appointment', doctors, success: false, error: null });
    })
    .catch(err => {
      console.error(err);
      res.status(500).render('error', { message: 'An error occurred' });
    });
};

// Controller method for fetching a single appointment by ID
exports.getAppointmentById = (req, res) => {
  const { id } = req.params;

  Appointment.findById(id)
    .populate('doctor')
    .populate('patient')
    .then(appointment => {
      if (!appointment) {
        return res.status(404).json({ message: 'Appointment not found' });
      }
      res.json(appointment);
    })
    .catch(err => {
      console.error(err);
      res.status(500).send('An error occurred');
    });
};

// Controller method for creating a new appointment
exports.createAppointment = (req, res) => {
  const { doctor, patient, appointmentDateTime, status } = req.body;

  const newAppointment = new Appointment({
    doctor,
    patient,
    appointmentDateTime,
    status
  });

  newAppointment.save()
    .then(() => {
      res.redirect('/appointments');
    })
    .catch(err => {
      console.error(err);
      res.status(500).render('error', { message: 'An error occurred' });
    });
};

// Controller method for updating an appointment
exports.updateAppointment = (req, res) => {
  const { id } = req.params;
  const { doctor, patient, appointmentDateTime, status } = req.body;

  Appointment.findByIdAndUpdate(id, {
    doctor,
    patient,
    appointmentDateTime,
    status
  }, { new: true })
    .then(appointment => {
      if (!appointment) {
        return res.status(404).json({ message: 'Appointment not found' });
      }
      res.json(appointment);
    })
    .catch(err => {
      console.error(err);
      res.status(500).send('An error occurred');
    });
};

// Controller method for deleting an appointment
exports.deleteAppointment = (req, res) => {
  const { id } = req.params;

  Appointment.findByIdAndRemove(id)
    .then(appointment => {
      if (!appointment) {
        return res.status(404).json({ message: 'Appointment not found' });
      }
      res.json({ message: 'Appointment deleted successfully' });
    })
    .catch(err => {
      console.error(err);
      res.status(500).send('An error occurred');
    });
};
