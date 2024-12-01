const { AsyncCatch } = require("../../helpers/utilities");
const db = require("../../db");

module.exports = AsyncCatch(async (req, res, next) => {
  const result = await db.queryPlaceholdersAsync("SELECT * FROM premium_price");

  res.send({
    banner: `/images/premium/banner.jpeg`,
    result,
  });
});
