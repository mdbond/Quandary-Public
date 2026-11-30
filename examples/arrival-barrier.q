mutable int arrive(Ref count, int result) {
    acq(count);
    setLeft(count, (int)left(count) + 1);
    rel(count);
    while (1 == 1) {
        acq(count);
        int arrivals = (int)left(count);
        rel(count);
        if (arrivals == 2) return result;
    }
    return 0;
}

mutable Q main(int arg) {
    Ref count = 0 . nil;
    return [ arrive(count, 3) . arrive(count, 7) ];
}
