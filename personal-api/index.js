const express = require('express');
const app = express();
const PORT = process.env.PORT || 3000;

// Middleware to parse JSON
app.use(express.json());

// Endpoint 1
app.get('/', (req, res) => {
  res.status(200).json({ 
    message: 'API is running' 
  });
});

// Endpoint 2
app.get('/health', (req, res) => {
  res.status(200).json({ 
    message: 'healthy' 
  });
});

// Endpoint 3 - Replace with YOUR details
app.get('/me', (req, res) => {
  res.status(200).json({
    name: 'Uchean Juliet',
    email: 'emmaculateiko22@gmail.com',
    github: 'https://github.com/JULIET-JULIET632'
  });
});

app.listen(PORT, '127.0.0.1', () => {
  console.log(`Server running on port ${PORT}`);
});
