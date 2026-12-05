REPO="vllm/vllm-openai"
API="https://hub.docker.com/v2/repositories/$REPO/tags"

DIGEST=$(curl -fsSL "$API/latest/" | jq -er '.digest // empty')

URL="$API/?page_size=100"

while [ -n "$URL" ] && [ "$URL" != "null" ]; do
    DATA=$(curl -fsSL "$URL") || break

    echo "$DATA" | jq -r --arg d "$DIGEST" \
        '.results[] | select(.digest == $d) | .name'

    URL=$(echo "$DATA" | jq -r '.next')
done
