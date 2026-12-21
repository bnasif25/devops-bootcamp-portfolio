# GitLab API request

Asks for a GitLab username and lists that user's public projects using the GitLab API.

```bash
pip install requests
python list_projects.py
# enter a gitlab username: techworld-with-nana
# 12 public projects for techworld-with-nana:
# - project-name  (https://gitlab.com/...)
```

Endpoint: `GET https://gitlab.com/api/v4/users/<username>/projects`
