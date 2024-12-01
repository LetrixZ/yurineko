const sharp = require("sharp");
const { InternalServerError, BadRequest } = require("./response");
const {
  CLOUDFLARE_ZONE_ID,
  CLOUDFLARE_EMAIL,
  CLOUDFLARE_API_KEY,
} = require("../configs/env");
const { default: axios } = require("axios");
const { AsyncCatch } = require("./utilities");
const fs = require("fs-extra");

const imageConfig = {
  quality: 90,
  chromaSubsampling: "4:4:4",
  force: true,
};

/**
 * Compress and store image in Buffer to path given in params
 *
 * @param {Buffer} image Buffer of the input image
 * @param {String} path New path of the upload image
 */
const compress = (image, path, option = { width: 1200, height: null }) => {
  // Ensure that the filepath is exists (create a dummy file at the path)
  // Or the program will be crash unexpectedly!
  fs.ensureFileSync(path);

  return new Promise((resolve, reject) => {
    sharp(image)
      .jpeg(imageConfig)
      .resize(option.width, option.height, { withoutEnlargement: true })
      .toFile(path, (err, info) => {
        if (err) {
          console.log(err);
          reject(
            new InternalServerError(
              "Có lỗi xảy ra trong quá trình xử lý ảnh! Vui lòng thử lại hoặc liên hệ Admin để báo lỗi!",
            ),
          );
        }
        resolve();
      });
  });
};

const CF_API_PURGE = `https://api.cloudflare.com/client/v4/zones/${CLOUDFLARE_ZONE_ID}/purge_cache`;
const CF_MAX_AMOUNT_PER_REQ = 30;
const purgeCloudFlare = AsyncCatch(async (path = [], time = 0) => {
  try {
    const start =
      time * CF_MAX_AMOUNT_PER_REQ - 1 < 0
        ? 0
        : time * CF_MAX_AMOUNT_PER_REQ - 1;
    const end =
      path.length - start <= CF_MAX_AMOUNT_PER_REQ
        ? path.length - 1
        : start + CF_MAX_AMOUNT_PER_REQ - 1;
    console.log(path, start, end);

    const headers = {
      "X-Auth-Email": CLOUDFLARE_EMAIL,
      "X-Auth-Key": CLOUDFLARE_API_KEY,
      "Content-Type": "application/json",
    };

    const data = {
      files: path.slice(start, end),
    };

    await axios
      .post(CF_API_PURGE, data, {
        headers: headers,
      })
      .then((data) => {
        console.log("Purge cache CF success!");
      })
      .catch((error) => {
        console.error(error.response.data.errors);
        throw new BadRequest("Lỗi server ảnh!");
      });

    if (end < path.length - 1) await purgeCloudFlare(path, time + 1);
  } catch (error) {
    throw error;
  }
});

module.exports = {
  compress,
  purgeCloudFlare,
};
