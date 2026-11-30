mutable int send(Ref box, int count) {
    mutable int next = 1;
    while (next <= count) {
        acq(box);
        if ((int)left(box) == 0) {
            setRight(box, next);
            setLeft(box, 1);
            next = next + 1;
        }
        rel(box);
    }
    return count;
}

mutable int receive(Ref box, int count) {
    mutable int received = 0;
    mutable int sum = 0;
    while (received < count) {
        acq(box);
        if ((int)left(box) == 1) {
            sum = sum + (int)right(box);
            received = received + 1;
            setLeft(box, 0);
        }
        rel(box);
    }
    return sum;
}

mutable Q main(int arg) {
    Ref box = 0 . 0;
    return [ send(box, arg) . receive(box, arg) ];
}
