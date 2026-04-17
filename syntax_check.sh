#!/bin/bash
echo "Scanning for obsolete or faulty syntax..."

# Check for execute entity without 'run' or lacking required subcommand
grep -rn "execute if entity @e\[" data/van/functions/ | grep -v "run " && echo "Found potentially broken execute entity commands"

# Check for obsolete NBT parsing that causes lag
grep -rn "data get entity @e" data/van/functions/ && echo "Found lagging data get @e"

# Ensure all function calls are valid
# grep -rn "function " data/ | awk '{print $NF}' | grep -v "^#" | sort | uniq

echo "Done"
