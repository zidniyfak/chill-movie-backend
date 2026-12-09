const { success, fail, error } = require('../utils/responseHelper');

async function uploadImage(req, res) {
  try {
    if (!req.file) {
      return fail(res, 400, 'No image file provided');
    }

    const filePath = `/uploads/${req.file.filename}`;
    const fileUrl = `${process.env.BASE_URL}${filePath}`;

    success(res, 201, 'Image uploaded successfully', {
      file_url: fileUrl,
      file_path: filePath,
    });
  } catch (err) {
    console.error('uploadImage error:', err);
    error(res, 500, 'Internal server error');
  }
}

module.exports = { uploadImage };
