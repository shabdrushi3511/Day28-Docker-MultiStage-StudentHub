const fs = require("fs");
const path = require("path");

const source = path.join(__dirname, "src", "index.html");
const outputDir = path.join(__dirname, "dist");
const destination = path.join(outputDir, "index.html");

if (!fs.existsSync(outputDir)) {
    fs.mkdirSync(outputDir);
}

fs.copyFileSync(source, destination);

console.log("StudentHub build completed successfully!");
console.log("Website files are ready in the dist folder.");