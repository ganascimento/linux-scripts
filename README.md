# 🚀 VPS Scripts Helper

Welcome to the script repository for quickly setting up and managing a Linux VPS.

## 📌 What’s included

- Automated scripts for installation and configuration on Linux servers
- Helpful steps to generate SSH keys and connect to GitHub
- Quick usage guide for scripts

## ▶️ How to use

1. Make the script executable:

```bash
chmod +x <script-name>.sh
```

2. Run it:

```bash
./<script-name>.sh
```

> 💡 Tip: run with `sudo` if the script installs packages or changes system settings.

## 🔐 Generate SSH key and connect to GitHub

### 1) Check if SSH keys already exist

```bash
ls -al ~/.ssh
```

### 2) Generate a new SSH key (ed25519)

```bash
ssh-keygen -t ed25519 -C "your_email@example.com"
```

When prompted, press ENTER to use the default path:

```
/home/<your-user>/.ssh/id_ed25519
```

You can set a passphrase or leave it empty.

### 3) Start the SSH agent

```bash
eval "$(ssh-agent -s)"
```

### 4) Add private key to the agent

```bash
ssh-add ~/.ssh/id_ed25519
```

### 5) Show public key

```bash
cat ~/.ssh/id_ed25519.pub
```

Copy the entire output to GitHub:

- GitHub → Settings → SSH and GPG keys → New SSH key

### 6) Test GitHub connection

```bash
ssh -T git@github.com
```

You should see something like:

> Hi <username>! You've successfully authenticated, but GitHub does not provide shell access.

### 7) Clone repository via SSH

```bash
git clone git@github.com:<your-username>/<your-repo>.git
```

## 🧭 Repository structure

- `git.sh` — bootstrap script (e.g. install dependencies, configure keys, etc.)
- `install_docker.sh` — script to install Docker on the VPS
- `README.md` — documentation (this file)

## 💡 Usage suggestions

- Run scripts in a secure SSH session
- Ensure the user has `sudo` permissions
- Back up data before running scripts in production

## 📣 Contributions

To improve this repository:

1. Fork it
2. Add/update a script
3. Open a pull request

---

If you want, I can also create a `setup-vps.sh` script that runs full initial installation and configuration in one command. 👌
