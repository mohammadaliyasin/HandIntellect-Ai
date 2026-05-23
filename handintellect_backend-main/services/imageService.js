// services/geminiService.js
const { GoogleGenerativeAI } = require("@google/generative-ai");

const genAI = new GoogleGenerativeAI(process.env.GEMINI_API_KEY);

const processImageWithPrompt = async (imageBuffer, mimeType, prompt) => {
  try {
    const model = genAI.getGenerativeModel({
      model: "models/gemini-2.0-flash",
    });

    // Convert image buffer to base64
    const base64Image = imageBuffer.toString("base64");

    const result = await model.generateContent([
      prompt,
      {
        inlineData: {
          data: base64Image,
          mimeType: mimeType,
        },
      },
    ]);

    return result.response.text();
  } catch (error) {
    console.error("Gemini Vision Error:", error);
    throw new Error("Failed to process image with Gemini");
  }
};

module.exports = { processImageWithPrompt };
