const withPWA = require('next-pwa')
const withCSS = require('@zeit/next-css')

module.exports = withPWA({
  pwa: {
    dest: 'public',
    register: true,
    importScripts: ['/worker.js'],
  },
})

module.exports = {
  env: {
    FB_APP: '621193061759525',
    CAPCHA_KEY: '6Lc1eXUqAAAAAGPQ21JXRGBa37vjW-ZaWFdkAjYh',
  },
}
