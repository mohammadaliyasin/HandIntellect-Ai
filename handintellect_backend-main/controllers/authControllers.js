const User = require("../models/User");
const jwt = require("jsonwebtoken");
const bcrypt = require("bcryptjs");

// controllers/authController.js
const register = async (req, res) => {
  try {
    const { name, email, password } = req.body; // Destructure name
    
    const existingUser = await User.findOne({ email });
    if (existingUser) {
      return res.status(400).json({ message: 'User already exists' });
    }

    const user = new User({ name, email, password }); // Include name
    await user.save();

    const token = jwt.sign({ userId: user._id }, process.env.JWT_SECRET, {
      expiresIn: '1h'
    });

    res.status(201).json({ token, userId: user._id });
  } catch (error) {
    console.error(error); // Add error logging
    res.status(500).json({ message: 'Something went wrong' });
  }
};

const login = async (req, res) => {
  try {
    const { email, password } = req.body;
    console.log("[DEBUG] Login attempt for:", email);

    // 1. Find user
    const user = await User.findOne({ email }).select("+password");
    if (!user) {
      console.log("[DEBUG] User not found");
      return res.status(401).json({ message: "Invalid credentials" });
    }

    // 2. Verify password
    const isMatch = await bcrypt.compare(password, user.password);
    console.log("[DEBUG] Password match:", isMatch);
    if (!isMatch) {
      return res.status(401).json({ message: "Invalid credentials" });
    }

    // 3. Generate JWT
    const token = jwt.sign({ userId: user._id }, process.env.JWT_SECRET, {
      expiresIn: "1h",
    });

    // 4. Send response
    res.json({
      token,
      userId: user._id,
      name: user.name, // Include name if available
    });
  } catch (error) {
    console.error("[ERROR] Login failed:", error);
    res.status(500).json({
      message: "Authentication failed",
      error: error.message, // Send actual error to client (remove in production)
    });
  }
};

module.exports = { register, login };
