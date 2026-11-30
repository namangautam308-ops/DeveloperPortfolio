# API Summary

## What is a REST API?
A REST API lets one program talk to another over the internet using normal web URLs. The client sends a request (such as GET) to a URL, and the server replies with data, usually in JSON format. Each URL stands for a resource, like a user or a list of posts.

## HTTP status codes observed
- **200 OK**: the request worked and the server returned the data. I saw this when fetching my GitHub profile.
- **404 Not Found**: the resource does not exist. I saw this when requesting a GitHub username that does not exist.

## jq filter used
`jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'`

- `{ ... }` builds a new JSON object containing only the fields I choose.
- `name:.name` creates a key `name` using the value of `.name` from the input.
- `repos:.public_repos` takes `public_repos` and renames it to `repos`.
- `followers:.followers` keeps the follower count under the same name.
- `joined:.created_at` takes `created_at` (account creation date) and renames it to `joined`.
