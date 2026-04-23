const { News } = require('../models/index');

// Fetch all news articles
exports.getAllNews = async (req, res) => {
  try {
    const news = await News.findAll({ order: [['publicationDate', 'DESC']] });
    res.render('news/index', { title: 'News & Updates', news });
  } catch (err) {
    console.error(err);
    res.status(500).render('error', { message: 'An error occurred' });
  }
};

// Fetch a single news article by ID
exports.getNewsById = async (req, res) => {
  try {
    const article = await News.findByPk(req.params.id);
    if (!article) return res.status(404).render('error', { message: 'News article not found' });
    res.render('news/show', { title: article.title, article });
  } catch (err) {
    console.error(err);
    res.status(500).render('error', { message: 'An error occurred' });
  }
};

// Create a new news article
exports.createNews = async (req, res) => {
  try {
    const { title, description, publicationDate, author, relatedImages } = req.body;
    const images = Array.isArray(relatedImages)
      ? relatedImages
      : relatedImages ? relatedImages.split(',').map(s => s.trim()) : [];
    await News.create({ title, description, publicationDate, author, relatedImages: images });
    res.redirect('/news');
  } catch (err) {
    console.error(err);
    res.status(500).render('error', { message: 'An error occurred' });
  }
};

// Update a news article
exports.updateNews = async (req, res) => {
  try {
    const { title, description, publicationDate, author, relatedImages } = req.body;
    const [updated] = await News.update(
      { title, description, publicationDate, author, relatedImages },
      { where: { id: req.params.id } }
    );
    if (!updated) return res.status(404).json({ message: 'News article not found' });
    res.json({ message: 'News article updated' });
  } catch (err) {
    console.error(err);
    res.status(500).send('An error occurred');
  }
};

// Delete a news article
exports.deleteNews = async (req, res) => {
  try {
    await News.destroy({ where: { id: req.params.id } });
    res.json({ message: 'News article deleted successfully' });
  } catch (err) {
    console.error(err);
    res.status(500).send('An error occurred');
  }
};
