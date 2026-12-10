package com.android.apksig.internal.zip;

import java.nio.ByteBuffer;
import java.nio.ByteOrder;

/* loaded from: classes2.dex */
public class EocdRecord {
    private static final int CD_OFFSET_OFFSET = 16;
    private static final int CD_RECORD_COUNT_ON_DISK_OFFSET = 8;
    private static final int CD_RECORD_COUNT_TOTAL_OFFSET = 10;
    private static final int CD_SIZE_OFFSET = 12;

    public static ByteBuffer createWithModifiedCentralDirectoryInfo(ByteBuffer original, int centralDirectoryRecordCount, long centralDirectorySizeBytes, long centralDirectoryOffset) {
        ByteBuffer allocate = ByteBuffer.allocate(original.remaining());
        allocate.order(ByteOrder.LITTLE_ENDIAN);
        allocate.put(original.slice());
        allocate.flip();
        ZipUtils.setUnsignedInt16(allocate, 8, centralDirectoryRecordCount);
        ZipUtils.setUnsignedInt16(allocate, 10, centralDirectoryRecordCount);
        ZipUtils.setUnsignedInt32(allocate, 12, centralDirectorySizeBytes);
        ZipUtils.setUnsignedInt32(allocate, 16, centralDirectoryOffset);
        return allocate;
    }

    public static ByteBuffer createWithPaddedComment(ByteBuffer original, int padding) {
        ByteBuffer allocate = ByteBuffer.allocate(original.remaining() + padding);
        allocate.order(ByteOrder.LITTLE_ENDIAN);
        allocate.put(original.slice());
        allocate.rewind();
        ZipUtils.updateZipEocdCommentLen(allocate);
        return allocate;
    }
}
