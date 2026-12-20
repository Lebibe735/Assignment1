
# Database Secrets

This directory contains the script used to generate database passwords.

## Generate secrets

Run the following PowerShell command from the project root:

```powershell
.\secrets\generate-secrets.ps1
```

The script generates two independent cryptographically secure passwords:

- `links_db_password.txt`
- `analytics_db_password.txt`

The generated password files are local-only and must never be committed to Git or included in the submission.

Docker Compose mounts these files as secrets and applications read them through the corresponding `*_PASSWORD_FILE` environment variables.
