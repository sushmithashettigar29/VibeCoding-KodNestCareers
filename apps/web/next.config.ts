import type { NextConfig } from "next";

const nextConfig: NextConfig = {
  reactStrictMode: true,
  transpilePackages: ["@kodnest/db", "@kodnest/shared", "@kodnest/config", "@kodnest/modules-auth-profile", "@kodnest/modules-job-tracker", "@kodnest/modules-readiness", "@kodnest/modules-resume", "@kodnest/modules-notifications", "@kodnest/modules-analytics"],
};

export default nextConfig;
