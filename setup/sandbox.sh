foo(){
    echo "one: >$1<"
    echo "two: >${2:-$1}<"
}

