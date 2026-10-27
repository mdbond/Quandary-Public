Ref build(int n) {
    if (n <= 0) return nil;
    return n . build(n - 1);
}

Ref append(Ref list, int value) {
    if (isNil(list) == 1) return value . nil;
    return left(list) . append((Ref)right(list), value);
}

Ref main(int arg) {
    return append(build(arg), 9);
}
