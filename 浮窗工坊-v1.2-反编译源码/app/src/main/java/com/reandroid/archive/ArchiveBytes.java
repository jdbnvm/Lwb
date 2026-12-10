package com.reandroid.archive;

import com.reandroid.archive.p010io.ArchiveByteEntrySource;
import com.reandroid.archive.p010io.ZipByteInput;
import com.reandroid.utils.p014io.IOUtil;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;

/* loaded from: classes2.dex */
public class ArchiveBytes extends Archive<ZipByteInput> {
    public ArchiveBytes(ZipByteInput zipByteInput) throws IOException {
        super(zipByteInput);
    }

    public ArchiveBytes(byte[] bArr) throws IOException {
        super(new ZipByteInput(bArr));
    }

    public ArchiveBytes(InputStream inputStream) throws IOException {
        this(IOUtil.readFully(inputStream));
    }

    @Override // com.reandroid.archive.Archive
    InputSource createInputSource(ArchiveEntry archiveEntry) {
        return new ArchiveByteEntrySource(getZipInput(), archiveEntry);
    }

    @Override // com.reandroid.archive.Archive
    void extractStored(File file, ArchiveEntry archiveEntry) throws IOException {
        IOUtil.writeAll(getZipInput().getInputStream(archiveEntry.getFileOffset(), archiveEntry.getDataSize()), file);
    }
}
