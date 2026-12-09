const jwt = require('jsonwebtoken');
const { fail } = require('../utils/responseHelper');

function verifyToken(req, res, next) {
  const authHeader = req.headers.authorization;

  if (!authHeader || !authHeader.startsWith('Bearer ')) {
    return fail(res, 401, 'Access Token Required');
  }

  const token = authHeader.split(' ')[1];

  try {
    req.user = jwt.verify(token, process.env.JWT_SECRET);
    next();
  } catch (err) {
    if (err.name === 'TokenExpiredError') {
      return fail(res, 401, 'Token Expired');
    }
    return fail(res, 403, 'Invalid or Expired Token');
  }
}

module.exports = { verifyToken };
