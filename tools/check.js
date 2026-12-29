// Check module.prop values
const fs = require("fs");
const text = fs.readFileSync("module.prop", "utf8");
for (const line of text.split("\n")) {
  if (line.includes("=")) console.log(line.trim());
}
