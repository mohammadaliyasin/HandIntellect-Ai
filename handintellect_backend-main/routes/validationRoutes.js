// routes/validationRoutes.js
const express = require("express");
const router = express.Router(); // <-- Create Router instance
const { analyzeMedication } = require("../services/validation");

router.post("/validateResult", async (req, res) => {
  
  console.log("Recieved Body: ", req.body);
  try {
    const { medicine, condition } = req.body;

    if (!medicine || !condition) {
      return res.status(400).json({ error: "Missing required fields" });
    }

    const analysis = await analyzeMedication(medicine, condition);
    res.json(analysis);
  } catch (error) {
    console.error("Validation Error:", error);
    res.status(500).json({
      verdict: 0.5,
      explanation: "Validation service unavailable",
    });
  }
});

module.exports = router; 
