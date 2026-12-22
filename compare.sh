compare() {
    cd "$1" || return
    for i in *; do
        echo "$1/$i"
        git --no-pager diff --no-index --word-diff=color \
            "../vendor/bundle/ruby/3."*"/gems/minimal-mistakes-jekyll-4."*"/$1/$i" \
            "$i"
    done
    cd ..
}

compare "_includes"
compare "_layouts"
