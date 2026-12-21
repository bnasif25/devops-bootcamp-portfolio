# GitLab webhook → Jenkins

The homelab setup polls git (`pollSCM('H/2 * * * *')`) because GitLab can't reach a local Jenkins.

With a Jenkins that GitLab can reach:

1. Jenkins: install the **GitLab** plugin; add the GitLab API token as a credential (kind: GitLab API token).
2. Multibranch pipeline → branch source: add the GitLab project + the credential.
3. Jenkins job: tick **Build when a change is pushed to GitLab** and copy the webhook URL shown.
4. GitLab project → Settings → Webhooks → add that URL, trigger: Push events → Save; use Test → Push events and check the response.

smaller option if not using the GitLab plugin: a Pipeline job with the **Build Authorization Token Root** plugin and a secret token, then the webhook URL has the token in the query string.
