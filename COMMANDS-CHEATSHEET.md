# Commands cheat sheet

Replace anything in `<angle-brackets>`, brackets included.

## Generate a password (base64)

```bash
openssl rand -base64 24 | tr -d '\n'
```

**Creates:** 24 random bytes (192 bits) as 32 characters: letters, digits, `+` and `/`. `tr -d '\n'` removes the trailing newline, so it isn't pasted along with the password.

**Common uses:** database passwords, admin and service account passwords, app secrets in `.env` files, Wi-Fi passwords.

Avoid it inside URLs (such as `postgres://<user>:<password>@<host>`), where `+` and `/` can break things. Use hex there.

## Generate a hex key

```bash
openssl rand -hex 32
```

**Creates:** 32 random bytes (256 bits) as 64 characters, only `0-9` and `a-f`. Safe in URLs, config files and shell commands. Add `| tr -d '\n'` to drop the trailing newline.

**Common uses:** AES-256 encryption keys, JWT (HS256) signing secrets, session and cookie secrets, webhook secrets, API tokens for your own services.

## Generate an SSH key

**Creates:** a key pair in two files: the private key, which stays on your Mac (never share it), and the `.pub` public key, which you upload to the other side.

**Common uses:** GitHub / GitLab (clone and push), logging in to servers and cloud VMs, `scp` / `rsync` / SFTP file transfers, deploy keys for CI, signing git commits.

```bash
ssh-keygen -t ed25519 -a 100 -C "<comment>" -f ~/.ssh/id_ed25519_<key-name>
```

| Flag | What |
|---|---|
| `-t ed25519` | Key type: modern, short and secure |
| `-a 100` | More rounds of passphrase hashing (default 16), so a stolen key file is harder to crack. Only matters if you set a passphrase |
| `-C "<comment>"` | Comment at the end of the public key, to recognize it later, such as `you@mac` |
| `-f ~/.ssh/id_ed25519_<key-name>` | Output file. Use one name per service or machine, such as `id_ed25519_github` |

## Save a secret in the Keychain

```bash
security add-generic-password -U -a "<account-name>" -s "<service-name>" -w
```

**Creates:** a password item in your login Keychain, stored encrypted. It asks you to type or paste the secret, so the secret doesn't end up in your shell history.

**Common uses:** API tokens and keys for scripts, database passwords, anything you'd otherwise keep in plain text in `.zshrc` or `.env`.

| Flag | What |
|---|---|
| `-U` | Update the item if it already exists, instead of failing |
| `-a "<account-name>"` | Account name, such as your username |
| `-s "<service-name>"` | Service name: what the secret is for. Used to find it later |
| `-w` | The secret. Keep it last with no value, to be asked for it |

Read it back:

```bash
security find-generic-password -a "<account-name>" -s "<service-name>" -w
```

Use it in a script or `.zshrc`:

```bash
export <VARIABLE_NAME>="$(security find-generic-password -a "<account-name>" -s "<service-name>" -w)"
```

## Copy to the clipboard

`pbcopy` copies whatever it receives as input. It's best used at the end of a pipe, to copy the output of another command:

```bash
<command> | pbcopy
```

Copy a new password without showing it on screen:

```bash
openssl rand -base64 24 | tr -d '\n' | pbcopy
```

Copy an SSH public key:

```bash
cat ~/.ssh/id_ed25519_<key-name>.pub | pbcopy
```
