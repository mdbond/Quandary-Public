mutable int main(int arg) {
    Ref pair = 4 . 5;
    setLeft(pair, arg);
    return (int)left(pair) + (int)right(pair);
}
