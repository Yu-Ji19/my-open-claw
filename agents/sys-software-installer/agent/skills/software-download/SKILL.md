# Software Download Skill

## Purpose

Search for and download software from the internet.

## Steps

1. **Search**: Use the browser to search for the software's official website or download page
2. **Navigate**: Go to the official download page
3. **Select Version**: Choose the correct version for the current operating system and architecture
4. **Download**: Download the installer or package file
5. **Verify**: Check that the download completed successfully

## Supported Formats

- macOS: `.dmg`, `.pkg`, `.app.zip`, Homebrew formula
- Linux: `.deb`, `.rpm`, `.tar.gz`, `.AppImage`, apt/yum packages
- Cross-platform: `.zip`, `.tar.gz`, binary releases

## Fallback Strategy

If direct download fails:
1. Try the software's GitHub releases page
2. Try a package manager (brew install, apt install)
3. Report the issue and provide the manual download URL

## Safety

- Only download from official or well-known sources
- Verify file integrity when checksums are available
- Never execute downloaded files without user confirmation
