const bcrypt = require('bcrypt');
const jwt = require('jsonwebtoken');
const { v4: uuidv4 } = require('uuid');
const userService = require('../services/userService');
const { sendVerificationEmail } = require('../services/mailService');
const { success, fail, error } = require('../utils/responseHelper');

async function register(req, res) {
  try {
    const { fullname, username, email, password } = req.body;

    if (!fullname || !username || !email || !password) {
      return fail(res, 400, 'Semua field (fullname, username, email, password) wajib diisi');
    }

    if (await userService.findUserByEmail(email)) {
      return fail(res, 409, 'Email sudah terdaftar');
    }

    if (await userService.findUserByUsername(username)) {
      return fail(res, 409, 'Username sudah digunakan');
    }

    const hashedPassword = await bcrypt.hash(password, 10);
    const verificationToken = uuidv4();

    await userService.createUser({
      fullname,
      username,
      email,
      password: hashedPassword,
      verification_token: verificationToken,
    });

    try {
      await sendVerificationEmail(email, verificationToken);
      return success(res, 201, 'Registrasi berhasil, silakan cek email Anda untuk verifikasi');
    } catch (mailError) {
      console.error('=== MAIL SERVICE ERROR ===', mailError);
      return success(res, 201, 'Registrasi berhasil (email gagal terkirim)', {
        token: verificationToken,
      });
    }
  } catch (err) {
    console.error('=== REGISTER ERROR DETAIL ===', err);
    error(res, 500, 'Internal server error');
  }
}

async function verifyEmail(req, res) {
  try {
    const { token } = req.query;

    if (!token) {
      return fail(res, 400, 'Invalid Verification Token');
    }

    const user = await userService.findUserByVerificationToken(token);
    if (!user) {
      return fail(res, 400, 'Invalid Verification Token');
    }

    await userService.verifyUserByToken(token);

    success(res, 200, 'Email Verified Successfully');
  } catch (err) {
    console.error('verifyEmail error:', err);
    error(res, 500, 'Internal server error');
  }
}

async function login(req, res) {
  try {
    const { email, password } = req.body;

    if (!email || !password) {
      return fail(res, 400, 'Email dan password wajib diisi');
    }

    const user = await userService.findUserByEmail(email);
    const INVALID_CREDENTIALS = 'Email atau password yang dimasukkan salah';

    if (!user) {
      return fail(res, 401, INVALID_CREDENTIALS);
    }

    const isPasswordValid = await bcrypt.compare(password, user.password);
    if (!isPasswordValid) {
      return fail(res, 401, INVALID_CREDENTIALS);
    }

    if (!user.is_verified) {
      return fail(res, 403, 'Silakan verifikasi email Anda terlebih dahulu');
    }

    const token = jwt.sign(
      { id: user.id, email: user.email, username: user.username },
      process.env.JWT_SECRET,
      { expiresIn: '1d' }
    );

    success(res, 200, 'Login berhasil', { token });
  } catch (err) {
    console.error('login error:', err);
    error(res, 500, 'Internal server error');
  }
}

module.exports = { register, verifyEmail, login };
