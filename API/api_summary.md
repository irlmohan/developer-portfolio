# API Interaction Summary

## 1. What is a REST API?

A REST API allows two applications to communicate with each other over the internet using HTTP methods. It allows users to request and exchange data in formats such as JSON.

## 2. HTTP Status Codes

- **200 OK:** The request was successful and the server returned the requested data.
- **404 Not Found:** The requested resource or URL could not be found on the server.

## 3. jq Filter Used

Command:

`cat API/github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'`

Explanation:

- `cat`: Reads the JSON file.
- `|`: Passes the output to the next command.
- `jq`: Processes and filters JSON data.
- `.name`: Extracts the GitHub profile name.
- `.public_repos`: Extracts the number of public repositories.
- `.followers`: Extracts the number of followers.
- `.created_at`: Extracts the account creation date.
- `{}`: Creates a formatted JSON object containing these fields.
