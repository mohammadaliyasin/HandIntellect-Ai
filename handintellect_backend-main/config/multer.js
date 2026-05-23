// const multer = require('multer');

// const upload = multer({
//     storage: multer.memoryStorage(),
//     limits: {fileSize: 5 * 1024 * 1024} //5 MB is the storage Limit
// });


// module.exports = upload;



// config/multer.js
const multer = require('multer');

const upload = multer({
  storage: multer.memoryStorage(),
  limits: {
    fileSize: 5 * 1024 * 1024, // 5MB
    files: 1
  },
  fileFilter: (req, file, cb) => {
    if (file.mimetype.startsWith('image/')) {
      cb(null, true);
    } else {
      cb(new Error('Only image files are allowed!'), false);
    }
  }
});

module.exports = upload;