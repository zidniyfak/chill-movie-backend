const { pool } = require('../config/db');

async function findUserByEmail(email) {
  const [rows] = await pool.query('SELECT * FROM users WHERE email = ?', [email]);
  return rows[0] || null;
}

async function findUserByUsername(username) {
  const [rows] = await pool.query('SELECT * FROM users WHERE username = ?', [username]);
  return rows[0] || null;
}

async function findUserByVerificationToken(token) {
  const [rows] = await pool.query(
    'SELECT * FROM users WHERE verification_token = ?',
    [token]
  );
  return rows[0] || null;
}

async function createUser({ fullname, username, email, password, verification_token }) {
  const [result] = await pool.query(
    `INSERT INTO users (fullname, username, email, password, verification_token, is_verified)
     VALUES (?, ?, ?, ?, ?, FALSE)`,
    [fullname, username, email, password, verification_token]
  );
  return result.insertId;
}

async function verifyUserByToken(token) {
  const [result] = await pool.query(
    'UPDATE users SET is_verified = TRUE, verification_token = NULL WHERE verification_token = ?',
    [token]
  );
  return result.affectedRows > 0;
}

module.exports = {
  findUserByEmail,
  findUserByUsername,
  findUserByVerificationToken,
  createUser,
  verifyUserByToken,
};
