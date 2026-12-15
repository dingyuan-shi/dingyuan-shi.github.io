echo "if not ok, please use: git config --global http.proxy socks5://127.0.0.1:1080 && git push && git config --global --unset http.proxy"

# for local debug: ./serve.sh   (uses python3; no Node.js needed)
git add . && git commit -m "update" && git push

