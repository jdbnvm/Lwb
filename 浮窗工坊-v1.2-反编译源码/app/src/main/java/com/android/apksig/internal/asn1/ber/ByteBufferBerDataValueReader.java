package com.android.apksig.internal.asn1.ber;

import java.nio.ByteBuffer;
import kotlin.UByte;
import kotlin.jvm.internal.ByteCompanionObject;

/* loaded from: classes2.dex */
public class ByteBufferBerDataValueReader implements BerDataValueReader {
    private final ByteBuffer mBuf;

    private int readShortFormLength(int firstLengthByte) {
        return firstLengthByte & 127;
    }

    public ByteBufferBerDataValueReader(ByteBuffer buf) {
        if (buf == null) {
            throw new NullPointerException("buf == null");
        }
        this.mBuf = buf;
    }

    @Override // com.android.apksig.internal.asn1.ber.BerDataValueReader
    public BerDataValue readDataValue() throws BerDataValueFormatException {
        int position;
        int skipPrimitiveIndefiniteLengthContents;
        int position2 = this.mBuf.position();
        if (!this.mBuf.hasRemaining()) {
            return null;
        }
        byte b = this.mBuf.get();
        int readTagNumber = readTagNumber(b);
        boolean isConstructed = BerEncoding.isConstructed(b);
        if (!this.mBuf.hasRemaining()) {
            throw new BerDataValueFormatException("Missing length");
        }
        byte b2 = this.mBuf.get();
        int i = b2 & UByte.MAX_VALUE;
        if ((b2 & ByteCompanionObject.MIN_VALUE) == 0) {
            skipPrimitiveIndefiniteLengthContents = readShortFormLength(i);
            position = this.mBuf.position() - position2;
            skipDefiniteLengthContents(skipPrimitiveIndefiniteLengthContents);
        } else if (i != 128) {
            skipPrimitiveIndefiniteLengthContents = readLongFormLength(i);
            position = this.mBuf.position() - position2;
            skipDefiniteLengthContents(skipPrimitiveIndefiniteLengthContents);
        } else {
            position = this.mBuf.position() - position2;
            if (isConstructed) {
                skipPrimitiveIndefiniteLengthContents = skipConstructedIndefiniteLengthContents();
            } else {
                skipPrimitiveIndefiniteLengthContents = skipPrimitiveIndefiniteLengthContents();
            }
        }
        int position3 = this.mBuf.position();
        this.mBuf.position(position2);
        int limit = this.mBuf.limit();
        this.mBuf.limit(position3);
        ByteBuffer slice = this.mBuf.slice();
        ByteBuffer byteBuffer = this.mBuf;
        byteBuffer.position(byteBuffer.limit());
        this.mBuf.limit(limit);
        slice.position(position);
        slice.limit(position + skipPrimitiveIndefiniteLengthContents);
        ByteBuffer slice2 = slice.slice();
        slice.clear();
        return new BerDataValue(slice, slice2, BerEncoding.getTagClass(b), isConstructed, readTagNumber);
    }

    private int readTagNumber(byte firstIdentifierByte) throws BerDataValueFormatException {
        int tagNumber = BerEncoding.getTagNumber(firstIdentifierByte);
        return tagNumber == 31 ? readHighTagNumber() : tagNumber;
    }

    private int readHighTagNumber() throws BerDataValueFormatException {
        int i = 0;
        while (this.mBuf.hasRemaining()) {
            byte b = this.mBuf.get();
            if (i > 16777215) {
                throw new BerDataValueFormatException("Tag number too large");
            }
            i = (i << 7) | (b & ByteCompanionObject.MAX_VALUE);
            if ((b & ByteCompanionObject.MIN_VALUE) == 0) {
                return i;
            }
        }
        throw new BerDataValueFormatException("Truncated tag number");
    }

    private int readLongFormLength(int firstLengthByte) throws BerDataValueFormatException {
        int i = firstLengthByte & 127;
        if (i > 4) {
            throw new BerDataValueFormatException("Length too large: " + i + " bytes");
        }
        int i2 = 0;
        for (int i3 = 0; i3 < i; i3++) {
            if (!this.mBuf.hasRemaining()) {
                throw new BerDataValueFormatException("Truncated length");
            }
            byte b = this.mBuf.get();
            if (i2 > 8388607) {
                throw new BerDataValueFormatException("Length too large");
            }
            i2 = (i2 << 8) | (b & UByte.MAX_VALUE);
        }
        return i2;
    }

    private void skipDefiniteLengthContents(int contentsLength) throws BerDataValueFormatException {
        if (this.mBuf.remaining() < contentsLength) {
            throw new BerDataValueFormatException("Truncated contents. Need: " + contentsLength + " bytes, available: " + this.mBuf.remaining());
        }
        ByteBuffer byteBuffer = this.mBuf;
        byteBuffer.position(byteBuffer.position() + contentsLength);
    }

    private int skipPrimitiveIndefiniteLengthContents() throws BerDataValueFormatException {
        int i = 0;
        boolean z = false;
        while (this.mBuf.hasRemaining()) {
            byte b = this.mBuf.get();
            int i2 = i + 1;
            if (i2 < 0) {
                throw new BerDataValueFormatException("Indefinite-length contents too long");
            }
            if (b != 0) {
                z = false;
            } else {
                if (z) {
                    return i - 1;
                }
                z = true;
            }
            i = i2;
        }
        throw new BerDataValueFormatException("Truncated indefinite-length contents: " + i + " bytes read");
    }

    private int skipConstructedIndefiniteLengthContents() throws BerDataValueFormatException {
        int position = this.mBuf.position();
        while (this.mBuf.hasRemaining()) {
            if (this.mBuf.remaining() > 1) {
                ByteBuffer byteBuffer = this.mBuf;
                if (byteBuffer.getShort(byteBuffer.position()) == 0) {
                    int position2 = this.mBuf.position() - position;
                    ByteBuffer byteBuffer2 = this.mBuf;
                    byteBuffer2.position(byteBuffer2.position() + 2);
                    return position2;
                }
            }
            readDataValue();
        }
        throw new BerDataValueFormatException("Truncated indefinite-length contents: " + (this.mBuf.position() - position) + " bytes read");
    }
}
