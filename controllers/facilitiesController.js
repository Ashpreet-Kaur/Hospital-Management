const { Facility } = require('../models/index');

// Fetch all facilities
exports.getAllFacilities = async (req, res) => {
  try {
    const facilities = await Facility.findAll();
    res.render('facilities/index', { title: 'Facilities', facilities });
  } catch (err) {
    console.error(err);
    res.status(500).render('error', { message: 'An error occurred' });
  }
};

// Fetch a single facility by ID
exports.getFacilityById = async (req, res) => {
  try {
    const facility = await Facility.findByPk(req.params.id);
    if (!facility) return res.status(404).render('error', { message: 'Facility not found' });
    res.render('facilities/show', { title: facility.name, facility });
  } catch (err) {
    console.error(err);
    res.status(500).render('error', { message: 'An error occurred' });
  }
};

// Create a new facility
exports.createFacility = async (req, res) => {
  try {
    const { name, description, location, capacity, available, imageUrl } = req.body;
    await Facility.create({ name, description, location, capacity, available, imageUrl });
    res.redirect('/facilities');
  } catch (err) {
    console.error(err);
    res.status(500).render('error', { message: 'An error occurred' });
  }
};

// Update a facility
exports.updateFacility = async (req, res) => {
  try {
    const { name, description, location, capacity, available, imageUrl } = req.body;
    const [updated] = await Facility.update(
      { name, description, location, capacity, available, imageUrl },
      { where: { id: req.params.id } }
    );
    if (!updated) return res.status(404).json({ message: 'Facility not found' });
    res.json({ message: 'Facility updated' });
  } catch (err) {
    console.error(err);
    res.status(500).send('An error occurred');
  }
};

// Delete a facility
exports.deleteFacility = async (req, res) => {
  try {
    await Facility.destroy({ where: { id: req.params.id } });
    res.json({ message: 'Facility deleted successfully' });
  } catch (err) {
    console.error(err);
    res.status(500).send('An error occurred');
  }
};
