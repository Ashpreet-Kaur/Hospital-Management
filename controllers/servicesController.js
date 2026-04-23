const { Service } = require('../models/index');

// Fetch all services
exports.getAllServices = async (req, res) => {
  try {
    const services = await Service.findAll();
    res.render('services/index', { title: 'Our Services', services });
  } catch (err) {
    console.error(err);
    res.status(500).render('error', { message: 'An error occurred' });
  }
};

// Fetch a single service by ID
exports.getServiceById = async (req, res) => {
  try {
    const service = await Service.findByPk(req.params.id);
    if (!service) return res.status(404).render('error', { message: 'Service not found' });
    res.render('services/show', { title: service.name, service });
  } catch (err) {
    console.error(err);
    res.status(500).render('error', { message: 'An error occurred' });
  }
};

// Create a new service
exports.createService = async (req, res) => {
  try {
    const { name, description, category, price, duration } = req.body;
    await Service.create({ name, description, category, price, duration });
    res.redirect('/services');
  } catch (err) {
    console.error(err);
    res.status(500).render('error', { message: 'An error occurred' });
  }
};

// Update a service
exports.updateService = async (req, res) => {
  try {
    const { name, description, category, price, duration } = req.body;
    const [updated] = await Service.update(
      { name, description, category, price, duration },
      { where: { id: req.params.id } }
    );
    if (!updated) return res.status(404).json({ message: 'Service not found' });
    res.json({ message: 'Service updated' });
  } catch (err) {
    console.error(err);
    res.status(500).send('An error occurred');
  }
};

// Delete a service
exports.deleteService = async (req, res) => {
  try {
    await Service.destroy({ where: { id: req.params.id } });
    res.json({ message: 'Service deleted successfully' });
  } catch (err) {
    console.error(err);
    res.status(500).send('An error occurred');
  }
};
