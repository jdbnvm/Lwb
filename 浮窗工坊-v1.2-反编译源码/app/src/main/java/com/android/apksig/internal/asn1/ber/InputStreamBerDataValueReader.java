package com.android.apksig.internal.asn1.ber;

import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.nio.ByteBuffer;

/* loaded from: classes2.dex */
public class InputStreamBerDataValueReader implements BerDataValueReader {
    private final InputStream mIn;

    private static int readShortFormLength(int firstLengthByte) {
        return firstLengthByte & 127;
    }

    public InputStreamBerDataValueReader(InputStream in) {
        if (in == null) {
            throw new NullPointerException("in == null");
        }
        this.mIn = in;
    }

    @Override // com.android.apksig.internal.asn1.ber.BerDataValueReader
    public BerDataValue readDataValue() throws BerDataValueFormatException {
        return readDataValue(this.mIn);
    }

    private static BerDataValue readDataValue(InputStream input) throws BerDataValueFormatException {
        int readByteCount;
        int skipPrimitiveIndefiniteLengthContents;
        RecordingInputStream recordingInputStream = new RecordingInputStream(input);
        try {
            int read = recordingInputStream.read();
            if (read == -1) {
                return null;
            }
            int readTagNumber = readTagNumber(recordingInputStream, read);
            int read2 = recordingInputStream.read();
            if (read2 == -1) {
                throw new BerDataValueFormatException("Missing length");
            }
            byte b = (byte) read;
            boolean isConstructed = BerEncoding.isConstructed(b);
            if ((read2 & 128) == 0) {
                skipPrimitiveIndefiniteLengthContents = readShortFormLength(read2);
                readByteCount = recordingInputStream.getReadByteCount();
                skipDefiniteLengthContents(recordingInputStream, skipPrimitiveIndefiniteLengthContents);
            } else if ((read2 & 255) != 128) {
                skipPrimitiveIndefiniteLengthContents = readLongFormLength(recordingInputStream, read2);
                readByteCount = recordingInputStream.getReadByteCount();
                skipDefiniteLengthContents(recordingInputStream, skipPrimitiveIndefiniteLengthContents);
            } else {
                readByteCount = recordingInputStream.getReadByteCount();
                if (isConstructed) {
                    skipPrimitiveIndefiniteLengthContents = skipConstructedIndefiniteLengthContents(recordingInputStream);
                } else {
                    skipPrimitiveIndefiniteLengthContents = skipPrimitiveIndefiniteLengthContents(recordingInputStream);
                }
            }
            byte[] readBytes = recordingInputStream.getReadBytes();
            return new BerDataValue(ByteBuffer.wrap(readBytes), ByteBuffer.wrap(readBytes, readByteCount, skipPrimitiveIndefiniteLengthContents), BerEncoding.getTagClass(b), isConstructed, readTagNumber);
        } catch (IOException e) {
            throw new BerDataValueFormatException("Failed to read data value", e);
        }
    }

    private static int readTagNumber(InputStream in, int firstIdentifierByte) throws IOException, BerDataValueFormatException {
        int tagNumber = BerEncoding.getTagNumber((byte) firstIdentifierByte);
        return tagNumber == 31 ? readHighTagNumber(in) : tagNumber;
    }

    private static int readHighTagNumber(InputStream in) throws IOException, BerDataValueFormatException {
        int read;
        int i = 0;
        do {
            read = in.read();
            if (read == -1) {
                throw new BerDataValueFormatException("Truncated tag number");
            }
            if (i > 16777215) {
                throw new BerDataValueFormatException("Tag number too large");
            }
            i = (i << 7) | (read & 127);
        } while ((read & 128) != 0);
        return i;
    }

    private static int readLongFormLength(InputStream in, int firstLengthByte) throws IOException, BerDataValueFormatException {
        int i = firstLengthByte & 127;
        if (i > 4) {
            throw new BerDataValueFormatException("Length too large: " + i + " bytes");
        }
        int i2 = 0;
        for (int i3 = 0; i3 < i; i3++) {
            int read = in.read();
            if (read == -1) {
                throw new BerDataValueFormatException("Truncated length");
            }
            if (i2 > 8388607) {
                throw new BerDataValueFormatException("Length too large");
            }
            i2 = (i2 << 8) | (read & 255);
        }
        return i2;
    }

    private static void skipDefiniteLengthContents(InputStream in, int len) throws IOException, BerDataValueFormatException {
        long j = 0;
        while (len > 0) {
            int skip = (int) in.skip(len);
            if (skip <= 0) {
                throw new BerDataValueFormatException("Truncated definite-length contents: " + j + " bytes read, " + len + " missing");
            }
            len -= skip;
            j += skip;
        }
    }

    private static int skipPrimitiveIndefiniteLengthContents(InputStream in) throws IOException, BerDataValueFormatException {
        int i = 0;
        boolean z = false;
        while (true) {
            int read = in.read();
            if (read == -1) {
                throw new BerDataValueFormatException("Truncated indefinite-length contents: " + i + " bytes read");
            }
            int i2 = i + 1;
            if (i2 < 0) {
                throw new BerDataValueFormatException("Indefinite-length contents too long");
            }
            if (read != 0) {
                z = false;
            } else {
                if (z) {
                    return i - 1;
                }
                z = true;
            }
            i = i2;
        }
    }

    private static int skipConstructedIndefiniteLengthContents(RecordingInputStream in) throws BerDataValueFormatException {
        int readByteCount = in.getReadByteCount();
        while (true) {
            BerDataValue readDataValue = readDataValue(in);
            if (readDataValue == null) {
                throw new BerDataValueFormatException("Truncated indefinite-length contents: " + (in.getReadByteCount() - readByteCount) + " bytes read");
            }
            if (in.getReadByteCount() <= 0) {
                throw new BerDataValueFormatException("Indefinite-length contents too long");
            }
            ByteBuffer encoded = readDataValue.getEncoded();
            if (encoded.remaining() == 2 && encoded.get(0) == 0 && encoded.get(1) == 0) {
                return (in.getReadByteCount() - readByteCount) - 2;
            }
        }
    }

    private static class RecordingInputStream extends InputStream {
        private final ByteArrayOutputStream mBuf;
        private final InputStream mIn;

        @Override // java.io.InputStream
        public boolean markSupported() {
            return false;
        }

        private RecordingInputStream(InputStream in) {
            this.mIn = in;
            this.mBuf = new ByteArrayOutputStream();
        }

        public byte[] getReadBytes() {
            return this.mBuf.toByteArray();
        }

        public int getReadByteCount() {
            return this.mBuf.size();
        }

        @Override // java.io.InputStream
        public int read() throws IOException {
            int read = this.mIn.read();
            if (read != -1) {
                this.mBuf.write(read);
            }
            return read;
        }

        @Override // java.io.InputStream
        public int read(byte[] b) throws IOException {
            int read = this.mIn.read(b);
            if (read > 0) {
                this.mBuf.write(b, 0, read);
            }
            return read;
        }

        @Override // java.io.InputStream
        public int read(byte[] b, int off, int len) throws IOException {
            int read = this.mIn.read(b, off, len);
            if (read > 0) {
                this.mBuf.write(b, off, read);
            }
            return read;
        }

        @Override // java.io.InputStream
        public long skip(long n) throws IOException {
            InputStream inputStream = this.mIn;
            if (n <= 0) {
                return inputStream.skip(n);
            }
            byte[] bArr = new byte[4096];
            int read = inputStream.read(bArr, 0, (int) Math.min(4096L, n));
            if (read > 0) {
                this.mBuf.write(bArr, 0, read);
            }
            if (read < 0) {
                return 0L;
            }
            return read;
        }

        @Override // java.io.InputStream
        public int available() throws IOException {
            return super.available();
        }

        @Override // java.io.InputStream, java.io.Closeable, java.lang.AutoCloseable
        public void close() throws IOException {
            super.close();
        }

        @Override // java.io.InputStream
        public synchronized void mark(int readlimit) {
        }

        @Override // java.io.InputStream
        public synchronized void reset() throws IOException {
            throw new IOException("mark/reset not supported");
        }
    }
}
