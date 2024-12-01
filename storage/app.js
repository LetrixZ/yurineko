var createError = require("http-errors");
var express = require("express");
var path = require("path");
var cookieParser = require("cookie-parser");
const helmet = require("helmet");
const axios = require("axios");
const { mkdir, writeFile } = require("fs/promises");

var indexRouter = require("./routes/index");

var app = express();

// view engine setup
app.set("views", path.join(__dirname, "views"));
app.set("view engine", "pug");

app.use(helmet());
app.use(express.json());
app.use(express.urlencoded({ extended: false }));
app.use(cookieParser());
app.use(express.static(path.join(__dirname, "public")));

app.use("/", indexRouter);

// catch 404 and forward to error handler
app.use(function (req, res, next) {
  next(createError(404));
});

const proxyProd =
  process.env.PROXY_PRODUCTION === "1" ||
  process.env.PROXY_PRODUCTION === "true";

// error handler
app.use(async function (err, req, res, next) {
  if (proxyProd && err.status === 404) {
    // TODO: Remove
    console.log("Downloading image", req.url);
    try {
      const prod = await axios.get(`https://storage.yurineko.moe${req.url}`, {
        responseType: "arraybuffer",
        headers: {
          Referer: "https://yurineko.moe/",
        },
      });
      const data = prod.data;
      await mkdir(`public` + path.dirname(req.url), { recursive: true });
      await writeFile(`public${req.url}`, data);

      return res.send(data);
    } catch (error) {
      console.error("Failed to download image", error);
    }
  }

  // set locals, only providing error in development
  res.locals.message = err.message;
  res.locals.error = req.app.get("env") === "development" ? err : {};

  // render the error page
  res.status(err.status || 500);
  res.render("error");
});

module.exports = app;
