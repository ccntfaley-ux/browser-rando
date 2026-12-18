#placeholder variables

path_to_kristall=/home/user/Downloads/Kristall-nightly-linux-x86_64.AppImage
path_to_servo=/home/user/Downloads/servo/servoshell
path_to_basilisk=/home/user/Downloads/basilisk/basilisk
risk="extreme" # low, medium, high, or extreme used for browsers with limited functionality, the higher, the more broken browsers you get
#support for netsurf,mosaic,firefox,chromium,ladybird,epiphany,bassilisk,kristall, servo, and dillo
#assumes debian and all browsers installed
#for the reviewer the hours are mostly from setting up browsers, troubleshooting frogfind, testing fully, and learning more bash

# no more variables need changing, unless adding more browsers
mak=0
min=1
if [[ $risk == "low" ]]; then
    max=3
fi
if [[ $risk == "medium" ]]; then
    max=5
fi
if [[ $risk == "high" ]]; then
    max=6
    echo "please expect some sites being broken on high risk"
fi
if [[ $risk == "extreme" ]]; then
    max=10
    echo "please do not expect full compatibilty on extreme risk"
fi
echo
echo "For users on extreme you have to go into kristall and enable HTTP/HTTPS, and for mosaic/dillo frogfind requires an extra click"
echo 
read -r -p "Protocol? (ignore if not on extreme) [http/https], gopher, gemini " pro

if [[ $pro != "gopher" && $pro != "gemini" ]]; then
    pro="http"
fi

while true; do
    read -r -p "site?" url
    num=$(( mak + $RANDOM % (max - mak) + 1))
    
    if [[ $pro != "http" ]]; then
        if [[  $((num % 2)) -eq 0 ]]; then
            dillo $pro://$url
        else
            $path_to_kristall $pro://$url
        fi
    else
        if [[ $num -eq 1 ]]; then
            chromium $pro://$url
        elif [[ $num -eq 2 ]]; then
            firefox $pro://$url
        elif [[ $num -eq 3 ]]; then
            epiphany-browser $pro://$url
        elif [[ $num -eq 4 ]]; then
            $path_to_servo $pro://$url
        elif [[ $num -eq 5 ]]; then
            $path_to_basilisk $pro://$url
        elif [[ $num -eq 6 ]]; then
            ladybird $pro://$url
        elif [[ $num -eq 7 ]]; then
            if [[ $pro != "gopher" && $pro != "gemini" ]]; then
                dillo $pro://frogfind.com/read?a=$pro%3a%2f$url
            else
                dillo $pro://$url
            fi
        elif [[ $num -eq 8 ]]; then
            $path_to_kristall $pro://$url
        elif [[ $num -eq 9 ]]; then
            snap run mosaic $pro://frogfind.com/read?a=$pro%3a%2f$url
        elif [[ $num -eq 10 ]]; then
            netsurf $pro://$url
        fi
    fi
done

