// Print module version
const fs = require("fs");
const m = fs.readFileSync("module.prop", "utf8").match(/^version=(.+)$/m);
console.log(m ? m[1] : "unknown");
