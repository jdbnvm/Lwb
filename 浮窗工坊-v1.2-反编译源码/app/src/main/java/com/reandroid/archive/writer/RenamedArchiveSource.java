package com.reandroid.archive.writer;

import com.reandroid.archive.RenamedInputSource;
import com.reandroid.archive.p010io.ArchiveFileEntrySource;

/* loaded from: classes2.dex */
public class RenamedArchiveSource extends ArchiveOutputSource {
    public RenamedArchiveSource(RenamedInputSource<?> renamedInputSource) {
        super(renamedInputSource);
    }

    @Override // com.reandroid.archive.writer.ArchiveOutputSource
    ArchiveFileEntrySource getArchiveSource() {
        return (ArchiveFileEntrySource) ((RenamedInputSource) getInputSource()).getParentInputSource(ArchiveFileEntrySource.class);
    }
}
