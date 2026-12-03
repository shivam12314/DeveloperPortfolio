
# API Integration Summary

## 1. What is a REST API?

A REST API (Representational State Transfer API) allows two applications to communicate over HTTP. It uses methods such as GET, POST, PUT and DELETE to exchange data.

## 2. HTTP Status Codes

- **200 OK:** The request was successful.
- **404 Not Found:** The requested resource could not be found.

## 3. What is jq?

jq is a command-line tool used to process and extract information from JSON data.

Example:

```bash
jq '{name, public_repos, followers, created_at}' github_profile.json
```

This command extracts selected fields from the GitHub profile JSON file.

## 4. API Results

- GitHub API: Retrieved my GitHub profile information.
- JSONPlaceholder API: Retrieved 100 sample posts.
- Tool used: curl and jq.
