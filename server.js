const http = require('http');
const fs = require('fs');
const path = require('path');

const PORT = 8084;
const PUBLIC_DIR = path.join(__dirname);

const mimeTypes = {
    '.html': 'text/html',
    '.css': 'text/css',
    '.js': 'text/javascript',
    '.mp4': 'video/mp4',
    '.mp3': 'audio/mpeg',
    '.png': 'image/png',
    '.jpg': 'image/jpeg',
    '.gif': 'image/gif'
};

const server = http.createServer((req, res) => {
    console.log(`Request: ${req.url}`);
    
    // 对URL进行解码，支持中文文件名
    // 去掉查询参数，只保留路径部分
    let cleanUrl = req.url.split('?')[0];
    let decodedUrl = decodeURIComponent(cleanUrl);
    let filePath = path.join(PUBLIC_DIR, decodedUrl === '/' ? 'index.html' : decodedUrl);
    const extname = path.extname(filePath);
    const contentType = mimeTypes[extname] || 'application/octet-stream';
    
    fs.readFile(filePath, (error, content) => {
        if (error) {
            if (error.code === 'ENOENT') {
                res.writeHead(404);
                res.end('File not found');
            } else {
                res.writeHead(500);
                res.end('Server Error');
            }
        } else {
            res.writeHead(200, { 'Content-Type': contentType });
            res.end(content, 'utf-8');
        }
    });
});

server.listen(PORT, '0.0.0.0', () => {
    console.log(`Server running at http://localhost:${PORT}/`);
    console.log('To access from another device on the same Wi-Fi:');
    console.log('1. Find your computer\'s LAN IP address using ipconfig (Windows) or ifconfig (Mac/Linux)');
    console.log('2. On your mobile device, open http://[your-ip-address]:${PORT}/');
    console.log('Example: http://192.168.1.5:${PORT}/');
});
