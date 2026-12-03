# API Interaction Summary

## REST API
A REST API allows applications to communicate
with each other using HTTP requests.
It provides data in formats such as JSON.

## HTTP Status Codes
- 200 OK: The request was successful.
- 404 Not Found: The requested resource was not found.

## jq Filter
{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}

- name: Extracts the GitHub profile name.
- repos: Extracts the number of public repositories.
- followers: Extracts the number of followers.
- joined: Extracts the account creation date.

## Results
- Public repositories: 9
- Followers: 1
- JSONPlaceholder posts: 100
