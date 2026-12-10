package org.antlr.runtime.tree;

/* loaded from: classes2.dex */
public interface PositionTrackingStream<T> {
    T getKnownPositionElement(boolean z);

    boolean hasPositionInformation(T t);
}
