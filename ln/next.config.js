const withPWA = require('next-pwa')
const withCSS = require('@zeit/next-css')

// module.exports = withCSS({
//   webpack: function (config) {
//     config.module.rules.push({
//       test: /\.(png|jpe?g|gif|webp)$/i,
//       use: [
//         {
//           loader: 'file-loader',
//           options: {
//             publicPath: '/_next',
//             name: 'static/media/[name].[hash].[ext]',
//           },
//         },
//       ],
//     })
//   },
// })

module.exports = withPWA({
  pwa: {
    dest: 'public',
    // disable: false,
    register: true,
    importScripts: ['/worker.js'],
  },
})

module.exports = {
  env: {
    FB_APP: '621193061759525',
    CAPCHA_KEY: '6LfFsuYUAAAAAGjiFAV84epAZsCMQpIDptXygUNj',
  },
  eslint: {
    // Warning: This allows production builds to successfully complete even if
    // your project has ESLint errors.
    ignoreDuringBuilds: true,
  },
}
