access "../../../../asy_library/pictures/bunny_polychrome.asy" as bunny;
access "../../../../asy_library/pictures/hay_cube.asy" as hay_cube;
access "../../../../asy_library/structures/layout.asy" as layout;

unravel layout;

element option(int num, int[] pile) {
    picture pic;
    unitsize(pic, 1cm);

    label(pic, scale(2.5)*(string(num)+":"), (-3-0.4,2-1.6));
    for (int i=0; i<pile.length; ++i) {
        label(pic, scale(1.8)*("pila " + string(i+1)), (3*i-0.4,-1.6));
        for(int j=0; j<pile[i]; ++j)
            add(pic, shift(3*i, 2*j)*scale(3.8)*hay_cube.drawing(0.2));
    }
    add(pic, shift(-4.3, 2.1)*reflect((2, 1), (2, 0))*bunny.drawing(0.7, bunny.bunny_col));
    return e(pic);
}
