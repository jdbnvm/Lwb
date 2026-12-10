package com.reandroid.archive.writer;

import com.reandroid.archive.InputSource;
import com.reandroid.archive.p010io.ZipByteOutput;
import com.reandroid.archive.p010io.ZipStreamOutput;
import java.io.IOException;

/* loaded from: classes2.dex */
class StreamOutputSource extends OutputSource {
    StreamOutputSource(InputSource inputSource) {
        super(inputSource);
    }

    void writeApk(ZipStreamOutput zipStreamOutput, ZipAligner zipAligner) throws IOException {
        ZipByteOutput zipByteOutput = new ZipByteOutput();
        writeBuffer(zipByteOutput);
        zipByteOutput.close();
        writeLFH(zipStreamOutput, zipAligner);
        getLocalFileHeader().setFileOffset(zipStreamOutput.position());
        zipStreamOutput.write(zipByteOutput.toByteArray());
        writeDD(zipStreamOutput);
    }
}
