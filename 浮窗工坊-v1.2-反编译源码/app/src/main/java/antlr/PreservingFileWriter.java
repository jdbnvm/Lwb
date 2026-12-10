package antlr;

import java.io.BufferedReader;
import java.io.BufferedWriter;
import java.io.File;
import java.io.FileReader;
import java.io.FileWriter;
import java.io.IOException;

/* loaded from: classes2.dex */
public class PreservingFileWriter extends FileWriter {
    protected File target_file;
    protected File tmp_file;

    public PreservingFileWriter(String str) throws IOException {
        super(new StringBuffer().append(str).append(".antlr.tmp").toString());
        File file = new File(str);
        this.target_file = file;
        String parent = file.getParent();
        if (parent != null) {
            File file2 = new File(parent);
            if (!file2.exists()) {
                throw new IOException(new StringBuffer("destination directory of '").append(str).append("' doesn't exist").toString());
            }
            if (!file2.canWrite()) {
                throw new IOException(new StringBuffer("destination directory of '").append(str).append("' isn't writeable").toString());
            }
        }
        if (this.target_file.exists() && !this.target_file.canWrite()) {
            throw new IOException(new StringBuffer("cannot write to '").append(str).append("'").toString());
        }
        this.tmp_file = new File(new StringBuffer().append(str).append(".antlr.tmp").toString());
    }

    /* JADX WARN: Removed duplicated region for block: B:43:0x00bd  */
    /* JADX WARN: Removed duplicated region for block: B:48:? A[SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:49:0x00b6 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:53:0x00b1 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    @Override // java.io.OutputStreamWriter, java.io.Writer, java.io.Closeable, java.lang.AutoCloseable
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public void close() throws IOException {
        BufferedWriter bufferedWriter;
        BufferedReader bufferedReader;
        File file;
        try {
            super.close();
            char[] cArr = new char[1024];
            if (this.target_file.length() == this.tmp_file.length()) {
                char[] cArr2 = new char[1024];
                bufferedReader = new BufferedReader(new FileReader(this.tmp_file));
                try {
                    BufferedReader bufferedReader2 = new BufferedReader(new FileReader(this.target_file));
                    boolean z = true;
                    while (true) {
                        if (!z) {
                            break;
                        }
                        int read = bufferedReader.read(cArr, 0, 1024);
                        if (read == bufferedReader2.read(cArr2, 0, 1024)) {
                            if (read == -1) {
                                break;
                            }
                            int i = 0;
                            while (true) {
                                if (i >= read) {
                                    break;
                                }
                                if (cArr[i] != cArr2[i]) {
                                    z = false;
                                    break;
                                }
                                i++;
                            }
                        } else {
                            z = false;
                            break;
                        }
                    }
                    bufferedReader.close();
                    bufferedReader2.close();
                    if (z) {
                        File file2 = this.tmp_file;
                        if (file2 == null || !file2.exists()) {
                            return;
                        }
                        this.tmp_file.delete();
                        this.tmp_file = null;
                        return;
                    }
                } catch (Throwable th) {
                    th = th;
                    bufferedWriter = null;
                    if (bufferedReader != null) {
                    }
                    if (bufferedWriter != null) {
                    }
                    file = this.tmp_file;
                    if (file != null) {
                    }
                }
            }
            bufferedReader = new BufferedReader(new FileReader(this.tmp_file));
            bufferedWriter = new BufferedWriter(new FileWriter(this.target_file));
            while (true) {
                try {
                    int read2 = bufferedReader.read(cArr, 0, 1024);
                    if (read2 == -1) {
                        try {
                            break;
                        } catch (IOException unused) {
                        }
                    } else {
                        bufferedWriter.write(cArr, 0, read2);
                    }
                } catch (Throwable th2) {
                    th = th2;
                    if (bufferedReader != null) {
                        try {
                            bufferedReader.close();
                        } catch (IOException unused2) {
                        }
                    }
                    if (bufferedWriter != null) {
                        try {
                            bufferedWriter.close();
                        } catch (IOException unused3) {
                        }
                    }
                    file = this.tmp_file;
                    if (file != null) {
                        throw th;
                    }
                    if (!file.exists()) {
                        throw th;
                    }
                    this.tmp_file.delete();
                    this.tmp_file = null;
                    throw th;
                }
            }
            bufferedReader.close();
            try {
                bufferedWriter.close();
            } catch (IOException unused4) {
            }
            File file3 = this.tmp_file;
            if (file3 == null || !file3.exists()) {
                return;
            }
            this.tmp_file.delete();
            this.tmp_file = null;
        } catch (Throwable th3) {
            th = th3;
            bufferedWriter = null;
            bufferedReader = null;
        }
    }
}
