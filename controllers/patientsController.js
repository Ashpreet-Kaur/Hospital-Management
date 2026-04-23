const { Patient } = require('../models/index');

// Fetch all patients
exports.getAllPatients = async (req, res) => {
  try {
    const patients = await Patient.findAll();
    res.render('patients/index', { title: 'Patients', patients });
  } catch (err) {
    console.error(err);
    res.status(500).render('error', { message: 'An error occurred' });
  }
};

// Fetch a single patient by ID
exports.getPatientById = async (req, res) => {
  try {
    const patient = await Patient.findByPk(req.params.id);
    if (!patient) return res.status(404).render('error', { message: 'Patient not found' });
    res.render('patients/show', { title: patient.name, patient });
  } catch (err) {
    console.error(err);
    res.status(500).render('error', { message: 'An error occurred' });
  }
};

// Create a new patient
exports.createPatient = async (req, res) => {
  try {
    const { name, age, gender, contactInformation, medicalHistory, insuranceDetails } = req.body;
    await Patient.create({ name, age, gender, contactInformation, medicalHistory, insuranceDetails });
    res.redirect('/patients');
  } catch (err) {
    console.error(err);
    res.status(500).render('error', { message: 'An error occurred' });
  }
};

// Update a patient
exports.updatePatient = async (req, res) => {
  try {
    const { name, age, gender, contactInformation, medicalHistory, insuranceDetails } = req.body;
    const [updated] = await Patient.update(
      { name, age, gender, contactInformation, medicalHistory, insuranceDetails },
      { where: { id: req.params.id } }
    );
    if (!updated) return res.status(404).json({ message: 'Patient not found' });
    res.json({ message: 'Patient updated' });
  } catch (err) {
    console.error(err);
    res.status(500).send('An error occurred');
  }
};

// Delete a patient
exports.deletePatient = async (req, res) => {
  try {
    await Patient.destroy({ where: { id: req.params.id } });
    res.json({ message: 'Patient deleted successfully' });
  } catch (err) {
    console.error(err);
    res.status(500).send('An error occurred');
  }
};
