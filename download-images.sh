#!/usr/bin/env bash
# Optional local cache for anime posters. The site itself uses the direct CDN URLs.
# The MIME check prevents HTML share pages from being saved with a .jpg extension.
set -Eeuo pipefail
cd "$(dirname "$0")"
mkdir -p images/anime

download_image() {
  local url="$1" destination="$2" temporary mime
  temporary="${destination}.download"
  printf 'Downloading %s ...\n' "${destination}"
  mime="$(curl -fL --retry 3 --connect-timeout 20 --max-time 90 -sS \
    -o "$temporary" -w '%{content_type}' "$url")" || {
      rm -f "$temporary"
      printf 'FAIL  %s (request failed)\n' "$destination"
      return 1
    }
  case "$mime" in
    image/*) mv "$temporary" "$destination"; printf 'OK    %s (%s)\n' "$destination" "$mime" ;;
    *) rm -f "$temporary"; printf 'FAIL  %s (server returned %s, expected image/*)\n' "$destination" "${mime:-unknown}"; return 1 ;;
  esac
}

failures=0
download_image "https://plain-apac-prod-public.komododecks.com/202611/12/qZgUVZ5js1XXdlKQpjja/image.jpg" "images/anime/assassination-classroom.jpg" || failures=$((failures + 1))
download_image "https://plain-apac-prod-public.komododecks.com/202611/12/KWFPnYfuSqswcWeeN3Sz/image.jpg" "images/anime/attack-on-titan.jpg" || failures=$((failures + 1))
download_image "https://plain-apac-prod-public.komododecks.com/202611/12/s4ClpcZ6wXv7Bc5TTuN3/image.jpg" "images/anime/campfire-cooking-in-another-world.jpg" || failures=$((failures + 1))
download_image "https://plain-apac-prod-public.komododecks.com/202611/12/mVZQa4WUvU6hjADfCMFO/image.jpg" "images/anime/classroom-of-the-elite.jpg" || failures=$((failures + 1))
download_image "https://plain-apac-prod-public.komododecks.com/202611/12/PvfYAIvrWiYwKB97kYYU/image.jpg" "images/anime/demon-slayer.jpg" || failures=$((failures + 1))
download_image "https://plain-apac-prod-public.komododecks.com/202611/12/LDIpcaHmbMf1fVv7I4Zm/image.jpg" "images/anime/haikyu.jpg" || failures=$((failures + 1))
download_image "https://plain-apac-prod-public.komododecks.com/202611/12/BRI69KOp7ETaBRjRxGsv/image.jpg" "images/anime/hunter-x-hunter.jpg" || failures=$((failures + 1))
download_image "https://plain-apac-prod-public.komododecks.com/202611/12/YJhiMow9Brz55YQFymmy/image.jpg" "images/anime/mushoku-tensei.jpg" || failures=$((failures + 1))
download_image "https://plain-apac-prod-public.komododecks.com/202611/12/qfSIOe3vC7G2ASbhahFV/image.jpg" "images/anime/my-hero-academia.jpg" || failures=$((failures + 1))
download_image "https://plain-apac-prod-public.komododecks.com/202611/12/NKGoeB6SIFXroElNqSPW/image.jpg" "images/anime/solo-leveling.jpg" || failures=$((failures + 1))
download_image "https://plain-apac-prod-public.komododecks.com/202611/12/h8kZAbQHepxylhg7JcWJ/image.jpg" "images/anime/spy-x-family.jpg" || failures=$((failures + 1))
download_image "https://plain-apac-prod-public.komododecks.com/202611/12/RSm84TXyYMr6t64ROHTK/image.jpg" "images/anime/vinland-saga.jpg" || failures=$((failures + 1))
download_image "https://plain-apac-prod-public.komododecks.com/202611/12/xjt2Afa2UJoxmKEX1irk/image.jpg" "images/anime/weathering-with-you.jpg" || failures=$((failures + 1))
download_image "https://plain-apac-prod-public.komododecks.com/202611/12/xaTONi0joRFk2hYAU26e/image.jpg" "images/anime/your-name.jpg" || failures=$((failures + 1))

if (( failures > 0 )); then
  printf '\nCompleted with %s failed download(s).\n' "$failures"
  exit 1
fi
printf '\nAll anime posters were downloaded and verified as image files.\n'
