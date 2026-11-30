#!/usr/bin/env bash

MESSAGE="Update article thumbnail"

DIRS=(
    building-a-chatgpt-like-cli-in-bash-a-journey-through-pipes-json-streaming-and-shell-weirdness/
    cartesian-product/
    debugging-a-slow-vps-that-wasnt-slow/
    dissecting-latex-revenge-four-years-later/
    doom-in-latex-bash/
    from-backtracking-to-factorial-coordinates-understanding-permutations-deeply/
    Gentoo/
    go-joining-errors-learn-with-examples/
    how-modern-browsers-render-the-web-a-deep-technical-journey/
    Installing-Linux-Distros/
    java-deep-dive-architecture-memory-oop-modern-features/
    minia_maker/
    obs_automation/
    openBSD_Install/
    opentelemetry-in-go-finally-explained-traces-metrics-logs-propagation-middleware/
    Package-Managers/
    personal_info_cv/
    Puzzle/
    Recommendations/
    sam-the-other-sed-from-the-80s/
    Scam/
    sed-a-powerfull-mini-language-from-the-70s/
    ShinyNGINX/
    Sports/
    statix-llama-cpp-and-a-night-of-autonomous-blogging/
    the-archaeology-of-a-dead-ova/
    traversing-a-tree-in-pure-latex/
    VoiceMessage/
    why-parsers/
    wifi_story/
)

for dir in "${DIRS[@]}"; do
    (
        cd "$dir" || exit 1

        FILE=$(find . -maxdepth 1 -type f -name '*.md' -print -quit)
        JSON=".statix_articles.json"

        if [[ -z "$FILE" || ! -f "$JSON" ]]; then
            echo "Missing Markdown or JSON file" >&2
            exit 1
        fi

        NAME=$(jq -er 'keys[0] // empty' "$JSON") || exit 1

        echo "Publishing: $NAME"

        stx publish --file "$FILE" -m "$MESSAGE" "$NAME"
    )
done
