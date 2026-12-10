package com.reandroid.archive.model;

import com.reandroid.archive.ArchiveEntry;
import com.reandroid.archive.ArchiveException;
import com.reandroid.archive.block.ApkSignatureBlock;
import com.reandroid.archive.block.CentralEntryHeader;
import com.reandroid.archive.block.DataDescriptor;
import com.reandroid.archive.block.EndRecord;
import com.reandroid.archive.block.LocalFileHeader;
import com.reandroid.archive.block.SignatureFooter;
import com.reandroid.archive.p010io.ZipInput;
import com.reandroid.arsc.p011io.BlockReader;
import java.io.IOException;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.List;

/* loaded from: classes2.dex */
public class LocalFileDirectory {
    private ApkSignatureBlock apkSignatureBlock;
    private final CentralFileDirectory centralFileDirectory;
    private final List<LocalFileHeader> headerList;

    public LocalFileDirectory(CentralFileDirectory centralFileDirectory) {
        this.centralFileDirectory = centralFileDirectory;
        this.headerList = new ArrayList(centralFileDirectory.count() + 2);
    }

    public void visit(ZipInput zipInput) throws IOException {
        visitLocalFile(zipInput);
        visitApkSigBlock(zipInput);
    }

    private void visitLocalFile(ZipInput zipInput) throws IOException {
        List<LocalFileHeader> headerList = getHeaderList();
        CentralFileDirectory centralFileDirectory = getCentralFileDirectory();
        InputStream inputStream = zipInput.getInputStream(0L, zipInput.getLength());
        int i = 0;
        for (CentralEntryHeader centralEntryHeader : centralFileDirectory.getHeaderList()) {
            long localRelativeOffset = centralEntryHeader.getLocalRelativeOffset();
            inputStream.reset();
            long skip = inputStream.skip(localRelativeOffset);
            LocalFileHeader read = LocalFileHeader.read(inputStream);
            if (read == null) {
                throw new ArchiveException("Error reading LFH at " + skip + ", for CEH = " + centralEntryHeader.getFileName());
            }
            centralEntryHeader.setFileOffset(skip + read.countBytes());
            read.setCentralEntryHeader(centralEntryHeader);
            inputStream.skip(read.getDataSize());
            read.updateDataDescriptor();
            DataDescriptor dataDescriptor = read.getDataDescriptor();
            if (dataDescriptor != null && dataDescriptor.readBytes(inputStream) != dataDescriptor.countBytes()) {
                read.setHasDataDescriptor(false);
            }
            read.setIndex(i);
            headerList.add(read);
            i++;
        }
    }

    private void visitApkSigBlock(ZipInput zipInput) throws IOException {
        CentralFileDirectory centralFileDirectory = getCentralFileDirectory();
        SignatureFooter signatureFooter = centralFileDirectory.getSignatureFooter();
        if (signatureFooter == null || !signatureFooter.isValid()) {
            return;
        }
        EndRecord endRecord = centralFileDirectory.getEndRecord();
        long signatureSize = signatureFooter.getSignatureSize() + 8;
        long offsetOfCentralDirectory = endRecord.getOffsetOfCentralDirectory() - signatureSize;
        ApkSignatureBlock apkSignatureBlock = new ApkSignatureBlock(signatureFooter);
        apkSignatureBlock.readBytes(new BlockReader(zipInput.getInputStream(offsetOfCentralDirectory, signatureSize)));
        this.apkSignatureBlock = apkSignatureBlock;
    }

    public ApkSignatureBlock getApkSigBlock() {
        return this.apkSignatureBlock;
    }

    public CentralFileDirectory getCentralFileDirectory() {
        return this.centralFileDirectory;
    }

    public List<LocalFileHeader> getHeaderList() {
        return this.headerList;
    }

    public ArchiveEntry[] buildArchiveEntryList() {
        List<LocalFileHeader> headerList = getHeaderList();
        int size = headerList.size();
        ArchiveEntry[] archiveEntryArr = new ArchiveEntry[size];
        for (int i = 0; i < size; i++) {
            LocalFileHeader localFileHeader = headerList.get(i);
            if (localFileHeader.getCentralEntryHeader() != null) {
                archiveEntryArr[i] = new ArchiveEntry(localFileHeader);
            }
        }
        return archiveEntryArr;
    }
}
