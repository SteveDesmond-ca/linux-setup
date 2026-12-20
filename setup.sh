#!/usr/bin/env bash

# OS update
sudo apt update
sudo apt -y full-upgrade
sudo apt -y autoremove
sudo apt clean

# Settings
gsettings set org.gnome.desktop.peripherals.touchpad left-handed left

# Remove snapd
snap list \
| sed 's/ .*//' \
| grep -v ^Name$ \
| grep -v ^snapd$ \
| xargs sudo snap remove
sudo snap remove snapd
sudo apt purge snapd -y

# Cubic config
sudo apt-add-repository -y universe
sudo apt-add-repository -y ppa:cubic-wizard/release

# Docker config
wget -qO- https://download.docker.com/linux/ubuntu/gpg | sudo tee /etc/apt/keyrings/docker.asc > /dev/null

sudo tee /etc/apt/sources.list.d/docker.sources > /dev/null <<EOF
Types: deb
URIs: https://download.docker.com/linux/ubuntu
Suites: resolute
Components: stable
Architectures: amd64
Signed-By: /etc/apt/keyrings/docker.asc
EOF

# LizardByte config
wget -qO- https://dl.cloudsmith.io/public/lizardbyte/stable/gpg.04C871E8D308324E.key | sudo tee /etc/apt/keyrings/lizardbyte.asc > /dev/null
sudo tee /etc/apt/sources.list.d/lizardbyte.sources > /dev/null << EOF
Types: deb
URIs: https://dl.cloudsmith.io/public/lizardbyte/stable/deb/ubuntu
Suites: resolute
Components: main
Architectures: amd64
Signed-By: /etc/apt/keyrings/lizardbyte.asc
EOF

# Mozilla config
sudo apt-add-repository -y ppa:mozillateam/ppa
wget -qO- https://packages.mozilla.org/apt/repo-signing-key.gpg | sudo tee /etc/apt/keyrings/mozilla.asc > /dev/null

sudo tee /etc/apt/sources.list.d/mozilla.sources > /dev/null << EOF
Types: deb
URIs: https://packages.mozilla.org/apt
Suites: mozilla
Components: main
Architectures: amd64
Signed-By: /etc/apt/keyrings/mozilla.asc
EOF

sudo tee /etc/apt/preferences.d/mozilla > /dev/null << EOF
Package: *
Pin: origin packages.mozilla.org
Pin-Priority: 1000

Package: firefox thunderbird
Pin: release o=Ubuntu
Pin-Priority: -1
EOF

# NodeJS config
wget -qO- https://deb.nodesource.com/gpgkey/nodesource-repo.gpg.key | sudo tee /etc/apt/keyrings/nodesource.asc > /dev/null

sudo tee /etc/apt/sources.list.d/nodesource.sources > /dev/null << EOF
Types: deb
URIs: https://deb.nodesource.com/node_26.x
Suites: nodistro
Components: main
Architectures: amd64
Signed-By: /etc/apt/keyrings/nodesource.asc
EOF

# VSCode config
wget -qO- https://packages.microsoft.com/keys/microsoft.asc | sudo tee /etc/apt/keyrings/microsoft.asc > /dev/null

sudo tee /etc/apt/sources.list.d/vscode.sources > /dev/null << EOF
Types: deb
URIs: https://packages.microsoft.com/repos/code
Suites: stable
Components: main
Architectures: amd64
Signed-By: /etc/apt/keyrings/microsoft.asc
EOF

# OS update
sudo apt update
sudo apt full-upgrade -y
sudo apt autoremove -y
sudo apt clean

# Install everything
sudo apt install -y \
  7zip \
  apt-transport-https \
  brasero \
  cloc \
  code \
  containerd.io \
  cubic \
  curl \
  docker-buildx-plugin \
  docker-ce \
  docker-ce-cli \
  docker-compose-plugin \
  dotnet-sdk-11.0 \
  ffmpeg \
  ffmpegthumbnailer \
  firefox-esr \
  flatpak \
  fonts-roboto \
  gamescope \
  git \
  gparted \
  inkscape \
  libreoffice \
  meld \
  mozillavpn \
  nodejs \
  php-cli \
  php-curl \
  php-mbstring \
  php-xml \
  qbittorrent \
  qdirstat \
  remmina \
  rename \
  samba \
  ssh \
  steam-launcher \
  sunshine \
  thunderbird \
  virt-manager \
  vlc \
  xr-hardware \

# Install DisplayConfig
wget -q https://github.com/eaglesemanation/displayconfig-mutter/releases/download/v0.1.10/displayconfig-mutter-x86_64
sudo mv displayconfig-mutter-x86_64 /usr/loca/bin/displayconfig-mutter

# Install JetBrains
jbv=3.9.1.89198
wget -q https://download.jetbrains.com/toolbox/jetbrains-toolbox-$jbv.tar.gz
tar -xf jetbrains-toolbox-$jbv.tar.gz
mv jetbrains-toolbox-$jbv ~/.local/share/JetBrains
~/.local/share/JetBrains/bin/jetbrains-toolbox 2>/dev/null >/dev/null &

sudo tee /etc/sysctl.d/idea.conf > /dev/null <<EOF
fs.inotify.max_user_watches = 1048576
EOF

# Install Steam
wget -q https://cdn.akamai.steamstatic.com/client/installer/steam.deb
sudo dpkg -i steam.deb

# Git config
git config --global user.name "Steve Desmond"
git config --global user.email "Steve@ecoAPM.com"
git config --global pull.rebase true

git config --global user.signingkey ADF59DED8F842F1D
git config --global commit.gpgsign true
git config --global tag.gpgsign true

git config --global core.editor "code -rw --disable-extensions"
git config --global diff.guitool meld
git config --global diff.tool meld
git config --global difftool.prompt false
git config --global difftool.vscode.cmd 'code -rw -d $LOCAL $REMOTE'
git config --global merge.guitool meld
git config --global merge.tool meld
git config --global mergetool.meld.useautomerge true
git config --global mergetool.prompt false
git config --global mergetool.vscode.cmd 'code -rw $MERGED'

git config --global alias.ca "commit --amend --no-edit"
git config --global alias.l "log --oneline --graph"
git config --global alias.la "l --all"
git config --global alias.lh "l HEAD^..HEAD"
git config --global alias.p "pull --prune"
git config --global alias.pf "push --force-with-lease"

read -n 1 -s -r -p "Please copy SSH and GPG keys to this machine using SCP, then press any key to continue..."
gpg --import gpg/private.key

mkdir code
for repo in \
  "AdventOfCode" \
  "BCAD" \
  "linux-setup" \
  "NotoRunner" \
  "RockSync" \
  "SpeedCrawl" \
  "ST3AD" \
  "stevedesmond-ca" \
  "stevedesmond-ca.github.io" \
  "StravaExporter"
do
  git -C code clone git@github.com:SteveDesmond-ca/$repo
done

mkdir code/ecoAPM
for repo in \
  ".NET" \
  "BenchmarkMockNet" \
  "docs" \
  "dotnet-libyear" \
  "ecoAPM" \
  "ecoAPM.com" \
  "GitHubLabelSync" \
  "JS" \
  "LoadTestToolbox" \
  "new-repo-checklist" \
  "php-libyear" \
  "presentations" \
  "SimpleGPIO" \
  "SrcSet" \
  "StatiqPipelines" \
  "SysAgent" \
  "WiFiSurveyor" \
  "xunit.ts"
do
  git -C code/ecoAPM clone git@github.com:ecoAPM/$repo
done

mkdir code/FLRC
for repo in \
  "AgeGradeCalculator" \
  "LeaderboardBackups" \
  "Leaderboards" \
  "TrackResults"
do
  git -C code/FLRC clone git@github.com:FingerLakesRunnersClub/$repo
done

# Aliases
tee ~/.bash_aliases > /dev/null << EOF
ga() {
	find * -name .git -type d \
		| sed 's/\/\.git$//' \
		| sort \
		| xargs -I % bash -c \
			" \
				echo && \
				echo % && \
				git -C % $* \
			"
}

dna() {
	find * -name *.sln? -type f \
		| grep -v node_modules \
		| grep -v bin \
		| xargs -I % bash -c \
			" \
				echo && \
				echo % && \
				dotnet $* % \
			"
}

ya() {
	find * -name package.json -type f \
		| grep -v node_modules \
		| grep -v bin \
		| xargs -I % bash -c \
			" \
				echo && \
				echo % && \
				yarn --cwd % $* \
			"
}

gra() {
	find * -name .git -type d \
		| sed 's/\/\.git$//' \
		| sort \
		| xargs -I % bash -c \
			" \
				echo && \
				echo % && \
				git -C % lh | grep -v \"Update dependencies\" && \
				git -C % l \
				| grep Bump \
				| wc -l \
				| xargs -I @ bash -c \" \
					if [[ @ -gt 0 ]]; then \
						git -C % rebase -i HEAD~@^; \
					else \
						echo Already up to date.; \
					fi \
				\" \
			"
}
EOF
