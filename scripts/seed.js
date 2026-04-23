const { sequelize } = require('../config/db');
const {
  Doctor,
  Patient,
  Appointment,
  Service,
  Facility,
  News,
  Contact,
} = require('../models');

const firstNames = [
  'Liam', 'Noah', 'Oliver', 'Elijah', 'James', 'William', 'Benjamin', 'Lucas', 'Henry', 'Alexander',
  'Olivia', 'Emma', 'Ava', 'Sophia', 'Isabella', 'Mia', 'Amelia', 'Harper', 'Evelyn', 'Abigail',
];

const lastNames = [
  'Smith', 'Johnson', 'Brown', 'Taylor', 'Anderson', 'Thomas', 'Jackson', 'White', 'Harris', 'Martin',
  'Thompson', 'Moore', 'Allen', 'Walker', 'Young', 'King', 'Wright', 'Scott', 'Green', 'Baker',
];

const specialtiesPool = [
  'Cardiology',
  'Neurology',
  'Orthopedics',
  'Pediatrics',
  'Dermatology',
  'Oncology',
  'ENT',
  'Gastroenterology',
  'Pulmonology',
  'Endocrinology',
  'Nephrology',
  'Psychiatry',
];

const serviceCatalog = [
  { name: 'Cardiology Consultation', category: 'Cardiology', price: 120, duration: 30 },
  { name: 'Neurology Evaluation', category: 'Neurology', price: 135, duration: 45 },
  { name: 'Orthopedic Assessment', category: 'Orthopedics', price: 110, duration: 30 },
  { name: 'Pediatric Wellness Visit', category: 'Pediatrics', price: 85, duration: 25 },
  { name: 'Dermatology Screening', category: 'Dermatology', price: 95, duration: 20 },
  { name: 'Oncology Follow-up', category: 'Oncology', price: 160, duration: 40 },
  { name: 'ENT Examination', category: 'ENT', price: 90, duration: 20 },
  { name: 'Gastro Consultation', category: 'Gastroenterology', price: 125, duration: 35 },
  { name: 'Pulmonary Function Test', category: 'Pulmonology', price: 140, duration: 30 },
  { name: 'Diabetes Management', category: 'Endocrinology', price: 115, duration: 30 },
  { name: 'Kidney Health Review', category: 'Nephrology', price: 130, duration: 35 },
  { name: 'Mental Health Counseling', category: 'Psychiatry', price: 100, duration: 45 },
  { name: 'General Health Checkup', category: 'General Medicine', price: 70, duration: 20 },
  { name: 'Preventive Vaccination', category: 'Preventive Care', price: 45, duration: 15 },
  { name: 'Maternity Consultation', category: 'Obstetrics', price: 110, duration: 30 },
  { name: 'Physiotherapy Session', category: 'Rehabilitation', price: 75, duration: 40 },
  { name: 'Emergency Triage', category: 'Emergency', price: 150, duration: 20 },
  { name: 'Eye Health Screening', category: 'Ophthalmology', price: 95, duration: 25 },
  { name: 'Dental Preventive Exam', category: 'Dental', price: 80, duration: 25 },
  { name: 'Nutrition Counseling', category: 'Diet and Wellness', price: 65, duration: 30 },
];

function pickName(index) {
  const first = firstNames[index % firstNames.length];
  const last = lastNames[(index * 3) % lastNames.length];
  return `${first} ${last}`;
}

function doctorRecord(index) {
  const specialty1 = specialtiesPool[index % specialtiesPool.length];
  const specialty2 = specialtiesPool[(index + 4) % specialtiesPool.length];
  return {
    name: `Dr. ${pickName(index)}`,
    specialties: [specialty1, specialty2],
    qualifications: `MBBS, MD (${specialty1})`,
    experience: `${5 + (index % 18)} years`,
    contactInformation: `doctor${index + 1}@carepointhospital.com`,
  };
}

function patientRecord(index) {
  const gender = index % 2 === 0 ? 'Male' : 'Female';
  return {
    name: pickName(index + 7),
    age: 18 + (index % 63),
    gender,
    contactInformation: `+1-555-02${String(index + 10).padStart(2, '0')}`,
    medicalHistory: `Routine checkups and prior ${index % 3 === 0 ? 'allergy management' : 'general consultations'}.`,
    insuranceDetails: `HealthPlan-${1000 + index}`,
  };
}

function facilityRecord(index) {
  const locations = [
    'Main Building - Floor 1',
    'Main Building - Floor 2',
    'North Wing',
    'South Wing',
    'Emergency Block',
    'Outpatient Complex',
  ];

  return {
    name: `Facility ${index + 1}`,
    description: `Facility ${index + 1} is equipped with modern infrastructure to support high-quality patient care and safety standards.`,
    location: locations[index % locations.length],
    capacity: 15 + (index % 10) * 5,
    available: index % 5 !== 0,
    imageUrl: `https://picsum.photos/seed/facility-${index + 1}/600/400`,
  };
}

function newsRecord(index) {
  const topics = [
    'Community Health Camp',
    'New Diagnostic Unit',
    'Advanced ICU Expansion',
    'Patient Safety Program',
    'Medical Research Collaboration',
  ];
  const topic = topics[index % topics.length];

  return {
    title: `${topic} Update ${index + 1}`,
    description: `CarePoint Hospital announces ${topic.toLowerCase()} with improved services, expanded specialist availability, and better access for patients and families.`,
    publicationDate: new Date(Date.now() - index * 24 * 60 * 60 * 1000),
    author: index % 2 === 0 ? 'Hospital Administration' : 'Clinical Communications Team',
    relatedImages: [
      `https://picsum.photos/seed/news-${index + 1}-a/900/500`,
      `https://picsum.photos/seed/news-${index + 1}-b/900/500`,
    ],
  };
}

function contactRecord(index) {
  return {
    name: pickName(index + 3),
    email: `visitor${index + 1}@example.com`,
    phoneNumber: `+1-555-77${String(index + 1).padStart(2, '0')}`,
    message: `Hello, I would like more information about service package #${index + 1} and appointment availability this week.`,
  };
}

function appointmentRecord(index, doctorIds, patientIds) {
  const statuses = ['pending', 'confirmed', 'canceled'];
  const base = new Date();
  const date = new Date(base.getTime() + (index - 10) * 24 * 60 * 60 * 1000 + (index % 8) * 60 * 60 * 1000);

  return {
    DoctorId: doctorIds[index % doctorIds.length],
    PatientId: patientIds[(index * 2) % patientIds.length],
    appointmentDateTime: date,
    status: statuses[index % statuses.length],
  };
}

async function seed() {
  try {
    await sequelize.authenticate();
    await sequelize.sync({ alter: true });

    await Appointment.destroy({ where: {} });
    await Contact.destroy({ where: {} });
    await News.destroy({ where: {} });
    await Facility.destroy({ where: {} });
    await Service.destroy({ where: {} });
    await Patient.destroy({ where: {} });
    await Doctor.destroy({ where: {} });

    const doctors = await Doctor.bulkCreate(Array.from({ length: 20 }, (_, i) => doctorRecord(i)), { returning: true });
    const patients = await Patient.bulkCreate(Array.from({ length: 20 }, (_, i) => patientRecord(i)), { returning: true });
    await Service.bulkCreate(serviceCatalog.map((service) => ({
      ...service,
      description: `${service.name} delivered by experienced specialists using evidence-based practices and patient-centered care.`,
    })));
    await Facility.bulkCreate(Array.from({ length: 20 }, (_, i) => facilityRecord(i)));
    await News.bulkCreate(Array.from({ length: 20 }, (_, i) => newsRecord(i)));
    await Contact.bulkCreate(Array.from({ length: 20 }, (_, i) => contactRecord(i)));

    const doctorIds = doctors.map((d) => d.id);
    const patientIds = patients.map((p) => p.id);
    await Appointment.bulkCreate(Array.from({ length: 24 }, (_, i) => appointmentRecord(i, doctorIds, patientIds)));

    const counts = await Promise.all([
      Doctor.count(),
      Patient.count(),
      Appointment.count(),
      Service.count(),
      Facility.count(),
      News.count(),
      Contact.count(),
    ]);

    console.log('Seed complete. Current counts:');
    console.log(`Doctors: ${counts[0]}`);
    console.log(`Patients: ${counts[1]}`);
    console.log(`Appointments: ${counts[2]}`);
    console.log(`Services: ${counts[3]}`);
    console.log(`Facilities: ${counts[4]}`);
    console.log(`News: ${counts[5]}`);
    console.log(`Contacts: ${counts[6]}`);

    await sequelize.close();
  } catch (error) {
    console.error('Seeding failed:', error);
    process.exitCode = 1;
  }
}

seed();
