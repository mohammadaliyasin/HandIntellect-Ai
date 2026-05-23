// routes/imageAnalysisRoutes.js
const express = require("express");
const router = express.Router();
const upload = require("../config/multer");
const { processImageWithPrompt } = require("../services/imageService.js");

router.post("/analyze-image", upload.single("image"), async (req, res) => {
  try {
    const { prompt } = req.body;

    if (!req.file || !prompt) {
      return res.status(400).json({
        error: "Image and prompt are required",
      });
    }

    const result = await processImageWithPrompt(
      req.file.buffer,
      req.file.mimetype,
      prompt
    );

    res.json({ result });
  } catch (error) {
    console.error("Image Analysis Error:", error);
    res.status(500).json({
      error: "Image analysis failed",
      details: error.message,
    });
  }
});

module.exports = router;
