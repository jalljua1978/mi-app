// index.js
const http = require('http');
const PORT = process.env.PORT || 3000;

const server = http.createServer((req, res) => {
  res.end('Hola Victoria, ¡tu contenedor está funcionando!');
});

server.listen(PORT, () => {
  console.log(`Servidor corriendo en puerto ${PORT}`);
});