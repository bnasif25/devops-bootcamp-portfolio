import requests

username = input("enter a gitlab username: ")

url = f"https://gitlab.com/api/v4/users/{username}/projects"
response = requests.get(url, params={"per_page": 100})

if response.status_code != 200:
    print(f"request failed: {response.status_code}")
    print(response.text[:200])
else:
    projects = response.json()
    print(f"\n{len(projects)} public projects for {username}:")
    for project in projects:
        print(f"- {project['name']}  ({project['http_url_to_repo']})")
