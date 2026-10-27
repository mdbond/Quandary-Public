int main(int arg) {
    Ref list = 3 . (4 . (5 . nil));
    mutable Ref cursor = list;
    mutable int sum = 0;
    while (isNil(cursor) == 0) {
        sum = sum + (int)left(cursor);
        cursor = (Ref)right(cursor);
    }
    return sum;
}
