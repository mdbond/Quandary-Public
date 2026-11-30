mutable int exchange(Ref outgoing, Ref incoming, int value) {
    acq(outgoing);
    setRight(outgoing, value);
    setLeft(outgoing, 1);
    rel(outgoing);
    while (1 == 1) {
        acq(incoming);
        int ready = (int)left(incoming);
        int received = (int)right(incoming);
        rel(incoming);
        if (ready == 1) return received;
    }
    return 0;
}

mutable Q main(int arg) {
    Ref first = 0 . 0;
    Ref second = 0 . 0;
    return [ exchange(first, second, arg) . exchange(second, first, arg + 1) ];
}
