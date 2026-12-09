const contentService = require('../services/contentService');
const { success, fail, error } = require('../utils/responseHelper');

async function getContents(req, res) {
  try {
    const contents = await contentService.getAllContents(req.query);
    success(res, 200, 'Contents retrieved successfully', contents);
  } catch (err) {
    console.error('getContents error:', err);
    error(res, 500, 'Internal server error');
  }
}

async function getContentById(req, res) {
  try {
    const content = await contentService.getContentById(req.params.id);
    if (!content) {
      return fail(res, 404, 'Content not found');
    }
    success(res, 200, 'Content retrieved successfully', content);
  } catch (err) {
    console.error('getContentById error:', err);
    error(res, 500, 'Internal server error');
  }
}

async function addContent(req, res) {
  try {
    const { title, type } = req.body;

    if (!title || !type) {
      return fail(res, 400, 'title and type are required');
    }

    const id = await contentService.createContent(req.body);
    success(res, 201, 'Content created', { id });
  } catch (err) {
    console.error('addContent error:', err);
    error(res, 500, 'Internal server error');
  }
}

async function updateContent(req, res) {
  try {
    const updated = await contentService.updateContent(req.params.id, req.body);

    if (updated === null) {
      return fail(res, 400, 'No valid fields to update');
    }
    if (!updated) {
      return fail(res, 404, 'Content not found');
    }

    success(res, 200, 'Content updated');
  } catch (err) {
    console.error('updateContent error:', err);
    error(res, 500, 'Internal server error');
  }
}

async function deleteContent(req, res) {
  try {
    const deleted = await contentService.deleteContent(req.params.id);

    if (!deleted) {
      return fail(res, 404, 'Content not found');
    }

    success(res, 200, 'Content deleted');
  } catch (err) {
    console.error('deleteContent error:', err);
    error(res, 500, 'Internal server error');
  }
}

module.exports = {
  getContents,
  getContentById,
  addContent,
  updateContent,
  deleteContent,
};
