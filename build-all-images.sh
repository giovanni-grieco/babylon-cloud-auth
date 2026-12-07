# Source - https://stackoverflow.com/a/4000741
# Posted by kanaka, modified by community. See post 'Timeline' for change history
# Retrieved 2026-12-07, License - CC BY-SA 3.0

for D in *; do
    if [ -d "${D}" ]; then
        for F in $D/*; do
            if [ -x "${F}" ] && [ "${F}" = "${D}/build-image.sh" ]; then
                echo "Running script ${F}"
                (cd $D && bash build-image.sh && cd ..)
            fi
        done
    fi
done
