int advance(mutable int value) {
    value = value + 3;
    return value;
}

int main(int arg) {
    return advance(arg) * 10 + arg;
}
