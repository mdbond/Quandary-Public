mutable int signal(Ref cell) {
    acq(cell);
    setLeft(cell, 1);
    rel(cell);
    return 1;
}

mutable int relay(Ref outgoing, Ref incoming) {
    signal(outgoing);
    while (1 == 1) {
        acq(incoming);
        int ready = (int)left(incoming);
        rel(incoming);
        if (ready == 1) return ready;
    }
    return 0;
}

mutable int main(int arg) {
    Ref first = 0 . nil;
    Ref second = 0 . nil;
    Ref third = 0 . nil;
    return [ relay(first, third) + [ relay(second, first) + relay(third, second) ] ];
}
