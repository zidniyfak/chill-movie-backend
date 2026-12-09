function success(res, statusCode, message, data) {
  const body = { status: 'success', message };
  if (data !== undefined) body.data = data;
  return res.status(statusCode).json(body);
}

function fail(res, statusCode, message) {
  return res.status(statusCode).json({ status: 'fail', message });
}

function error(res, statusCode, message) {
  return res.status(statusCode).json({ status: 'error', message });
}

module.exports = { success, fail, error };
