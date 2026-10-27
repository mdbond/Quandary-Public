Ref build(int n) {
    if (n <= 0) return nil;
    return n . build(n - 1);
}

int total(Ref list) {
    if (isNil(list) == 1) return 0;
    return (int)left(list) + total((Ref)right(list));
}

int main(int arg) {
    return total(build(arg));
}
