// craco.config.js
module.exports = {
  devServer: {
    port: 3100,
  },
  style: {
    postcss: {
      plugins: [require("tailwindcss"), require("autoprefixer")],
    },
  },
};
