const { AsyncCatch, uploadErrHandler } = require("../../helpers/utilities");
const { compress, purgeCloudFlare } = require("../../helpers/process");
const upload = require("../../helpers/upload");
const { STORAGE_DIR, STORAGE_URL } = require("../../configs/env");

const uploadControl = upload.fields([
  { name: "homepage", maxCount: 1 },
  { name: "r18", maxCount: 1 },
  { name: "manga", maxCount: 1 },
]);

const imageSetting = AsyncCatch(async (req, res, next) => {
  uploadControl(req, res, (err) => {
    uploadErrHandler(err)
      .then(async () => {
        let filePath;
        let urls = [];
        if (req.files.homepage && req.files.homepage[0]) {
          filePath = "cover/homepage.jpeg";
          urls.push(`${STORAGE_URL}/${filePath}`);
          compress(
            req.files.homepage[0].buffer,
            `${STORAGE_DIR}/${filePath}`,
          ).catch((err) => next(err));
        }

        if (req.files.r18 && req.files.r18[0]) {
          filePath = "cover/r18.jpeg";
          urls.push(`${STORAGE_URL}/${filePath}`);
          compress(req.files.r18[0].buffer, `${STORAGE_DIR}/${filePath}`).catch(
            (err) => next(err),
          );
        }

        if (req.files.manga && req.files.manga[0]) {
          filePath = "cover/mangainfo.jpeg";
          urls.push(`${STORAGE_URL}/${filePath}`);
          compress(
            req.files.manga[0].buffer,
            `${STORAGE_DIR}/${filePath}`,
          ).catch((err) => next(err));
        }

        await purgeCloudFlare(urls);

        res.send("Success!");
      })
      .catch((err) => next(err));
  });
});

module.exports = {
  setCover: imageSetting,
};
