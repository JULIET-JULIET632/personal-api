# Personal API

A minimal REST API built with Node.js and Express,
deployed on a VPS with Nginx as a reverse proxy.

## Tech Stack
- Node.js
- Express

## Run Locally

git clone https://github.com/JULIET-JULIET632/personal-api.git
cd personal-api
npm install
npm start

## Endpoints

| Endpoint | Method | Response |
|----------|--------|----------|
| / | GET | `{"message": "API is running"}` |
| /health | GET | `{"message": "healthy"}` |
| /me | GET | name, email, github |

## Live URL
http://54.173.177.121
