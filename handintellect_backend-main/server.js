const connectDB = require("./config/db");
const express = require('express');
const dotenv = require('dotenv');
const cors = require('cors');

//Load envs
dotenv.config();

//connectDB
connectDB();

const app = express();

//Middlewares
app.use(express.json());
app.use(cors());


app.get("/", (req, res) => {
  res.send("API is running...");
});


//Endpoints
app.use('/api/auth', require('./routes/authRoutes'));
app.use("/api/ocr", require("./routes/ocrRoutes"));
app.use("/api/validate", require("./routes/validationRoutes")); 
app.use("/api/analyze", require("./routes/moreAssistanceRoutes"));
app.use("/api/image-analysis", require("./routes/imageServiceRoutes"))

const PORT = process.env.PORT || 5000;

app.listen(PORT, () => {
  console.log(`Server is running on ${PORT}`);
});
