# API Summary

## What is a REST API?

A REST API lets one program ask another program for data over the internet using normal web requests. The client sends a request to a URL (for example GET /users/Shreyansh-Bisht18) and the server replies with data, usually in JSON format. Each URL stands for a resource, and the HTTP method (GET, POST, etc.) says what to do with it.

## HTTP status codes observed

| Code | Meaning | Where I saw it |
|------|---------|----------------|
| 200 | OK: the request worked and data was returned | https://api.github.com/users/Shreyansh-Bisht18 |
| 404 | Not Found: the requested resource does not exist | https://api.github.com/users/this-user-does-not-exist-xyz-12345 |

## jq filter used

Command:

    cat API/github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'

What each part does:

- cat API/github_profile.json: prints the saved JSON response.
- | (pipe): sends that output into jq as its input.
- jq: a command-line tool that reads and filters JSON.
- { ... }: builds a new, smaller JSON object with only the fields I want.
- name:.name: takes the name field and keeps the key name.
- repos:.public_repos: takes public_repos and renames it repos.
- followers:.followers: takes the followers field.
- joined:.created_at: takes created_at and renames it joined.

Result:

    {
      "name": "Shreyansh Bisht",
      "repos": 10,
      "followers": 0,
      "joined": "2026-09-09T04:48:13Z"
    }

## JSONPlaceholder

Command: cat API/sample_posts.json | jq length

Result: 100 (the posts endpoint returned a list of 100 posts).
