import express from "express";
import os from "os";

const app = express();
const port = process.env.PORT || 3000;

// Middleware
app.use(express.json());

// Health check endpoint
app.get("/health", (req, res) => {
  res.status(200).json({
    status: "healthy",
    timestamp: new Date().toISOString(),
    version: process.env.APP_VERSION || "1.0.0",
  });
});

// Main endpoint
app.get("/", (req, res) => {
  res.json({
    message: "Hello from Kubernetes Tutorial App!",
    hostname: os.hostname(),
    version: process.env.APP_VERSION || "1.0.0",
    environment: process.env.NODE_ENV || "development",
  });
});

// API endpoint
app.get("/api/info", (req, res) => {
  res.json({
    app: "Simple Web App",
    version: process.env.APP_VERSION || "1.0.0",
    node_version: process.version,
    uptime: process.uptime(),
    memory_usage: process.memoryUsage(),
  });
});

app.listen(port, () => {
  console.log(`Server running on port ${port}`);
});
