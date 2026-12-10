package com.android.apksig.internal.util;

import com.android.apksig.util.DataSink;
import com.android.apksig.util.DataSource;
import java.io.IOException;
import java.nio.ByteBuffer;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.function.ToLongFunction;

/* loaded from: classes2.dex */
public class ChainedDataSource implements DataSource {
    private final DataSource[] mSources;
    private final long mTotalSize;

    public ChainedDataSource(DataSource... sources) {
        this.mSources = sources;
        this.mTotalSize = Arrays.stream(sources).mapToLong(new ToLongFunction() { // from class: com.android.apksig.internal.util.ChainedDataSource$$ExternalSyntheticLambda0
            @Override // java.util.function.ToLongFunction
            public final long applyAsLong(Object obj) {
                long size;
                size = ((DataSource) obj).size();
                return size;
            }
        }).sum();
    }

    @Override // com.android.apksig.util.DataSource
    public long size() {
        return this.mTotalSize;
    }

    @Override // com.android.apksig.util.DataSource
    public void feed(long offset, long size, DataSink sink) throws IOException {
        DataSink dataSink;
        if (offset + size > this.mTotalSize) {
            throw new IndexOutOfBoundsException("Requested more than available");
        }
        DataSource[] dataSourceArr = this.mSources;
        int length = dataSourceArr.length;
        int i = 0;
        long j = offset;
        long j2 = size;
        while (i < length) {
            DataSource dataSource = dataSourceArr[i];
            if (j >= dataSource.size()) {
                j -= dataSource.size();
                dataSink = sink;
            } else {
                long size2 = dataSource.size() - j;
                dataSink = sink;
                if (size2 >= j2) {
                    dataSource.feed(j, j2, dataSink);
                    return;
                } else {
                    dataSource.feed(j, size2, dataSink);
                    j2 -= size2;
                    j = 0;
                }
            }
            i++;
            sink = dataSink;
        }
    }

    @Override // com.android.apksig.util.DataSource
    public ByteBuffer getByteBuffer(long offset, int size) throws IOException {
        long j = size;
        if (offset + j > this.mTotalSize) {
            throw new IndexOutOfBoundsException("Requested more than available");
        }
        Pair<Integer, Long> locateDataSource = locateDataSource(offset);
        int intValue = locateDataSource.getFirst().intValue();
        long longValue = locateDataSource.getSecond().longValue();
        if (j + longValue <= this.mSources[intValue].size()) {
            return this.mSources[intValue].getByteBuffer(longValue, size);
        }
        ByteBuffer allocate = ByteBuffer.allocate(size);
        while (intValue < this.mSources.length && allocate.hasRemaining()) {
            this.mSources[intValue].copyTo(longValue, Math.toIntExact(Math.min(this.mSources[intValue].size() - longValue, allocate.remaining())), allocate);
            intValue++;
            longValue = 0;
        }
        allocate.rewind();
        return allocate;
    }

    @Override // com.android.apksig.util.DataSource
    public void copyTo(long offset, int size, ByteBuffer dest) throws IOException {
        feed(offset, size, new ByteBufferSink(dest));
    }

    @Override // com.android.apksig.util.DataSource
    public DataSource slice(long offset, long size) {
        Pair<Integer, Long> locateDataSource = locateDataSource(offset);
        int intValue = locateDataSource.getFirst().intValue();
        long longValue = locateDataSource.getSecond().longValue();
        DataSource dataSource = this.mSources[intValue];
        if (longValue + size <= dataSource.size()) {
            return dataSource.slice(longValue, size);
        }
        ArrayList arrayList = new ArrayList();
        arrayList.add(dataSource.slice(longValue, dataSource.size() - longValue));
        Pair<Integer, Long> locateDataSource2 = locateDataSource((offset + size) - 1);
        int intValue2 = locateDataSource2.getFirst().intValue();
        long longValue2 = locateDataSource2.getSecond().longValue();
        while (true) {
            intValue++;
            DataSource[] dataSourceArr = this.mSources;
            if (intValue < intValue2) {
                arrayList.add(dataSourceArr[intValue]);
            } else {
                arrayList.add(dataSourceArr[intValue2].slice(0L, longValue2 + 1));
                return new ChainedDataSource((DataSource[]) arrayList.toArray(new DataSource[0]));
            }
        }
    }

    private Pair<Integer, Long> locateDataSource(long offset) {
        int i = 0;
        long j = offset;
        while (true) {
            DataSource[] dataSourceArr = this.mSources;
            if (i >= dataSourceArr.length) {
                throw new IndexOutOfBoundsException("Access is out of bound, offset: " + offset + ", totalSize: " + this.mTotalSize);
            }
            if (j < dataSourceArr[i].size()) {
                return Pair.m86of(Integer.valueOf(i), Long.valueOf(j));
            }
            j -= this.mSources[i].size();
            i++;
        }
    }
}
