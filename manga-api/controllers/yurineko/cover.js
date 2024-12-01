const { AsyncCatch } = require("../../helpers/utilities");
const { NotFound } = require("../../helpers/response");
const getCover = AsyncCatch(async (req, res, next) => {
  switch (req.params.place) {
    case "homepage":
      res.send(`/cover/homepage.jpeg`);
      break;
    case "mangainfo":
      res.send(`/cover/mangainfo.jpeg`);
      break;
    case "r18":
      res.send(`/cover/r18.jpeg`);
      break;
    default:
      throw new NotFound("Không tìm thấy cover!");
  }
});

module.exports = getCover;
