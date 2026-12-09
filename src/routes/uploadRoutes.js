const express = require('express');
const multer = require('multer');
const router = express.Router();
const { upload } = require('../middlewares/uploadMiddleware');
const uploadController = require('../controllers/uploadController');
const { fail } = require('../utils/responseHelper');

router.post('/', (req, res, next) => {
  upload.single('image')(req, res, (err) => {
    if (err instanceof multer.MulterError) {
      if (err.code === 'LIMIT_FILE_SIZE') {
        return fail(res, 400, 'File size exceeds the 5MB limit');
      }
      return fail(res, 400, err.message);
    }
    if (err) {
      return fail(res, 400, err.message);
    }
    next();
  });
}, uploadController.uploadImage);

module.exports = router;
