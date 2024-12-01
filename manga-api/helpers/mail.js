const mailer = require("nodemailer");
const env = require("../configs/env");
const fs = require("fs");
const { resolve } = require("path");
const { InternalServerError } = require("./response");

/**
 *
 * @param {Object} options
 */
const mailTo = (options, next) => {
  try {
    const transporter = mailer.createTransport({
      host: process.env.MAILER_HOST,
      port: process.env.MAILER_PORT,
      secure: process.env.MAILER_SECURE === "1",
      auth: {
        user: process.env.MAILER_USER,
        pass: process.env.MAILER_PASS,
      },
    });

    let mailContent = fs.readFileSync(resolve("./views/email-template.html"));
    mailContent = mailContent.toString().replace("%title", options.title);
    mailContent = mailContent.toString().replace("%name", options.name);
    mailContent = mailContent.toString().replace("%content", options.content);
    mailContent = mailContent.toString().replace("%link", options.link);
    mailContent = mailContent.toString().replace("%button", options.button);

    transporter.sendMail(
      {
        from: {
          address: process.env.MAILER_FROM_ADDRESS,
          name: process.env.MAILER_FROM_NAME,
        },
        to: options.target,
        subject: options.subject,
        html: mailContent,
      },
      (err) => {
        console.error(err);
        next(new Error("Mail server error!"));
      },
    );
  } catch (error) {
    throw error;
  }
};

module.exports = mailTo;
