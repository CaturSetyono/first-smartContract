#!/bin/bash

echo "Starting Fast One-by-One Auto Commit..."

# Use process substitution or pipe. 
# Redirect input from null for commands inside loop to prevent stealing loop input.

git status --porcelain | while IFS= read -r line; do
    if [ -z "$line" ]; then continue; fi
    
    status="${line:0:2}"
    rest="${line:3}"
    
    # Unquote
    filepath="${rest%\"}"
    filepath="${filepath#\"}"
    
    # Rename
    if [[ "$filepath" == *" -> "* ]]; then
        filepath="${filepath##* -> }"
    fi
    
    target="$filepath"
    
    # Logic: If untracked dir, expand. Else, commit target.
    if [[ "$status" == "??" && -d "$filepath" ]]; then
        if [ -e "$filepath/.git" ]; then
             # Submodule
             echo "📦 Submodule: $filepath"
             git add "$filepath"
             git commit -m "Auto commit submodule: $filepath" < /dev/null
        else
             # Directory expansion
             # Use find to list all files
             find "$filepath" -type f -not -path '*/.git/*' | while IFS= read -r subfile; do
                 echo "📄 Nested File: $subfile"
                 git add "$subfile"
                 git commit -m "Auto commit: $subfile" < /dev/null
             done
        fi
    else
        echo "📄 File: $target"
        git add "$target"
        git commit -m "Auto commit: $target" < /dev/null
    fi
    
done

echo "Done."
