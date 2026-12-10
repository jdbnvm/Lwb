package com.reandroid.archive;

import com.reandroid.archive.p010io.ArchiveFileEntrySource;
import com.reandroid.archive.p010io.ZipFileInput;
import com.reandroid.utils.p014io.FileUtil;
import java.io.File;
import java.io.IOException;
import java.nio.channels.FileChannel;

/* loaded from: classes2.dex */
public class ArchiveFile extends Archive<ZipFileInput> {
    public ArchiveFile(ZipFileInput zipFileInput) throws IOException {
        super(zipFileInput);
    }

    public ArchiveFile(File file) throws IOException {
        this(new ZipFileInput(file));
    }

    @Override // com.reandroid.archive.Archive
    InputSource createInputSource(ArchiveEntry archiveEntry) {
        return new ArchiveFileEntrySource(getZipInput(), archiveEntry);
    }

    @Override // com.reandroid.archive.Archive
    void extractStored(File file, ArchiveEntry archiveEntry) throws IOException {
        FileChannel openWriteChannel = FileUtil.openWriteChannel(file);
        FileChannel fileChannel = getZipInput().getFileChannel();
        fileChannel.position(archiveEntry.getFileOffset());
        long dataSize = archiveEntry.getDataSize();
        long j = 0;
        while (dataSize > 0) {
            long transferFrom = openWriteChannel.transferFrom(fileChannel, j, dataSize);
            j += transferFrom;
            dataSize -= transferFrom;
        }
        openWriteChannel.close();
    }
}
