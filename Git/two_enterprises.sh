# Replace ORG_A, ORG_B, USER_A, and USER_B with your values.
# Install Git Credential Manager (GCM) first.
# On Linux, configure a GCM credential store before signing in.

git credential-manager configure

# Remove any previous GitHub-specific helper so Git uses GCM.
if git config --global --get-all credential.https://github.com.helper >/dev/null; then
  git config --global --unset-all credential.https://github.com.helper
fi

# Each rule covers every HTTPS repository in that organization.
git config --global --replace-all credential.https://github.com.useHttpPath true
git config --global --replace-all credential.https://github.com/ORG_A.username USER_A
git config --global --replace-all credential.https://github.com/ORG_B.username USER_B

# Select the matching account in each browser prompt.
# If an organization requires SSO, sign in through its SSO portal first.
git credential-manager github login --username USER_A
git credential-manager github login --username USER_B
git credential-manager github list

# Verify with one private repo from each organization.
# git ls-remote https://github.com/ORG_A/REPO_A.git
# git ls-remote https://github.com/ORG_B/REPO_B.git

# Optional: run gh auth login once per account.
# Choose HTTPS and answer No when asked to authenticate Git with gh.
# gh auth login --hostname github.com
# gh auth login --hostname github.com
# gh auth status --hostname github.com
# gh auth switch --hostname github.com --user USER_A
# gh auth switch --hostname github.com --user USER_B





# Alternative authentication using GitHub App tokens
#git config --global url."https://x-access-token:${{ $github_app_token_a }}@github.com/ORG_A/".insteadOf "https://github.com/ORG_A/"
#git config --global url."https://x-access-token:${{ $github_app_token_b }}@github.com/ORG_B/".insteadOf "https://github.com/ORG_B/"