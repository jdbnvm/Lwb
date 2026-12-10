package org.antlr.runtime;

import java.util.List;

/* loaded from: classes2.dex */
public class BitSet implements Cloneable {
    protected static final int BITS = 64;
    protected static final int LOG_BITS = 6;
    protected static final int MOD_MASK = 63;
    protected long[] bits;

    private static final long bitMask(int i) {
        return 1 << (i & 63);
    }

    private final int numWordsToHold(int i) {
        return (i >> 6) + 1;
    }

    private static final int wordNumber(int i) {
        return i >> 6;
    }

    public BitSet() {
        this(64);
    }

    public BitSet(long[] jArr) {
        this.bits = jArr;
    }

    public BitSet(List<Integer> list) {
        this();
        for (int i = 0; i < list.size(); i++) {
            add(list.get(i).intValue());
        }
    }

    public BitSet(int i) {
        this.bits = new long[((i - 1) >> 6) + 1];
    }

    /* renamed from: of */
    public static BitSet m254of(int i) {
        BitSet bitSet = new BitSet(i + 1);
        bitSet.add(i);
        return bitSet;
    }

    /* renamed from: of */
    public static BitSet m255of(int i, int i2) {
        BitSet bitSet = new BitSet(Math.max(i, i2) + 1);
        bitSet.add(i);
        bitSet.add(i2);
        return bitSet;
    }

    /* renamed from: of */
    public static BitSet m256of(int i, int i2, int i3) {
        BitSet bitSet = new BitSet();
        bitSet.add(i);
        bitSet.add(i2);
        bitSet.add(i3);
        return bitSet;
    }

    /* renamed from: of */
    public static BitSet m257of(int i, int i2, int i3, int i4) {
        BitSet bitSet = new BitSet();
        bitSet.add(i);
        bitSet.add(i2);
        bitSet.add(i3);
        bitSet.add(i4);
        return bitSet;
    }

    /* renamed from: or */
    public BitSet m258or(BitSet bitSet) {
        if (bitSet == null) {
            return this;
        }
        BitSet bitSet2 = (BitSet) clone();
        bitSet2.orInPlace(bitSet);
        return bitSet2;
    }

    public void add(int i) {
        int wordNumber = wordNumber(i);
        if (wordNumber >= this.bits.length) {
            growToInclude(i);
        }
        long[] jArr = this.bits;
        jArr[wordNumber] = jArr[wordNumber] | bitMask(i);
    }

    public void growToInclude(int i) {
        long[] jArr = new long[Math.max(this.bits.length << 1, numWordsToHold(i))];
        long[] jArr2 = this.bits;
        System.arraycopy(jArr2, 0, jArr, 0, jArr2.length);
        this.bits = jArr;
    }

    public void orInPlace(BitSet bitSet) {
        if (bitSet != null) {
            long[] jArr = bitSet.bits;
            if (jArr.length > this.bits.length) {
                setSize(jArr.length);
            }
            for (int min = Math.min(this.bits.length, bitSet.bits.length) - 1; min >= 0; min--) {
                long[] jArr2 = this.bits;
                jArr2[min] = jArr2[min] | bitSet.bits[min];
            }
        }
    }

    private void setSize(int i) {
        long[] jArr = new long[i];
        System.arraycopy(this.bits, 0, jArr, 0, Math.min(i, this.bits.length));
        this.bits = jArr;
    }

    public Object clone() {
        try {
            BitSet bitSet = (BitSet) super.clone();
            long[] jArr = new long[this.bits.length];
            bitSet.bits = jArr;
            long[] jArr2 = this.bits;
            System.arraycopy(jArr2, 0, jArr, 0, jArr2.length);
            return bitSet;
        } catch (CloneNotSupportedException unused) {
            throw new InternalError();
        }
    }

    public int size() {
        int i = 0;
        for (int length = this.bits.length - 1; length >= 0; length--) {
            long j = this.bits[length];
            if (j != 0) {
                for (int i2 = 63; i2 >= 0; i2--) {
                    if (((1 << i2) & j) != 0) {
                        i++;
                    }
                }
            }
        }
        return i;
    }

    public boolean equals(Object obj) {
        if (obj == null || !(obj instanceof BitSet)) {
            return false;
        }
        BitSet bitSet = (BitSet) obj;
        int min = Math.min(this.bits.length, bitSet.bits.length);
        int i = 0;
        while (true) {
            long[] jArr = this.bits;
            if (i >= min) {
                if (jArr.length > min) {
                    int i2 = min + 1;
                    while (true) {
                        long[] jArr2 = this.bits;
                        if (i2 >= jArr2.length) {
                            break;
                        }
                        if (jArr2[i2] != 0) {
                            return false;
                        }
                        i2++;
                    }
                } else if (bitSet.bits.length > min) {
                    int i3 = min + 1;
                    while (true) {
                        long[] jArr3 = bitSet.bits;
                        if (i3 >= jArr3.length) {
                            break;
                        }
                        if (jArr3[i3] != 0) {
                            return false;
                        }
                        i3++;
                    }
                }
                return true;
            }
            if (jArr[i] != bitSet.bits[i]) {
                return false;
            }
            i++;
        }
    }

    public boolean member(int i) {
        if (i < 0) {
            return false;
        }
        int wordNumber = wordNumber(i);
        long[] jArr = this.bits;
        return wordNumber < jArr.length && (jArr[wordNumber] & bitMask(i)) != 0;
    }

    public void remove(int i) {
        int wordNumber = wordNumber(i);
        long[] jArr = this.bits;
        if (wordNumber < jArr.length) {
            jArr[wordNumber] = jArr[wordNumber] & (~bitMask(i));
        }
    }

    public boolean isNil() {
        for (int length = this.bits.length - 1; length >= 0; length--) {
            if (this.bits[length] != 0) {
                return false;
            }
        }
        return true;
    }

    public int numBits() {
        return this.bits.length << 6;
    }

    public int lengthInLongWords() {
        return this.bits.length;
    }

    public int[] toArray() {
        int[] iArr = new int[size()];
        int i = 0;
        for (int i2 = 0; i2 < (this.bits.length << 6); i2++) {
            if (member(i2)) {
                iArr[i] = i2;
                i++;
            }
        }
        return iArr;
    }

    public long[] toPackedArray() {
        return this.bits;
    }

    public String toString() {
        return toString(null);
    }

    public String toString(String[] strArr) {
        StringBuilder sb = new StringBuilder("{");
        boolean z = false;
        for (int i = 0; i < (this.bits.length << 6); i++) {
            if (member(i)) {
                if (i > 0 && z) {
                    sb.append(",");
                }
                if (strArr != null) {
                    sb.append(strArr[i]);
                } else {
                    sb.append(i);
                }
                z = true;
            }
        }
        sb.append('}');
        return sb.toString();
    }
}
