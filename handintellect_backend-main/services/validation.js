// services/validation.js
const { GoogleGenerativeAI } = require("@google/generative-ai");

const genAI = new GoogleGenerativeAI(process.env.GEMINI_API_KEY);

const analyzeMedication = async (medicine, condition) => {
  try {
    const model = genAI.getGenerativeModel({
      model: "models/gemini-2.0-flash",
    });

    const prompt = `Act as a medical expert. Analyze if ${medicine} is safe for a patient with ${condition}.
      Return JSON response with:
      - "verdict": 1 (safe), 0 (unsafe), or 0.5 (uncertain)
      - "explanation": brief reasoning (50-100 words)
      Format: { "verdict": number, "explanation": string }`;

    const result = await model.generateContent(prompt);
    const response = await result.response;

    return JSON.parse(
      response
        .text()
        .replace(/```json/g, "")
        .replace(/```/g, "")
        .trim()
    );
  } catch (error) {
    console.error("LLM Error:", error);
    return {
      verdict: 0.5,
      explanation: "Unable to verify due to technical error",
    };
  }
};

module.exports = { analyzeMedication };
