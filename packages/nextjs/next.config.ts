/** @type {import('next').NextConfig} */
const nextConfig = {
  output: "export", // Dodaj tę linię jeśli chcesz static export
  trailingSlash: true,
  images: {
    unoptimized: true,
  },
};

export default nextConfig;
