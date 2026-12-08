require('dotenv').config();
const express = require('express');
const cors = require('cors');
const contentRoutes = require('./routes/contentRoutes');
const { testConnection } = require('./config/db');

const app = express();
const PORT = process.env.PORT || 5000;

app.use(cors());
app.use(express.json());
app.use(express.urlencoded({ extended: true }));

app.use('/api/contents', contentRoutes);

app.get('/', (req, res) => {
  res.json({ message: 'Chill Movie Backend API is running' });
});

app.listen(PORT, async () => {
  console.log(`Server running on port ${PORT}`);
  await testConnection();
});
