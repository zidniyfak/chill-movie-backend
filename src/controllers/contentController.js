const contentService = require('../services/contentService');

async function getContents(req, res) {
  try {
    const { type } = req.query;
    const contents = await contentService.getAllContents(type);
    res.status(200).json({ success: true, data: contents });
  } catch (error) {
    console.error('getContents error:', error);
    res.status(500).json({ success: false, message: 'Internal server error' });
  }
}

async function getContentById(req, res) {
  try {
    const { id } = req.params;
    const content = await contentService.getContentById(id);

    if (!content) {
      return res.status(404).json({ success: false, message: 'Content not found' });
    }

    res.status(200).json({ success: true, data: content });
  } catch (error) {
    console.error('getContentById error:', error);
    res.status(500).json({ success: false, message: 'Internal server error' });
  }
}

async function addContent(req, res) {
  try {
    const { title, type } = req.body;

    if (!title || !type) {
      return res.status(400).json({
        success: false,
        message: 'title and type are required',
      });
    }

    const id = await contentService.createContent(req.body);
    res.status(201).json({ success: true, message: 'Content created', data: { id } });
  } catch (error) {
    console.error('addContent error:', error);
    res.status(500).json({ success: false, message: 'Internal server error' });
  }
}

async function updateContent(req, res) {
  try {
    const { id } = req.params;
    const updated = await contentService.updateContent(id, req.body);

    if (updated === null) {
      return res.status(400).json({
        success: false,
        message: 'No valid fields to update',
      });
    }

    if (!updated) {
      return res.status(404).json({ success: false, message: 'Content not found' });
    }

    res.status(200).json({ success: true, message: 'Content updated' });
  } catch (error) {
    console.error('updateContent error:', error);
    res.status(500).json({ success: false, message: 'Internal server error' });
  }
}

async function deleteContent(req, res) {
  try {
    const { id } = req.params;
    const deleted = await contentService.deleteContent(id);

    if (!deleted) {
      return res.status(404).json({ success: false, message: 'Content not found' });
    }

    res.status(200).json({ success: true, message: 'Content deleted' });
  } catch (error) {
    console.error('deleteContent error:', error);
    res.status(500).json({ success: false, message: 'Internal server error' });
  }
}

module.exports = {
  getContents,
  getContentById,
  addContent,
  updateContent,
  deleteContent,
};
