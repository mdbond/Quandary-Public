mutable int appendDigits(Ref state, int digit, int rounds) {
    mutable int written = 0;
    while (written < rounds) {
        acq(state);
        if ((int)left(state) == digit) {
            setRight(state, (int)right(state) * 10 + digit);
            setLeft(state, 3 - digit);
            written = written + 1;
        }
        rel(state);
    }
    return written;
}

mutable Q main(int arg) {
    Ref state = 1 . 0;
    int done = [ appendDigits(state, 1, arg) + appendDigits(state, 2, arg) ];
    return right(state);
}
