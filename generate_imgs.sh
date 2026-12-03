#code requires all original data to be in data/raw/

mkdir -p data/gen

for i in 01 02 03 04 05; do     for Q in 50 55 60 65 70 75 80 85 90 95; do
    pngtopnm "data/raw/train${i}.png" | ppmtopgm |         cjpeg -quality "$Q" | djpeg | pnmtopng > "data/gen/train${i}_${Q}.png";     done; done

for i in 01 02 03 04 05; do     for Q2 in 55 65 75 85 95; do
    pngtopnm "data/gen/train${i}_60.png" | ppmtopgm |         cjpeg -quality "$Q2" | djpeg | pnmtopng > "data/gen/train${i}_60_${Q2}".png;   done; done

for i in 01 02 03 04 05; do     for Q2 in 50 60 70 80 90; do
    pngtopnm "data/gen/train${i}_85.png" | ppmtopgm |         cjpeg -quality "$Q2" | djpeg | pnmtopng > "data/gen/train${i}_85_${Q2}.png"; done; done


for i in 01 02 03 04 05; do
    for Q in 50 55 60 65 70 75 80 85 90 95; do
        for S in 1x1 2x1 2x2; do
            pngtopnm "data/raw/train${i}.png" \
                | cjpeg -quality "$Q" -sample "$S" \
                | djpeg \
                | pnmtopng > "data/gen/train${i}_${Q}_${S}.png"
        done
    done
done

for i in 01 02 03 04 05; do
    for Q2 in 55 65 75 85 95; do
        for S1 in 1x1 2x1 2x2; do
            for S2 in 1x1 2x1 2x2; do
                pngtopnm "data/gen/train${i}_60_${S1}.png" \
                    | cjpeg -quality "$Q2" -sample "$S2" \
                    | djpeg \
                    | pnmtopng > "data/gen/train${i}_60_${Q2}_${S1}_${S2}.png"
            done
        done
    done
done

for i in 01 02 03 04 05; do
    for Q2 in 50 60 70 80 90; do
        for S1 in 1x1 2x1 2x2; do
            for S2 in 1x1 2x1 2x2; do
                pngtopnm "data/gen/train${i}_85_${S1}.png" \
                    | cjpeg -quality "$Q2" -sample "$S2" \
                    | djpeg \
                    | pnmtopng > "data/gen/train${i}_85_${Q2}_${S1}_${S2}.png"
            done
        done
    done
done


