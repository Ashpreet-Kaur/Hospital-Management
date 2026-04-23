const { DataTypes } = require('sequelize');
const { sequelize } = require('../config/db');

const Doctor = sequelize.define('Doctor', {
  name: {
    type: DataTypes.STRING,
    allowNull: false,
  },
  specialties: {
    type: DataTypes.JSON,
    allowNull: true,
    defaultValue: [],
  },
  qualifications: {
    type: DataTypes.STRING,
    allowNull: false,
  },
  experience: {
    type: DataTypes.STRING,
    allowNull: false,
  },
  contactInformation: {
    type: DataTypes.STRING,
    allowNull: false,
  },
});

module.exports = Doctor;
