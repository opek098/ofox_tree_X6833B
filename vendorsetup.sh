#!/bin/bash

# --- SILENT PRE-BUILD PATCHING ---
if [ ! -d "external/gflags" ]; then
    git clone https://android.googlesource.com/platform/external/gflags/ -b android-12.1.0_r4 external/gflags > /dev/null 2>&1
fi

if [ -d "bootable/recovery" ]; then
    cd bootable/recovery
    git apply ../../device/transsion/mt6789-common/patches/0001-Change-haptics-activation-file-path.patch > /dev/null 2>&1
    cd ../../
fi

# --- COLOR PALETTE ---
RED='\033[1;31m'
D_RED='\033[0;31m'
CYAN='\033[1;36m'
WHITE='\033[1;37m'
GRAY='\033[0;90m'
PURPLE='\033[1;35m'
NC='\033[0m'

# --- ELEGANT ANIMATION FUNCTIONS ---

# Fades in line by line (Gray -> Bright Color)
fade_wipe() {
    local color="$1"
    local dim_color="$2"
    shift 2
    local lines=("$@")

    for line in "${lines[@]}"; do
        echo -e "${dim_color}${line}${NC}"
        sleep 0.05
    done
    # Move cursor up and overwrite with bright color for "glow" effect
    echo -ne "\033[$((${#lines[@]}))A"
    for line in "${lines[@]}"; do
        echo -e "${color}${line}${NC}"
        sleep 0.02
    done
}

# Slides in from the left (character by character scan)
slide_header() {
    local color="$1"
    shift
    local lines=("$@")
    for line in "${lines[@]}"; do
        echo -ne "${color}"
        for ((i=0; i<${#line}; i++)); do
            echo -ne "${line:$i:1}"
            # Speed up the scan for long lines
            sleep 0.002
        done
        echo -e "${NC}"
    done
}

typewriter() {
    local text="$1"
    for ((i=0; i<${#text}; i++)); do
        echo -ne "${text:$i:1}"
        sleep 0.02
    done
}

clear

# --- HEADER 1: GRAYRAVENS (Fading Glow Animation) ---
G_HEADER=(
" ██████╗ ██████╗  █████╗ ██╗   ██╗██████╗  █████╗ ██╗   ██╗███████╗███╗   ██╗"
"██╔════╝ ██╔══██╗██╔══██╗╚██╗ ██╔╝██╔══██╗██╔══██╗██║   ██║██╔════╝████╗  ██║"
"██║  ███╗██████╔╝███████║ ╚████╔╝ ██████╔╝███████║██║   ██║█████╗  ██╔██╗ ██║"
"██║   ██║██╔══██╗██╔══██║  ╚██╔╝  ██╔══██╗██╔══██║╚██╗ ██╔╝██╔══╝  ██║╚██╗██║"
"╚██████╔╝██║  ██║██║  ██║   ██║   ██║  ██║██║  ██║ ╚████╔╝ ███████╗██║ ╚████║"
" ╚═════╝ ╚═╝  ╚═╝╚═╝  ╚═╝   ╚═╝   ╚═╝  ╚═╝╚═╝  ╚═╝  ╚═══╝  ╚══════╝╚═╝  ╚═══╝"
"                          P  R  O  J  E  C  T     T  E  A  M                          "
)
fade_wipe "${RED}" "${D_RED}" "${G_HEADER[@]}"

echo "" # Small spacer

# --- HEADER 2: SHADOWBYTE PJKT (Smooth Scan Animation) ---
S_HEADER=(
"███████╗██╗  ██╗ █████╗ ██████╗  ██████╗ ██╗    ██╗██████╗ ██╗   ██╗████████╗███████╗"
"██╔════╝██║  ██║██╔══██╗██╔══██╗██╔═══██╗██║    ██║██╔══██╗╚██╗ ██╔╝╚══██╔══╝██╔════╝"
"███████╗███████║███████║██║  ██║██║   ██║██║ █╗ ██║██████╔╝ ╚████╔╝    ██║   █████╗  "
"╚════██║██╔══██║██╔══██║██║  ██║██║   ██║██║███╗██║██╔══██╗  ╚██╔╝     ██║   ██╔══╝  "
"███████║██║  ██║██║  ██║██████╔╝╚██████╔╝╚███╔███╔╝██████╔╝   ██║      ██║   ███████╗"
"╚══════╝╚═╝  ╚═╝╚═╝  ╚═╝╚═════╝  ╚═════╝  ╚══╝╚══╝ ╚═════╝    ╚═╝      ╚═╝   ╚══════╝"
"                          P  R  O  J  E  C  T     N  O  D  E                          "
)
slide_header "${WHITE}" "${S_HEADER[@]}"

# --- SYSTEM TELEMETRY ---
CORES=$(nproc --all)
MEM=$(free -h | awk '/^Mem:/ {print $2}')

echo -e "\n${GRAY}─────────────────────────────────────────────────────────────────────────────────────────${NC}"
printf "${RED}» OPERATOR:${NC} %-19s ${CYAN}» NODE:${NC} %-19s ${WHITE}» STATUS:${NC} ONLINE\n" "XTENSEI" "ShadowbytePjkt"
printf "${RED}» TARGET:${NC}   %-19s ${CYAN}» BRANCH:${NC} %-19s ${WHITE}» ARCH:${NC}   ARM64\n" "INFINIX NOTE 30" "PBRP-12.1"
printf "${RED}» CPU CORES:${NC} %-18s ${CYAN}» RAM:${NC} %-20s\n" "$CORES" "$MEM"
echo -e "${GRAY}─────────────────────────────────────────────────────────────────────────────────────────${NC}\n"

# --- DEVICE & PBRP HEADERS (Standard Wipe) ---
I_HEADER=(
"██╗███╗   ██╗███████╗██╗███╗   ██╗██╗██╗  ██╗    ███╗   ██╗ ██████╗ ████████╗███████╗"
"██║████╗  ██║██╔════╝██║████╗  ██║██║╚██╗██╔╝    ████╗  ██║██╔═══██╗╚══██╔══╝██╔════╝"
"██║██╔██╗ ██║█████╗  ██║██╔██╗ ██║██║ ╚███╔╝     ██╔██╗ ██║██║   ██║   ██║   █████╗  "
"██║██║╚██╗██║██╔══╝  ██║██║╚██╗██║██║ ██╔██╗     ██║╚██╗██║██║   ██║   ██║   ██╔══╝  "
"██║██║ ╚████║██║     ██║██║ ╚████║██║██╔╝ ██╗    ██║ ╚████║╚██████╔╝   ██║   ███████╗"
"╚═╝╚═╝  ╚═══╝╚═╝     ╚═╝╚═╝  ╚═══╝╚═╝╚═╝  ╚═╝    ╚═╝  ╚═══╝ ╚═════╝    ╚═╝   ╚══════╝"
)
slide_header "${CYAN}" "${I_HEADER[@]}"

P_HEADER=(
"██████╗ ██████╗ ██████╗ ██████╗       ██╗██████╗      ██╗"
"██╔══██╗██╔══██╗██╔══██╗██╔══██╗     ███║╚════██╗    ███║"
"██████╔╝██████╔╝██████╔╝██████╔╝     ╚██║ █████╔╝    ╚██║"
"██╔═══╝ ██╔══██╗██╔══██╗██╔═══╝       ██║██╔═══╝      ██║"
"██║     ██████╔╝██║  ██║██║           ██║███████╗ ██╗ ██║"
"╚═╝     ╚═════╝ ╚═╝  ╚═╝╚═╝           ╚═╝╚══════╝ ╚═╝ ╚═╝"
)
slide_header "${PURPLE}" "${P_HEADER[@]}"

echo -e "\n${WHITE}[ PROJECT METADATA ]${NC}"
echo -e "${GRAY}┌───────────────────────────────────────────────────────────────────────────────────────┐${NC}"
echo -ne "  ${RED}■${NC} ${WHITE}REPOSITORY:${NC} " && typewriter "https://github.com/XTENSEI/twrp-device_infinix_X6833B.git" && echo ""
echo -ne "  ${RED}■${NC} ${WHITE}TEAM:${NC}       " && typewriter "#GRAYRAVENSTEAM x ShadowBytePrjkt" && echo ""
echo -ne "  ${CYAN}■${NC} ${WHITE}NOTICE:${NC}     " && typewriter "Andriana could never ^_^ " && echo ""
echo -e "${GRAY}└───────────────────────────────────────────────────────────────────────────────────────┘${NC}"

echo -ne "\n      ${WHITE}\" "
typewriter "Compiled In Silence, Released Among the Stars"
echo -e " \"${NC}\n"

echo -e "Andriana has touched your build"
