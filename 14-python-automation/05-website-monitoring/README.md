# Website monitoring and recovery

`monitor-website.py` checks a URL every minute:

- validates the HTTP response
- sends an email over SMTP when the site is down
- ssh's into the server and restarts the docker container
- if the app still doesn't answer, reboots the Linode instance

env vars: `EMAIL_ADDRESS`, `EMAIL_PASSWORD`, `LINODE_TOKEN`

```bash
export EMAIL_ADDRESS=... EMAIL_PASSWORD=... LINODE_TOKEN=...
python monitor-website.py
```
