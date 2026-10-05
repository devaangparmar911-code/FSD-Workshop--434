const express = require('express');
const cors = require('cors');

const app = express();
const PORT = 3000;

app.use(cors());
app.use(express.json());

const users = [
  {
    id: '1',
    name: 'Devaang Parmar',
    email: 'devaang@example.com',
  },
];

app.get('/', (req, res) => {
  res.json({ message: 'Server is running' });
});

app.post('/create', (req, res) => {
  const { id, name, email } = req.body;

  if (!id || !name || !email) {
    return res.status(400).json({ message: 'All fields are required' });
  }

  users.push({ id, name, email });

  return res.status(201).json({
    message: 'User created successfully',
    user: { id, name, email },
  });
});

app.get('/users', (req, res) => {
  res.json(users);
});

app.listen(PORT, () => {
  console.log(`Backend running on http://localhost:${PORT}`);
});
