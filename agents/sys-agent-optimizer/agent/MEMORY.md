# Agent Optimizer Memory

## Optimization History

### 2026-03-03

**Agents Analyzed:** main  
**Session:** VPN setup on AWS Lightsail  
**Key Findings:**
- Agent successfully helped user set up WireGuard VPN but encountered several avoidable issues
- wg-easy v14 breaking change (PASSWORD → PASSWORD_HASH) caused container crash
- Shell escaping issues with bcrypt hashes caused authentication failures
- Did not anticipate Chinese mobile network constraints (IPv6-only, port blocking)
- Missing guidance on split tunneling for China users (domestic traffic routed through VPN)

**Recommendations Made:**
1. Create VPN/network troubleshooting skill
2. Add network environment knowledge (Chinese mobile carriers, IPv6 considerations)
3. Document container deployment gotchas (wg-easy version changes, shell escaping)

**Changes Applied:** 0 (conservative approach - main agent has no config files)

---

## Known Patterns

### VPN/Network Setup Tasks
- Always check for wg-easy version and use PASSWORD_HASH for v14+
- Shell escape bcrypt hashes properly (use single quotes)
- Chinese mobile networks often IPv6-only; need IPv6 firewall rules
- Default WireGuard configs route ALL traffic - provide split tunnel guidance for China users
- Non-standard ports (51821) often blocked on mobile carriers; consider port 80/443

### Container Deployment
- Always check container logs immediately when deployment fails
- Watch for version-related breaking changes in popular tools
- Be careful with special characters in environment variables ($ in bash)

---

## Baseline Metrics

| Date | Agents | Sessions | Issues | Changes |
|------|--------|----------|--------|---------|
| 2026-03-03 | 3 scanned, 1 active | 1 | 4 | 0 |

---

## Deferred Recommendations

1. **Create skills directory for main agent** - Would add vpn-setup skill with network troubleshooting knowledge
2. **Create MEMORY.md for main agent** - Would add Chinese network environment notes
3. **Add TOOLS.md for main agent** - Would document wg-easy v14+ requirements
