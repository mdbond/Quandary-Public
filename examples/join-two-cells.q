mutable int fill(Ref cell, int value) {
    setLeft(cell, value);
    return 0;
}

mutable Q main(int arg) {
    Ref first = 0 . nil;
    Ref second = 0 . nil;
    int done = [ fill(first, 4) + fill(second, 9) ];
    return left(first) . left(second);
}
