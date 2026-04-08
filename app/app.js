const express = require("express");
const app = express();

const PORT = 3000;

app.get("/", (req, res) => {
  res.send(`
    <h1>Change Tracking Demo</h1>
    <p>This app is used to show Git workflow, pull requests, and release tracking.</p>
    <p>Version: 1.0.0</p>
  `);
});

app.listen(PORT, () => {
  console.log(`App running on port ${PORT}`);
});
