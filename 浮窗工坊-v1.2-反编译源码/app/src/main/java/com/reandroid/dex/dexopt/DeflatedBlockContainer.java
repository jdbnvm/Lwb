package com.reandroid.dex.dexopt;

import com.reandroid.arsc.container.FixedBlockContainer;
import com.reandroid.arsc.item.BooleanReference;
import com.reandroid.arsc.item.IntegerReference;
import com.reandroid.arsc.p011io.BlockReader;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.util.zip.DataFormatException;
import java.util.zip.Deflater;
import java.util.zip.DeflaterOutputStream;
import java.util.zip.Inflater;

/* loaded from: classes2.dex */
public class DeflatedBlockContainer extends FixedBlockContainer {
    private final BooleanReference is_deflated;
    private final IntegerReference sizeCompressed;
    private final IntegerReference sizeUncompressed;

    public DeflatedBlockContainer(int i, BooleanReference booleanReference, IntegerReference integerReference, IntegerReference integerReference2) {
        super(i);
        this.is_deflated = booleanReference;
        this.sizeUncompressed = integerReference;
        this.sizeCompressed = integerReference2;
    }

    public boolean isDeflated() {
        return this.is_deflated.get();
    }

    @Override // com.reandroid.arsc.base.BlockContainer, com.reandroid.arsc.base.Block
    public int countBytes() {
        if (isDeflated()) {
            return this.sizeCompressed.get();
        }
        return super.countBytes();
    }

    private void updateDeflatedBytesCount() {
        if (isDeflated()) {
            try {
                this.sizeCompressed.set(deflate(this.sizeUncompressed).length);
            } catch (IOException e) {
                throw new RuntimeException(e);
            }
        }
    }

    @Override // com.reandroid.arsc.container.FixedBlockContainer, com.reandroid.arsc.base.BlockContainer
    protected void onRefreshed() {
        super.onRefreshed();
        updateDeflatedBytesCount();
    }

    @Override // com.reandroid.arsc.base.BlockContainer, com.reandroid.arsc.base.Block
    public void onReadBytes(BlockReader blockReader) throws IOException {
        if (isDeflated()) {
            blockReader = new BlockReader(readCompressed(blockReader, this.sizeCompressed.get(), this.sizeUncompressed.get()));
        }
        super.onReadBytes(blockReader);
    }

    @Override // com.reandroid.arsc.base.BlockContainer, com.reandroid.arsc.base.Block
    public int onWriteBytes(OutputStream outputStream) throws IOException {
        if (isDeflated()) {
            byte[] deflate = deflate(null);
            int length = deflate.length;
            outputStream.write(deflate, 0, length);
            return length;
        }
        return super.onWriteBytes(outputStream);
    }

    private byte[] deflate(IntegerReference integerReference) throws IOException {
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        DeflaterOutputStream deflaterOutputStream = new DeflaterOutputStream(byteArrayOutputStream, new Deflater(1));
        int onWriteBytes = super.onWriteBytes(deflaterOutputStream);
        if (integerReference != null) {
            integerReference.set(onWriteBytes);
        }
        deflaterOutputStream.close();
        byteArrayOutputStream.close();
        return byteArrayOutputStream.toByteArray();
    }

    /* JADX WARN: Code restructure failed: missing block: B:27:0x005e, code lost:
    
        if (r0.finished() == false) goto L25;
     */
    /* JADX WARN: Code restructure failed: missing block: B:29:0x0063, code lost:
    
        return r1;
     */
    /* JADX WARN: Code restructure failed: missing block: B:31:0x006b, code lost:
    
        throw new java.io.IOException("Inflater did not finish");
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private static byte[] readCompressed(InputStream inputStream, int i, int i2) throws IOException {
        Inflater inflater = new Inflater();
        try {
            byte[] bArr = new byte[i2];
            byte[] bArr2 = new byte[2048];
            int i3 = 0;
            int i4 = 0;
            while (!inflater.finished() && !inflater.needsDictionary() && i3 < i) {
                int read = inputStream.read(bArr2);
                if (read < 0) {
                    throw new IOException("Invalid zip data. Stream ended after $totalBytesRead bytes. Expected " + i + " bytes");
                }
                inflater.setInput(bArr2, 0, read);
                try {
                    i4 += inflater.inflate(bArr, i4, i2 - i4);
                    i3 += read;
                } catch (DataFormatException e) {
                    throw new IOException(e.getMessage());
                }
            }
            throw new IOException("Didn't read enough bytes during decompression. expected=" + i + " actual=" + i3);
        } finally {
            inflater.end();
        }
    }
}
