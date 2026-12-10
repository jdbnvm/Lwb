package org.p017jf.dexlib2.dexbacked;

import kotlin.UByte;
import kotlin.jvm.internal.ByteCompanionObject;
import org.p017jf.dexlib2.analysis.RegisterType;
import org.p017jf.dexlib2.dexbacked.DexBuffer;
import org.p017jf.util.ExceptionWithContext;
import org.p017jf.util.Utf8Utils;

/* loaded from: classes3.dex */
public class DexReader<T extends DexBuffer> {
    public final T dexBuf;
    private int offset;

    public DexReader(T t, int i) {
        this.dexBuf = t;
        this.offset = i;
    }

    public int getOffset() {
        return this.offset;
    }

    public void setOffset(int i) {
        this.offset = i;
    }

    public int readSleb128() {
        int i;
        int i2;
        int i3 = this.dexBuf.baseOffset + this.offset;
        byte[] bArr = this.dexBuf.buf;
        int i4 = i3 + 1;
        byte b = bArr[i3];
        int i5 = b & UByte.MAX_VALUE;
        if (i5 <= 127) {
            i = (i5 << 25) >> 25;
        } else {
            int i6 = i3 + 2;
            byte b2 = bArr[i4];
            int i7 = b2 & UByte.MAX_VALUE;
            int i8 = (b & ByteCompanionObject.MAX_VALUE) | ((b2 & ByteCompanionObject.MAX_VALUE) << 7);
            if (i7 <= 127) {
                i2 = (i8 << 18) >> 18;
            } else {
                i4 = i3 + 3;
                byte b3 = bArr[i6];
                int i9 = b3 & UByte.MAX_VALUE;
                int i10 = i8 | ((b3 & ByteCompanionObject.MAX_VALUE) << 14);
                if (i9 <= 127) {
                    i = (i10 << 11) >> 11;
                } else {
                    i6 = i3 + 4;
                    byte b4 = bArr[i4];
                    int i11 = b4 & UByte.MAX_VALUE;
                    int i12 = i10 | ((b4 & ByteCompanionObject.MAX_VALUE) << 21);
                    if (i11 <= 127) {
                        i2 = (i12 << 4) >> 4;
                    } else {
                        i4 = i3 + 5;
                        int i13 = bArr[i6] & UByte.MAX_VALUE;
                        if (i13 > 127) {
                            throw new ExceptionWithContext("Invalid sleb128 integer encountered at offset 0x%x", Integer.valueOf(this.offset));
                        }
                        i = i12 | (i13 << 28);
                    }
                }
            }
            i4 = i6;
            i = i2;
        }
        this.offset = i4 - this.dexBuf.baseOffset;
        return i;
    }

    public int peekSleb128Size() {
        int i = this.dexBuf.baseOffset + this.offset;
        byte[] bArr = this.dexBuf.buf;
        int i2 = i + 1;
        if ((bArr[i] & UByte.MAX_VALUE) > 127) {
            int i3 = i + 2;
            if ((bArr[i2] & UByte.MAX_VALUE) > 127) {
                i2 = i + 3;
                if ((bArr[i3] & UByte.MAX_VALUE) > 127) {
                    i3 = i + 4;
                    if ((bArr[i2] & UByte.MAX_VALUE) > 127) {
                        i2 = i + 5;
                        if ((bArr[i3] & UByte.MAX_VALUE) > 127) {
                            throw new ExceptionWithContext("Invalid sleb128 integer encountered at offset 0x%x", Integer.valueOf(this.offset));
                        }
                    }
                }
            }
            i2 = i3;
        }
        return i2 - (this.dexBuf.baseOffset + this.offset);
    }

    public int readSmallUleb128() {
        return readUleb128(false);
    }

    public int peekSmallUleb128Size() {
        return peekUleb128Size(false);
    }

    private int readUleb128(boolean z) {
        int i = this.dexBuf.baseOffset + this.offset;
        byte[] bArr = this.dexBuf.buf;
        int i2 = i + 1;
        byte b = bArr[i];
        int i3 = b & UByte.MAX_VALUE;
        if (i3 > 127) {
            int i4 = i + 2;
            byte b2 = bArr[i2];
            int i5 = b2 & UByte.MAX_VALUE;
            int i6 = ((b2 & ByteCompanionObject.MAX_VALUE) << 7) | (b & ByteCompanionObject.MAX_VALUE);
            if (i5 > 127) {
                int i7 = i + 3;
                byte b3 = bArr[i4];
                int i8 = b3 & UByte.MAX_VALUE;
                i3 = ((b3 & ByteCompanionObject.MAX_VALUE) << 14) | i6;
                if (i8 > 127) {
                    i2 = i + 4;
                    byte b4 = bArr[i7];
                    int i9 = b4 & UByte.MAX_VALUE;
                    i3 |= (b4 & ByteCompanionObject.MAX_VALUE) << 21;
                    if (i9 > 127) {
                        int i10 = i + 5;
                        byte b5 = bArr[i2];
                        if (b5 < 0) {
                            throw new ExceptionWithContext("Invalid uleb128 integer encountered at offset 0x%x", Integer.valueOf(this.offset));
                        }
                        if ((b5 & RegisterType.DOUBLE_HI) > 7 && !z) {
                            throw new ExceptionWithContext("Encountered valid uleb128 that is out of range at offset 0x%x", Integer.valueOf(this.offset));
                        }
                        i3 |= b5 << 28;
                        i2 = i10;
                    }
                } else {
                    i2 = i7;
                }
            } else {
                i3 = i6;
                i2 = i4;
            }
        }
        this.offset = i2 - this.dexBuf.baseOffset;
        return i3;
    }

    private int peekUleb128Size(boolean z) {
        int i = this.dexBuf.baseOffset + this.offset;
        byte[] bArr = this.dexBuf.buf;
        int i2 = i + 1;
        if ((bArr[i] & UByte.MAX_VALUE) > 127) {
            int i3 = i + 2;
            if ((bArr[i2] & UByte.MAX_VALUE) > 127) {
                i2 = i + 3;
                if ((bArr[i3] & UByte.MAX_VALUE) > 127) {
                    i3 = i + 4;
                    if ((bArr[i2] & UByte.MAX_VALUE) > 127) {
                        i2 = i + 5;
                        byte b = bArr[i3];
                        if (b < 0) {
                            throw new ExceptionWithContext("Invalid uleb128 integer encountered at offset 0x%x", Integer.valueOf(this.offset));
                        }
                        if ((b & RegisterType.DOUBLE_HI) > 7 && !z) {
                            throw new ExceptionWithContext("Encountered valid uleb128 that is out of range at offset 0x%x", Integer.valueOf(this.offset));
                        }
                    }
                }
            }
            i2 = i3;
        }
        return i2 - (this.dexBuf.baseOffset + this.offset);
    }

    public int readLargeUleb128() {
        return readUleb128(true);
    }

    public int readBigUleb128() {
        int i = this.dexBuf.baseOffset + this.offset;
        byte[] bArr = this.dexBuf.buf;
        int i2 = i + 1;
        byte b = bArr[i];
        int i3 = b & UByte.MAX_VALUE;
        if (i3 > 127) {
            int i4 = i + 2;
            byte b2 = bArr[i2];
            int i5 = b2 & UByte.MAX_VALUE;
            int i6 = ((b2 & ByteCompanionObject.MAX_VALUE) << 7) | (b & ByteCompanionObject.MAX_VALUE);
            if (i5 > 127) {
                int i7 = i + 3;
                byte b3 = bArr[i4];
                int i8 = b3 & UByte.MAX_VALUE;
                i3 = ((b3 & ByteCompanionObject.MAX_VALUE) << 14) | i6;
                if (i8 > 127) {
                    i2 = i + 4;
                    byte b4 = bArr[i7];
                    int i9 = b4 & UByte.MAX_VALUE;
                    i3 |= (b4 & ByteCompanionObject.MAX_VALUE) << 21;
                    if (i9 > 127) {
                        int i10 = i + 5;
                        byte b5 = bArr[i2];
                        if (b5 < 0) {
                            throw new ExceptionWithContext("Invalid uleb128 integer encountered at offset 0x%x", Integer.valueOf(this.offset));
                        }
                        i3 |= b5 << 28;
                        i2 = i10;
                    }
                } else {
                    i2 = i7;
                }
            } else {
                i3 = i6;
                i2 = i4;
            }
        }
        this.offset = i2 - this.dexBuf.baseOffset;
        return i3;
    }

    public int peekBigUleb128Size() {
        int i = this.dexBuf.baseOffset + this.offset;
        byte[] bArr = this.dexBuf.buf;
        int i2 = i + 1;
        if ((bArr[i] & UByte.MAX_VALUE) > 127) {
            int i3 = i + 2;
            if ((bArr[i2] & UByte.MAX_VALUE) > 127) {
                i2 = i + 3;
                if ((bArr[i3] & UByte.MAX_VALUE) > 127) {
                    i3 = i + 4;
                    if ((bArr[i2] & UByte.MAX_VALUE) > 127) {
                        i2 = i + 5;
                        if (bArr[i3] < 0) {
                            throw new ExceptionWithContext("Invalid uleb128 integer encountered at offset 0x%x", Integer.valueOf(this.offset));
                        }
                    }
                }
            }
            i2 = i3;
        }
        return i2 - (this.dexBuf.baseOffset + this.offset);
    }

    public void skipUleb128() {
        int i = this.dexBuf.baseOffset + this.offset;
        byte[] bArr = this.dexBuf.buf;
        int i2 = i + 1;
        if (bArr[i] < 0) {
            int i3 = i + 2;
            if (bArr[i2] < 0) {
                i2 = i + 3;
                if (bArr[i3] < 0) {
                    i3 = i + 4;
                    if (bArr[i2] < 0) {
                        i2 = i + 5;
                        if (bArr[i3] < 0) {
                            throw new ExceptionWithContext("Invalid uleb128 integer encountered at offset 0x%x", Integer.valueOf(this.offset));
                        }
                    }
                }
            }
            i2 = i3;
        }
        this.offset = i2 - this.dexBuf.baseOffset;
    }

    public int readSmallUint() {
        int i = this.offset;
        int readSmallUint = this.dexBuf.readSmallUint(i);
        this.offset = i + 4;
        return readSmallUint;
    }

    public int readOptionalUint() {
        int i = this.offset;
        int readOptionalUint = this.dexBuf.readOptionalUint(i);
        this.offset = i + 4;
        return readOptionalUint;
    }

    public int peekUshort() {
        return this.dexBuf.readUshort(this.offset);
    }

    public int readUshort() {
        int i = this.offset;
        int readUshort = this.dexBuf.readUshort(i);
        this.offset = i + 2;
        return readUshort;
    }

    public int peekUbyte() {
        return this.dexBuf.readUbyte(this.offset);
    }

    public int readUbyte() {
        int i = this.offset;
        int readUbyte = this.dexBuf.readUbyte(i);
        this.offset = i + 1;
        return readUbyte;
    }

    public long readLong() {
        int i = this.offset;
        long readLong = this.dexBuf.readLong(i);
        this.offset = i + 8;
        return readLong;
    }

    public int readInt() {
        int i = this.offset;
        int readInt = this.dexBuf.readInt(i);
        this.offset = i + 4;
        return readInt;
    }

    public int readShort() {
        int i = this.offset;
        int readShort = this.dexBuf.readShort(i);
        this.offset = i + 2;
        return readShort;
    }

    public int readByte() {
        int i = this.offset;
        int readByte = this.dexBuf.readByte(i);
        this.offset = i + 1;
        return readByte;
    }

    public void skipByte() {
        this.offset++;
    }

    public void moveRelative(int i) {
        this.offset += i;
    }

    public int readSmallUint(int i) {
        return this.dexBuf.readSmallUint(i);
    }

    public int readUshort(int i) {
        return this.dexBuf.readUshort(i);
    }

    public int readUbyte(int i) {
        return this.dexBuf.readUbyte(i);
    }

    public long readLong(int i) {
        return this.dexBuf.readLong(i);
    }

    public int readInt(int i) {
        return this.dexBuf.readInt(i);
    }

    public int readShort(int i) {
        return this.dexBuf.readShort(i);
    }

    public int readByte(int i) {
        return this.dexBuf.readByte(i);
    }

    public int readSizedInt(int i) {
        int i2;
        int i3;
        int i4;
        int i5 = this.dexBuf.baseOffset + this.offset;
        byte[] bArr = this.dexBuf.buf;
        if (i != 1) {
            if (i == 2) {
                i3 = bArr[i5] & 255;
                i4 = bArr[i5 + 1] << 8;
            } else if (i == 3) {
                i3 = (bArr[i5] & 255) | ((bArr[i5 + 1] & 255) << 8);
                i4 = bArr[i5 + 2] << 16;
            } else if (i == 4) {
                i3 = (bArr[i5] & 255) | ((bArr[i5 + 1] & 255) << 8) | ((bArr[i5 + 2] & 255) << 16);
                i4 = bArr[i5 + 3] << 24;
            } else {
                throw new ExceptionWithContext("Invalid size %d for sized int at offset 0x%x", Integer.valueOf(i), Integer.valueOf(this.offset));
            }
            i2 = i3 | i4;
        } else {
            i2 = bArr[i5];
        }
        this.offset = (i5 + i) - this.dexBuf.baseOffset;
        return i2;
    }

    public int readSizedSmallUint(int i) {
        int i2 = this.dexBuf.baseOffset + this.offset;
        byte[] bArr = this.dexBuf.buf;
        int i3 = 0;
        if (i != 1) {
            if (i != 2) {
                if (i != 3) {
                    if (i == 4) {
                        byte b = bArr[i2 + 3];
                        if (b < 0) {
                            throw new ExceptionWithContext("Encountered valid sized uint that is out of range at offset 0x%x", Integer.valueOf(this.offset));
                        }
                        i3 = b << 24;
                    } else {
                        throw new ExceptionWithContext("Invalid size %d for sized uint at offset 0x%x", Integer.valueOf(i), Integer.valueOf(this.offset));
                    }
                }
                i3 |= (bArr[i2 + 2] & UByte.MAX_VALUE) << 16;
            }
            i3 |= (bArr[i2 + 1] & UByte.MAX_VALUE) << 8;
        }
        int i4 = i3 | (bArr[i2] & UByte.MAX_VALUE);
        this.offset = (i2 + i) - this.dexBuf.baseOffset;
        return i4;
    }

    public int readSizedRightExtendedInt(int i) {
        int i2;
        int i3;
        byte b;
        int i4 = this.dexBuf.baseOffset + this.offset;
        byte[] bArr = this.dexBuf.buf;
        if (i != 1) {
            if (i == 2) {
                i3 = (bArr[i4] & UByte.MAX_VALUE) << 16;
                b = bArr[i4 + 1];
            } else if (i == 3) {
                i3 = ((bArr[i4] & UByte.MAX_VALUE) << 8) | ((bArr[i4 + 1] & UByte.MAX_VALUE) << 16);
                b = bArr[i4 + 2];
            } else if (i == 4) {
                i3 = (bArr[i4] & UByte.MAX_VALUE) | ((bArr[i4 + 1] & UByte.MAX_VALUE) << 8) | ((bArr[i4 + 2] & UByte.MAX_VALUE) << 16);
                b = bArr[i4 + 3];
            } else {
                throw new ExceptionWithContext("Invalid size %d for sized, right extended int at offset 0x%x", Integer.valueOf(i), Integer.valueOf(this.offset));
            }
            i2 = i3 | (b << 24);
        } else {
            i2 = bArr[i4] << 24;
        }
        this.offset = (i4 + i) - this.dexBuf.baseOffset;
        return i2;
    }

    public long readSizedRightExtendedLong(int i) {
        long j;
        long j2;
        byte b;
        long j3;
        byte b2;
        int i2 = this.dexBuf.baseOffset + this.offset;
        byte[] bArr = this.dexBuf.buf;
        switch (i) {
            case 1:
                j = bArr[i2] << 56;
                this.offset = (i2 + i) - this.dexBuf.baseOffset;
                return j;
            case 2:
                j2 = (bArr[i2] & 255) << 48;
                b = bArr[i2 + 1];
                j = j2 | (b << 56);
                this.offset = (i2 + i) - this.dexBuf.baseOffset;
                return j;
            case 3:
                j2 = ((bArr[i2] & 255) << 40) | ((bArr[i2 + 1] & 255) << 48);
                b = bArr[i2 + 2];
                j = j2 | (b << 56);
                this.offset = (i2 + i) - this.dexBuf.baseOffset;
                return j;
            case 4:
                j3 = ((bArr[i2] & 255) << 32) | ((bArr[i2 + 1] & 255) << 40) | ((bArr[i2 + 2] & 255) << 48);
                b2 = bArr[i2 + 3];
                j = j3 | (b2 << 56);
                this.offset = (i2 + i) - this.dexBuf.baseOffset;
                return j;
            case 5:
                j3 = ((bArr[i2] & 255) << 24) | ((bArr[i2 + 1] & 255) << 32) | ((bArr[i2 + 2] & 255) << 40) | ((bArr[i2 + 3] & 255) << 48);
                b2 = bArr[i2 + 4];
                j = j3 | (b2 << 56);
                this.offset = (i2 + i) - this.dexBuf.baseOffset;
                return j;
            case 6:
                j3 = ((bArr[i2] & UByte.MAX_VALUE) << 16) | ((bArr[i2 + 1] & 255) << 24) | ((bArr[i2 + 2] & 255) << 32) | ((bArr[i2 + 3] & 255) << 40) | ((bArr[i2 + 4] & 255) << 48);
                b2 = bArr[i2 + 5];
                j = j3 | (b2 << 56);
                this.offset = (i2 + i) - this.dexBuf.baseOffset;
                return j;
            case 7:
                j3 = ((bArr[i2] & UByte.MAX_VALUE) << 8) | ((bArr[i2 + 1] & UByte.MAX_VALUE) << 16) | ((bArr[i2 + 2] & 255) << 24) | ((bArr[i2 + 3] & 255) << 32) | ((bArr[i2 + 4] & 255) << 40) | ((bArr[i2 + 5] & 255) << 48);
                b2 = bArr[i2 + 6];
                j = j3 | (b2 << 56);
                this.offset = (i2 + i) - this.dexBuf.baseOffset;
                return j;
            case 8:
                j3 = (bArr[i2] & UByte.MAX_VALUE) | ((bArr[i2 + 1] & UByte.MAX_VALUE) << 8) | ((bArr[i2 + 2] & UByte.MAX_VALUE) << 16) | ((bArr[i2 + 3] & 255) << 24) | ((bArr[i2 + 4] & 255) << 32) | ((bArr[i2 + 5] & 255) << 40) | ((bArr[i2 + 6] & 255) << 48);
                b2 = bArr[i2 + 7];
                j = j3 | (b2 << 56);
                this.offset = (i2 + i) - this.dexBuf.baseOffset;
                return j;
            default:
                throw new ExceptionWithContext("Invalid size %d for sized, right extended long at offset 0x%x", Integer.valueOf(i), Integer.valueOf(this.offset));
        }
    }

    public long readSizedLong(int i) {
        long j;
        int i2;
        int i3;
        long j2;
        long j3;
        int i4 = this.dexBuf.baseOffset + this.offset;
        byte[] bArr = this.dexBuf.buf;
        char c = '(';
        switch (i) {
            case 1:
                j = bArr[i4];
                this.offset = (i4 + i) - this.dexBuf.baseOffset;
                return j;
            case 2:
                i2 = bArr[i4] & UByte.MAX_VALUE;
                i3 = bArr[i4 + 1] << 8;
                j = i2 | i3;
                this.offset = (i4 + i) - this.dexBuf.baseOffset;
                return j;
            case 3:
                i2 = (bArr[i4] & UByte.MAX_VALUE) | ((bArr[i4 + 1] & UByte.MAX_VALUE) << 8);
                i3 = bArr[i4 + 2] << RegisterType.UNINIT_REF;
                j = i2 | i3;
                this.offset = (i4 + i) - this.dexBuf.baseOffset;
                return j;
            case 4:
                j = (bArr[i4] & UByte.MAX_VALUE) | ((bArr[i4 + 1] & UByte.MAX_VALUE) << 8) | ((bArr[i4 + 2] & UByte.MAX_VALUE) << 16) | (bArr[i4 + 3] << 24);
                this.offset = (i4 + i) - this.dexBuf.baseOffset;
                return j;
            case 5:
                j = (bArr[i4] & UByte.MAX_VALUE) | ((bArr[i4 + 1] & UByte.MAX_VALUE) << 8) | ((bArr[i4 + 2] & UByte.MAX_VALUE) << 16) | ((bArr[i4 + 3] & 255) << 24) | (bArr[i4 + 4] << 32);
                this.offset = (i4 + i) - this.dexBuf.baseOffset;
                return j;
            case 6:
                j2 = (bArr[i4] & UByte.MAX_VALUE) | ((bArr[i4 + 1] & UByte.MAX_VALUE) << 8) | ((bArr[i4 + 2] & UByte.MAX_VALUE) << 16) | ((bArr[i4 + 3] & 255) << 24) | ((bArr[i4 + 4] & 255) << 32);
                j3 = bArr[i4 + 5];
                j = j2 | (j3 << c);
                this.offset = (i4 + i) - this.dexBuf.baseOffset;
                return j;
            case 7:
                j = (bArr[i4] & UByte.MAX_VALUE) | ((bArr[i4 + 1] & UByte.MAX_VALUE) << 8) | ((bArr[i4 + 2] & UByte.MAX_VALUE) << 16) | ((bArr[i4 + 3] & 255) << 24) | ((bArr[i4 + 4] & 255) << 32) | ((bArr[i4 + 5] & 255) << 40) | (bArr[i4 + 6] << 48);
                this.offset = (i4 + i) - this.dexBuf.baseOffset;
                return j;
            case 8:
                j2 = (bArr[i4] & UByte.MAX_VALUE) | ((bArr[i4 + 1] & UByte.MAX_VALUE) << 8) | ((bArr[i4 + 2] & UByte.MAX_VALUE) << 16) | ((bArr[i4 + 3] & 255) << 24) | ((bArr[i4 + 4] & 255) << 32) | ((bArr[i4 + 5] & 255) << 40) | ((bArr[i4 + 6] & 255) << 48);
                j3 = bArr[i4 + 7];
                c = '8';
                j = j2 | (j3 << c);
                this.offset = (i4 + i) - this.dexBuf.baseOffset;
                return j;
            default:
                throw new ExceptionWithContext("Invalid size %d for sized long at offset 0x%x", Integer.valueOf(i), Integer.valueOf(this.offset));
        }
    }

    public String readString(int i) {
        int[] iArr = new int[1];
        String utf8BytesWithUtf16LengthToString = Utf8Utils.utf8BytesWithUtf16LengthToString(this.dexBuf.buf, this.dexBuf.baseOffset + this.offset, i, iArr);
        this.offset += iArr[0];
        return utf8BytesWithUtf16LengthToString;
    }

    public int peekStringLength(int i) {
        int[] iArr = new int[1];
        Utf8Utils.utf8BytesWithUtf16LengthToString(this.dexBuf.buf, this.dexBuf.baseOffset + this.offset, i, iArr);
        return iArr[0];
    }
}
