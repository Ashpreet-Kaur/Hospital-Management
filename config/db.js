const { Sequelize } = require('sequelize');

const sequelize = new Sequelize(
  process.env.DB_NAME || 'hospitalDb',
  process.env.DB_USER || 'root',
  process.env.DB_PASS || '1234',
  {
    host: process.env.DB_HOST || 'localhost',
    port: process.env.DB_PORT || 3306,
    dialect: 'mysql',
    logging: false,
  }
);

const connectDB = async () => {
  try {
    await sequelize.authenticate();
    console.log('Connected to MySQL');
    // Auto-create / update tables to match models
    await sequelize.sync({ alter: true });
    console.log('Database synced');
  } catch (error) {
    console.error('Failed to connect to MySQL:', error);
  }
};

module.exports = { sequelize, connectDB };
