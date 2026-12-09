const express = require("express");
const router = express.Router();
const contentController = require("../controllers/contentController");
const { verifyToken } = require("../middlewares/authMiddleware");

router.get("/", contentController.getContents);
router.post("/", verifyToken, contentController.addContent);
router.get("/:id", contentController.getContentById);
router.patch("/:id", verifyToken, contentController.updateContent);
router.delete("/:id", verifyToken, contentController.deleteContent);

module.exports = router;
