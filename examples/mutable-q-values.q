int main(int arg) {
    mutable Q value = 5;
    int first = (int)value;
    value = 3 . nil;
    Ref pair = (Ref)value;
    value = nil;
    if (isNil(value) == 1) return first + (int)left(pair);
    return 0;
}
