const { GoogleGenerativeAI } = require("@google/generative-ai");

const genAI = new GoogleGenerativeAI(process.env.GEMINI_API_KEY);

const medicalAnalysis = async (data) => {
  try {
    const model = genAI.getGenerativeModel({
      model: "models/gemini-2.0-flash",
    });

    const prompt = `Act as a medical expert. Analyze this case:
    Medicine: ${data.medicine}
    Condition: ${data.condition}
    Age: ${data.age}
    Duration: ${data.duration} hours
    Gender: ${data.gender}
    Last Meal: ${data.lastMeal}

    Return JSON response with:
    - "analysis": brief condition analysis
    - "precautions": array of 3-5 precautions based on condtion
    Format: { 
      analysis: string,
      precautions: string[]
    }`;

    const result = await model.generateContent(prompt);
    const response = result.response;

    return JSON.parse(
      response
        .text()
        .replace(/```json/g, "")
        .replace(/```/g, "")
        .trim()
    );
  } catch (error) {
    console.error("Analysis Error:", error);
    return {
      analysis: "Could not complete analysis",
      precautions: ["Seek professional medical advice"],
    };
  }
};

module.exports = { medicalAnalysis };
