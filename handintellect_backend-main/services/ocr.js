const { createWorker } = require("tesseract.js");
const sharp = require("sharp");

const processImage = async (imageBuffer) => {
  //recieves the image and turn it into grayscale of 2000px
  const processedImage = await sharp(imageBuffer)
    .grayscale()
    .resize(2000)
    .toBuffer();

  const worker = await createWorker("eng");

  try {
    // await worker.load();
    // await worker.loadLanguage("eng");
    // //REMEMBER DV
    // //changed from intialize to reinitialize probably it has been deprecated
    // await worker.reinitialize("eng");

    const {
      data: { text },
    } = await worker.recognize(processedImage);
    return text;
  } finally {
    await worker.terminate();
  }
};

module.exports = { processImage };
