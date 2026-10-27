Ref main(int arg) {
    mutable int value = 1;
    mutable Ref list = nil;
    while (value <= arg) {
        list = value . list;
        value = value + 1;
    }
    return list;
}
