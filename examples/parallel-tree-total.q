int total(Q tree) {
    if (isAtom(tree) == 1) return (int)tree;
    Ref node = (Ref)tree;
    return [ total(left(node)) + total(right(node)) ];
}

int main(int arg) {
    return total((2 . 3) . (5 . 8));
}
