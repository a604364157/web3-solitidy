// deploy.js
import { execSync } from "child_process";

const args = process.argv.slice(2);
if (args.length === 0) {
  console.error("❌ 请传入要执行的脚本路径，例如: pnpm run deploy ./ignition/modules/Counter.ts");
  process.exit(1);
}

const scriptPath = args[0];
const cmd = `pnpm hardhat ignition deploy ${scriptPath} --network localhost`;

console.log(`🚀 Running: ${cmd}`);
execSync(cmd, { stdio: "inherit" });
