package org.p017jf.dexlib2.dexbacked.util;

import org.p017jf.dexlib2.dexbacked.DexBackedDexFile;
import org.p017jf.dexlib2.dexbacked.DexBuffer;
import org.p017jf.dexlib2.dexbacked.DexReader;
import org.p017jf.dexlib2.dexbacked.value.DexBackedEncodedValue;
import org.p017jf.dexlib2.iface.value.EncodedValue;

/* loaded from: classes3.dex */
public abstract class EncodedArrayItemIterator {
    public static final EncodedArrayItemIterator EMPTY = new EncodedArrayItemIterator() { // from class: org.jf.dexlib2.dexbacked.util.EncodedArrayItemIterator.1
        @Override // org.p017jf.dexlib2.dexbacked.util.EncodedArrayItemIterator
        public int getItemCount() {
            return 0;
        }

        @Override // org.p017jf.dexlib2.dexbacked.util.EncodedArrayItemIterator
        public EncodedValue getNextOrNull() {
            return null;
        }

        @Override // org.p017jf.dexlib2.dexbacked.util.EncodedArrayItemIterator
        public int getReaderOffset() {
            return 0;
        }

        @Override // org.p017jf.dexlib2.dexbacked.util.EncodedArrayItemIterator
        public void skipNext() {
        }
    };

    public abstract int getItemCount();

    public abstract EncodedValue getNextOrNull();

    public abstract int getReaderOffset();

    public abstract void skipNext();

    public static EncodedArrayItemIterator newOrEmpty(DexBackedDexFile dexBackedDexFile, int i) {
        if (i == 0) {
            return EMPTY;
        }
        return new EncodedArrayItemIteratorImpl(dexBackedDexFile, i);
    }

    private static class EncodedArrayItemIteratorImpl extends EncodedArrayItemIterator {
        private final DexBackedDexFile dexFile;
        private int index = 0;
        private final DexReader<?> reader;
        private final int size;

        public EncodedArrayItemIteratorImpl(DexBackedDexFile dexBackedDexFile, int i) {
            this.dexFile = dexBackedDexFile;
            DexReader<? extends DexBuffer> readerAt = dexBackedDexFile.getDataBuffer().readerAt(i);
            this.reader = readerAt;
            this.size = readerAt.readSmallUleb128();
        }

        @Override // org.p017jf.dexlib2.dexbacked.util.EncodedArrayItemIterator
        public EncodedValue getNextOrNull() {
            int i = this.index;
            if (i >= this.size) {
                return null;
            }
            this.index = i + 1;
            return DexBackedEncodedValue.readFrom(this.dexFile, this.reader);
        }

        @Override // org.p017jf.dexlib2.dexbacked.util.EncodedArrayItemIterator
        public void skipNext() {
            int i = this.index;
            if (i < this.size) {
                this.index = i + 1;
                DexBackedEncodedValue.skipFrom(this.reader);
            }
        }

        @Override // org.p017jf.dexlib2.dexbacked.util.EncodedArrayItemIterator
        public int getReaderOffset() {
            return this.reader.getOffset();
        }

        @Override // org.p017jf.dexlib2.dexbacked.util.EncodedArrayItemIterator
        public int getItemCount() {
            return this.size;
        }
    }
}
