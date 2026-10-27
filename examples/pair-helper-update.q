mutable int put(Ref cell, int value) {
    setRight(cell, value);
    return (int)left(cell) + (int)right(cell);
}

mutable int main(int arg) {
    Ref cell = arg . 2;
    int result = put(cell, arg + 3);
    return result + (int)right(cell);
}
