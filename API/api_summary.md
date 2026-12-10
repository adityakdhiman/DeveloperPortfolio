# API Interaction Summary

## 1. What is a REST API?
A REST API allows applications to communicate over HTTP.
It can send and receive data in formats such as JSON.

## 2. GitHub REST API
Endpoint:
https://api.github.com/users/adityakdhiman

This endpoint retrieves public GitHub profile information.

The response was saved in:
API/github_profile.json

## 3. JSONPlaceholder API
Endpoint:
https://jsonplaceholder.typicode.com/posts

This endpoint provides sample post data.

The response was saved in:
API/sample_posts.json

A total of 100 posts were retrieved.

## 4. HTTP Status Codes
- 200 OK: The request was successful.
- 404 Not Found: The requested resource could not be found.

## 5. Role of jq
jq is a command-line tool used to process JSON data.

Examples:
- jq 'length' API/sample_posts.json
- jq '.[0:5]' API/sample_posts.json

These commands count the posts and display the first five records.
