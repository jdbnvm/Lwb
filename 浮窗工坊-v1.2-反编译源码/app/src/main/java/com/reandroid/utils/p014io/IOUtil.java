package com.reandroid.utils.p014io;

import com.reandroid.common.FileChannelInputStream;
import java.io.ByteArrayOutputStream;
import java.io.Closeable;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.nio.charset.StandardCharsets;

/* loaded from: classes2.dex */
public class IOUtil {
    public static String readUtf8(File file) throws IOException {
        return new String(readFully(file), StandardCharsets.UTF_8);
    }

    public static String readUtf8(InputStream inputStream) throws IOException {
        return new String(readFully(inputStream), StandardCharsets.UTF_8);
    }

    public static void writeUtf8(String str, File file) throws IOException {
        File tmpName = file.isFile() ? FileUtil.toTmpName(file) : file;
        writeUtf8(str, FileUtil.outputStream(tmpName));
        if (tmpName.equals(file)) {
            return;
        }
        file.delete();
        tmpName.renameTo(file);
    }

    public static void writeUtf8(String str, OutputStream outputStream) throws IOException {
        byte[] bytes = str.getBytes(StandardCharsets.UTF_8);
        outputStream.write(bytes, 0, bytes.length);
        outputStream.close();
    }

    public static void write(byte[] bArr, File file) throws IOException {
        write(bArr, 0, bArr.length, file);
    }

    public static void write(byte[] bArr, int i, int i2, File file) throws IOException {
        File uniqueTmpName = FileUtil.toUniqueTmpName(file);
        OutputStream outputStream = null;
        try {
            file.delete();
            outputStream = FileUtil.outputStream(uniqueTmpName);
            outputStream.write(bArr, i, i2);
            outputStream.close();
            file.delete();
            uniqueTmpName.renameTo(file);
        } catch (IOException e) {
            closeQuietly(outputStream);
            uniqueTmpName.delete();
            throw e;
        }
    }

    public static void writeAll(InputStream inputStream, File file) throws IOException {
        FileUtil.ensureParentDirectory(file);
        File tmpName = file.isFile() ? FileUtil.toTmpName(file) : file;
        writeAll(inputStream, FileUtil.outputStream(tmpName), true);
        if (tmpName.equals(file)) {
            return;
        }
        file.delete();
        tmpName.renameTo(file);
    }

    public static void writeAll(InputStream inputStream, OutputStream outputStream) throws IOException {
        writeAll(inputStream, outputStream, true);
    }

    public static void writeAll(InputStream inputStream, OutputStream outputStream, boolean z) throws IOException {
        byte[] bArr = new byte[1024000];
        while (true) {
            int read = inputStream.read(bArr, 0, bArr.length);
            if (read < 0) {
                break;
            }
            outputStream.write(bArr, 0, read);
            int length = bArr.length;
            if (read == length && length < 10240000) {
                bArr = new byte[length + 1024000];
            }
        }
        if (z) {
            inputStream.close();
            outputStream.close();
        }
    }

    public static byte[] readFully(File file) throws IOException {
        return FileChannelInputStream.read(file, (int) file.length());
    }

    public static byte[] readFully(InputStream inputStream) throws IOException {
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        writeAll(inputStream, byteArrayOutputStream, true);
        return byteArrayOutputStream.toByteArray();
    }

    @Deprecated
    public static String shortPath(File file, int i) {
        return FileUtil.shortPath(file, i);
    }

    public static void close(Object obj) throws IOException {
        if (obj instanceof Closeable) {
            ((Closeable) obj).close();
        }
    }

    public static void closeQuietly(Object obj) {
        if (obj instanceof Closeable) {
            try {
                ((Closeable) obj).close();
            } catch (Throwable unused) {
            }
        }
    }
}
