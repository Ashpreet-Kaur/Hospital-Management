const Doctor      = require('./doctor');
const Patient     = require('./patient');
const Appointment = require('./appointment');
const Service     = require('./service');
const Facility    = require('./facility');
const News        = require('./news');
const Contact     = require('./contact');

// Appointment belongs to Doctor and Patient (foreign keys: DoctorId, PatientId)
Appointment.belongsTo(Doctor,  { foreignKey: 'DoctorId',  as: 'doctor' });
Appointment.belongsTo(Patient, { foreignKey: 'PatientId', as: 'patient' });

module.exports = { Doctor, Patient, Appointment, Service, Facility, News, Contact };
