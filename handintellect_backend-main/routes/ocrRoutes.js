const express = require('express');
const router = express.Router();
const upload = require('../config/multer.js');
const {processImage} = require('../services/ocr.js');



router.post('/scan', upload.single('image'), async (req, res) => {
    try {

        //Not gonna let frontend reach this ever but still
        // In case I forget -
        if(!req.file){
            return res.status(400).json({error: "No image provided"});
        }


        //processing the image taken from the frontend
        //by sending it to processImage function
        const text = await processImage(req.file.buffer);
        res.json({text});


    } catch (error) {
        //print error
        console.error('OCR Error:', error);

        res.status(500).json({
            error: 'OCR processing failed',
            details: error.message
        });
    }
});



module.exports = router;