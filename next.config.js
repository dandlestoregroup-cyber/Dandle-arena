module.exports = {
  images: {
    domains: ["supabase.co", "cdn.shopify.com", "images.unsplash.com"],
  },
  i18n: {
    locales: ["en", "ar"],
    defaultLocale: "en",
    localeDetection: false
  },
  experimental: {
    serverActions: true
  },
  env: {
    NEXT_PUBLIC_APP_VERSION: "1.0.0",
    NEXT_PUBLIC_APP_NAME: "DANDLE ARENA"
  }
}
