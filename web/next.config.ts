import type { NextConfig } from "next";

const nextConfig: NextConfig = {
  output: "standalone",
  // The site uses no next/image. Unoptimized keeps the sharp native binary (built for the
  // build machine, not linux-x64) out of the release artifact.
  images: { unoptimized: true },
};

export default nextConfig;
