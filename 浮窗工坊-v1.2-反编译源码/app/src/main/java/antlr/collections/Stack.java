package antlr.collections;

import java.util.NoSuchElementException;

/* loaded from: classes2.dex */
public interface Stack {
    int height();

    Object pop() throws NoSuchElementException;

    void push(Object obj);

    Object top() throws NoSuchElementException;
}
