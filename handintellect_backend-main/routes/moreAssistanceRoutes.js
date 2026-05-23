const express = require("express");
const router = express.Router();
const { medicalAnalysis } = require("../services/moreAssistance");

router.post("/moreAssistance", async (req, res) => {
  try {
    const { medicine, condition, age, duration, gender, lastMeal } = req.body;

    if (!medicine || !condition || !age || !duration || !gender || !lastMeal) {
      return res.status(400).json({ error: "All fields are required" });
    }

    const analysis = await medicalAnalysis({
      medicine,
      condition,
      age: Number(age),
      duration: Number(duration),
      gender,
      lastMeal,
    });

    res.json(analysis);
  } catch (error) {
    console.error("Analysis Error:", error);
    res.status(500).json({
      error: "Medical analysis failed",
      details: error.message,
    });
  }
});

module.exports = router;
