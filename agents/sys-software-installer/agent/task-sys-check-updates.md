# Check Software Updates

## Objective

Periodically check for available updates for commonly used software on this machine.

## Steps

1. List installed software that was previously installed or managed by this agent
2. For each software, check the official source for the latest version
3. Compare with the currently installed version
4. Generate a summary report of available updates

## Output

Write a report to `./output/` with the following format:
- Software name
- Current version
- Latest version
- Update available (yes/no)
- Download URL for the update

## Notes

- Only check software that was previously managed by this agent
- Do not automatically install updates, only report them
- If no managed software is found, report that no software is being tracked
