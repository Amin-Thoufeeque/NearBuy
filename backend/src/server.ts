

import dotenv from "dotenv";
import path from "path";

// 👇 FORCE dotenv to load backend/.env
dotenv.config({
  path: path.resolve(__dirname, "../.env"),
});
import app from "./app";
import connectDB from "./config/db";

connectDB();

const PORT = 5000;

app.listen(PORT, "0.0.0.0", () => {
  console.log(`Server running on port ${PORT}`);
});
