mutable int move(Ref balances, int amount) {
    acq(balances);
    setLeft(balances, (int)left(balances) - amount);
    setRight(balances, (int)right(balances) + amount);
    rel(balances);
    return 0;
}

mutable Q main(int arg) {
    Ref balances = 30 . 0;
    int done = [ move(balances, arg) + move(balances, 3) ];
    return balances;
}
