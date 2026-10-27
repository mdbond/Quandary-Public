Ref build(int n) {
    if (n <= 0) return nil;
    return n . build(n - 1);
}

mutable Ref main(int arg) {
    mutable Ref current = build(arg);
    mutable Ref previous = nil;
    while (isNil(current) == 0) {
        Ref next = (Ref)right(current);
        setRight(current, previous);
        previous = current;
        current = next;
    }
    return previous;
}
