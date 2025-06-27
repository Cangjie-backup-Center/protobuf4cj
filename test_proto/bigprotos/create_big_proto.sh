for a in $(seq 1 5); do
    head -n 2 example0000.proto > example${a}.proto
    for b in $(seq 1 10); do
        sed -e '1,2d' -e "s/0000/${a}${b}/g" example0000.proto >> example$a.proto
    done
done