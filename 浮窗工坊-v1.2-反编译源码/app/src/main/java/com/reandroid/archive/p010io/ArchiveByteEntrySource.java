package com.reandroid.archive.p010io;

import com.reandroid.archive.ArchiveEntry;

/* loaded from: classes2.dex */
public class ArchiveByteEntrySource extends ArchiveEntrySource<ZipByteInput> {
    public ArchiveByteEntrySource(ZipByteInput zipByteInput, ArchiveEntry archiveEntry) {
        super(zipByteInput, archiveEntry);
        setSort(archiveEntry.getIndex());
    }
}
