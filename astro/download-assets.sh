#!/bin/bash

# Base directory
BASE_DIR="C:/source/sitecore-next-js-to-astro/sites/rentesgenevoises.ch/astro/public"

# Array of asset URLs
ASSETS=(
  "https://rentesgenevoises.ch/-/media/feature/menu/dsc01523.jpg?h=534&iar=0&w=350&hash=CE324FC66F3AE3403FFADDEE1BE089AB"
  "https://rentesgenevoises.ch/-/media/feature/menu/assure/assur_3.jpg?h=375&iar=0&w=246&hash=493CDFF77259DB901D6CA4B5B6C73243"
  "https://rentesgenevoises.ch/-/media/feature/campagne-eios-2025/septembre/header-homepage/scuriser_couple_homepage_desktop_texte.jpg"
  "https://rentesgenevoises.ch/-/media/feature/photos/bannieres/dsc01676-2-banner.jpg"
  "https://rentesgenevoises.ch/-/media/feature/photos/bannieres/dsc01391-1-banner.jpg"
  "https://rentesgenevoises.ch/-/media/feature/photos/bannieres/dsc05699-1-banner.jpg"
  "https://rentesgenevoises.ch/-/media/feature/photos/bannieres/dsc03167-1-banner.jpg"
  "https://rentesgenevoises.ch/-/media/feature/photos/bannieres/dsc00239-3-banner.jpg"
  "https://rentesgenevoises.ch/-/media/feature/photos/bannieres/dsc03779-3-banner.jpg"
  "https://rentesgenevoises.ch/-/media/feature/photos/portraits/dsc02112jpg.jpg?h=1333&iar=0&w=2000&hash=C32584C40EFC456F866DAFB71CF82A6B"
  "https://rentesgenevoises.ch/-/media/feature/photos/portraits/dsc01498jpg.jpg?h=1333&iar=0&w=2000&hash=9ADF44D39D074CA4081C25EDF71E61C4"
  "https://rentesgenevoises.ch/-/media/feature/photos/portraits/img_0691jpg.jpg?h=1333&iar=0&w=2000&hash=F9413497C80E54623EDFE5CEBB14B53F"
  "https://rentesgenevoises.ch/-/media/feature/photos/portraits/dsc03218jpg.jpg?h=1333&iar=0&w=2000&hash=A611149EF98F43ABEB263CC3A69D505D"
  "https://rentesgenevoises.ch/-/media/feature/photos/portraits/dsc00389jpg.jpg?h=1333&iar=0&w=2000&hash=C0269F80A725509075E8B718AFF0BB7C"
  "https://rentesgenevoises.ch/-/media/feature/photos/blog/ere-mag-avril-2025/jenzer-gilbert_003----1.jpg"
  "https://rentesgenevoises.ch/-/media/feature/campagne-3b-2024/slider-homepage/homepageheader_produits_3epb_3600x2400_6.jpg"
  "https://rentesgenevoises.ch/-/media/feature/photos/blog/ere-mag-dec-2024/michael_engel_3200x1800_01.jpg"
  "https://rentesgenevoises.ch/-/media/feature/basic-content/logos/logo1.png?h=79&iar=0&w=130&hash=7396F820E8103F8D73DB74C2D8A299CD"
  "https://rentesgenevoises.ch/-/media/feature/basic-content/logos/logo3.png?h=61&iar=0&w=116&hash=9E736FCA55232F5A25C930C5AA2A3E37"
  "https://rentesgenevoises.ch/-/media/feature/basic-content/logos/logo4.png?h=24&iar=0&w=130&hash=9810310D89870BDEFCA09E0623505CFF"
  "https://rentesgenevoises.ch/-/media/feature/basic-content/logos/logo5.png?h=34&iar=0&w=130&hash=B68B7482341CE84E9695C09D5E4FFC7D"
  "https://rentesgenevoises.ch/-/media/feature/basic-content/logos/logo6.png?h=90&iar=0&w=114&hash=A1A7E33069508A9B4A9698CBA7F33CF3"
  "https://rentesgenevoises.ch/-/media/feature/photos/bannieres/plp-online.png"
  "https://rentesgenevoises.ch/-/media/feature/photos/texte-image-bloc/img_0691-1.jpg"
  "https://rentesgenevoises.ch/-/media/feature/videos/loop-a/rentes-genevoises_a_desktop.mp4"
)

for url in "${ASSETS[@]}"; do
  # Extract path after rentesgenevoises.ch
  path="${url#https://rentesgenevoises.ch}"
  # Remove query params for file path
  clean_path="${path%%\?*}"
  # Create directory structure
  dir_path="$BASE_DIR/$(dirname "$clean_path")"
  mkdir -p "$dir_path"
  # Download file
  output_file="$BASE_DIR$clean_path"
  echo "Downloading: $url"
  echo "To: $output_file"
  curl -s -o "$output_file" "$url"
done

echo "Download complete!"
