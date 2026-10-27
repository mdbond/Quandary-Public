mutable int main(int arg) {
    Ref original = arg . 1;
    Ref alias = original;
    setLeft(alias, arg + 2);
    return (int)left(original) * 10 + (int)right(original);
}
