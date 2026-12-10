package org.p017jf.dexlib2.dexbacked.util;

import java.util.Iterator;
import org.p017jf.dexlib2.dexbacked.DexBuffer;
import org.p017jf.dexlib2.dexbacked.DexReader;
import org.p017jf.util.collection.AbstractIterator;

/* loaded from: classes3.dex */
public abstract class VariableSizeLookaheadIterator<T> extends AbstractIterator<T> implements Iterator<T> {
    private final DexReader<?> reader;

    protected abstract T readNextItem(DexReader<?> dexReader);

    protected VariableSizeLookaheadIterator(DexBuffer dexBuffer, int i) {
        this.reader = dexBuffer.readerAt(i);
    }

    @Override // org.p017jf.util.collection.AbstractIterator
    public T computeNext() {
        return readNextItem(this.reader);
    }

    public final int getReaderOffset() {
        return this.reader.getOffset();
    }
}
