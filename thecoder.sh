
#!/bin/bash

# ==========================================
#              THECODER
#       MULTI-FUNCTION SECURITY TOOL
# ==========================================

GREEN='\033[0;32m'
CYAN='\033[0;36m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
WHITE='\033[1;37m'
RESET='\033[0m'

banner() {
    clear

    echo -e "${GREEN}"
    cat << 'EOF'
  _______ _   _ ______ _____ ____  _____  ______ _____
 |__   __| | | |  ____/ ____/ __ \|  __ \|  ____|  __ \
    | |  | |_| | |__ | |   | |  | | |  | | |__  | |__) |
    | |  |  _  |  __|| |   | |  | | |  | |  __| |  _  /
    | |  | | | | |___| |___| |__| | |__| | |____| | \ \
    |_|  |_| |_|______\_____\____/|_____/|______|_|  \_\
EOF

    echo
    echo "          MULTI-FUNCTION SECURITY TOOL"
    echo "               VERSION 1.0"
    echo "=================================================="
    echo -e "${RESET}"
}

# 1. BASE64 ENCODING

base64_encode() {
    echo -e "${CYAN}Enter text to encode:${RESET}"
    read -r input

    result=$(printf '%s' "$input" | base64 -w 0)

    echo -e "${GREEN}Encoded Result:${RESET}"
    echo "$result"
}

# 2. BASE64 DECODING

base64_decode() {
    echo -e "${CYAN}Enter Base64 text:${RESET}"
    read -r input

    if result=$(printf '%s' "$input" | base64 -d 2>/dev/null) &&
       [[ $(printf '%s' "$result" | base64 -w 0) == "$input" ]]; then

        echo -e "${GREEN}Decoded Result:${RESET}"
        printf '%s\n' "$result"
    else
        echo -e "${RED}Invalid Base64 input!${RESET}"
    fi
}

# 3. MD5 HASH GENERATOR

md5_hash() {
    echo -e "${CYAN}Enter text to hash:${RESET}"
    read -r input

    result=$(printf '%s' "$input" | md5sum)

    echo -e "${GREEN}MD5 Hash:${RESET}"
    echo "${result%% *}"
}

# 4. STRONG PASSWORD GENERATOR

password_generator() {
    echo -e "${CYAN}Enter password length (12-128):${RESET}"
    read -r length

    if ! [[ "$length" =~ ^[0-9]+$ ]] || (( length < 12 || length > 128 )); then
        echo -e "${RED}Invalid length! Choose 12 to 128.${RESET}"
        return
    fi

    password=$(python3 - "$length" <<'PY'
import secrets
import string
import sys

length = int(sys.argv[1])

lower = string.ascii_lowercase
upper = string.ascii_uppercase
digits = string.digits
symbols = "!@#$%^&*()-_=+"

all_chars = lower + upper + digits + symbols

while True:
    password = ''.join(secrets.choice(all_chars) for _ in range(length))

    if (any(c in lower for c in password)
        and any(c in upper for c in password)
        and any(c in digits for c in password)
        and any(c in symbols for c in password)):
        print(password)
        break
PY
)

    echo -e "${GREEN}Generated Password:${RESET}"
    echo "$password"
}

# MAIN MENU

while true
do
    banner

    echo -e "${WHITE}[1] Base64 Encoding"
    echo "[2] Base64 Decoding"
    echo "[3] MD5 Hash Generator"
    echo "[4] Strong Password Generator"
    echo "[5] Exit"
    echo -e "${GREEN}==================================================${RESET}"

    read -rp "Select an option: " choice

    case "$choice" in

        1)
            base64_encode
            ;;

        2)
            base64_decode
            ;;

        3)
            md5_hash
            ;;

        4)
            password_generator
            ;;

        5)
            echo -e "${GREEN}Thank you for using THECODER!${RESET}"
            exit 0
            ;;

        *)
            echo -e "${RED}Invalid option! Try again.${RESET}"
            ;;

    esac

    echo
    read -rp "Press Enter to continue..."
done
