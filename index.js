const express = require("express");
const app = express();
const port = 3000;

// A basic route so the browser has something to load
app.get("/", (req, res) => {
	res.send("Operation Sentinel API is running!");
});

app.listen(port, () => {
	// This satisfies the hackathon requirement for printing the URL
	console.log(`Server running at http://localhost:${port}`);
});
