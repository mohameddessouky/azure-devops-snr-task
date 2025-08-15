const express = require('express');
const app = express();
const port = process.env.PORT || 8080;

app.get('/', (req, res) => {
  const secret = process.env.APP_SECRET || 'not-set';
  res.send(`Hello World from Container Apps! Secret=${secret}`);
});

app.listen(port, () => console.log(`Node app listening on port ${port}`));