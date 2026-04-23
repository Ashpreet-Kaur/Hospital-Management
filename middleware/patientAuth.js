exports.requirePatientAuth = (req, res, next) => {
  if (req.session && req.session.patientId) {
    return next();
  }

  res.redirect('/account/login');
};

exports.requireGuest = (req, res, next) => {
  if (req.session && req.session.patientId) {
    return res.redirect('/account/dashboard');
  }

  next();
};
