const { Doctor } = require('../models/index');

// Fetch all doctors
exports.getAllDoctors = async (req, res) => {
  try {
    const doctors = await Doctor.findAll();
    res.render('doctors/index', { title: 'Our Doctors', doctors });
  } catch (err) {
    console.error(err);
    res.status(500).render('error', { message: 'An error occurred' });
  }
};

// Fetch a single doctor by ID
exports.getDoctorById = async (req, res) => {
  try {
    const doctor = await Doctor.findByPk(req.params.id);
    if (!doctor) return res.status(404).render('error', { message: 'Doctor not found' });
    res.render('doctors/show', { title: doctor.name, doctor });
  } catch (err) {
    console.error(err);
    res.status(500).render('error', { message: 'An error occurred' });
  }
};

// Create a new doctor
exports.createDoctor = async (req, res) => {
  try {
    const { name, specialties, qualifications, experience, contactInformation } = req.body;
    const specialtiesArray = Array.isArray(specialties)
      ? specialties
      : specialties ? specialties.split(',').map(s => s.trim()) : [];
    await Doctor.create({ name, specialties: specialtiesArray, qualifications, experience, contactInformation });
    res.redirect('/doctors');
  } catch (err) {
    console.error(err);
    res.status(500).render('error', { message: 'An error occurred' });
  }
};

// Update a doctor
exports.updateDoctor = async (req, res) => {
  try {
    const { name, specialties, qualifications, experience, contactInformation } = req.body;
    const specialtiesArray = Array.isArray(specialties)
      ? specialties
      : specialties ? specialties.split(',').map(s => s.trim()) : [];
    const [updated] = await Doctor.update(
      { name, specialties: specialtiesArray, qualifications, experience, contactInformation },
      { where: { id: req.params.id } }
    );
    if (!updated) return res.status(404).json({ message: 'Doctor not found' });
    res.json({ message: 'Doctor updated' });
  } catch (err) {
    console.error(err);
    res.status(500).send('An error occurred');
  }
};

// Delete a doctor
exports.deleteDoctor = async (req, res) => {
  try {
    await Doctor.destroy({ where: { id: req.params.id } });
    res.json({ message: 'Doctor deleted successfully' });
  } catch (err) {
    console.error(err);
    res.status(500).send('An error occurred');
  }
};
