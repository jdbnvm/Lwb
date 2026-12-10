package com.android.apksig;

import androidx.collection.SieveCacheKt;
import com.android.apksig.ApkSigner;
import com.android.apksig.ApkSignerEngine;
import com.android.apksig.DefaultApkSignerEngine;
import com.android.apksig.Hints;
import com.android.apksig.KeyConfig;
import com.android.apksig.apk.ApkFormatException;
import com.android.apksig.apk.ApkSigningBlockNotFoundException;
import com.android.apksig.apk.ApkUtils;
import com.android.apksig.apk.MinSdkVersionException;
import com.android.apksig.internal.util.ByteBufferDataSource;
import com.android.apksig.internal.zip.CentralDirectoryRecord;
import com.android.apksig.internal.zip.EocdRecord;
import com.android.apksig.internal.zip.LocalFileRecord;
import com.android.apksig.internal.zip.ZipUtils;
import com.android.apksig.util.DataSink;
import com.android.apksig.util.DataSinks;
import com.android.apksig.util.DataSource;
import com.android.apksig.util.DataSources;
import com.android.apksig.util.ReadableDataSink;
import com.android.apksig.zip.ZipFormatException;
import java.io.File;
import java.io.IOException;
import java.io.RandomAccessFile;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.security.InvalidKeyException;
import java.security.NoSuchAlgorithmException;
import java.security.PrivateKey;
import java.security.SignatureException;
import java.security.cert.X509Certificate;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.function.Function;

/* loaded from: classes2.dex */
public class ApkSigner {
    private static final short ALIGNMENT_ZIP_EXTRA_DATA_FIELD_HEADER_ID = -9931;
    private static final short ALIGNMENT_ZIP_EXTRA_DATA_FIELD_MIN_SIZE_BYTES = 6;
    private static final short ANDROID_FILE_ALIGNMENT_BYTES = 4096;
    private static final String ANDROID_MANIFEST_ZIP_ENTRY_NAME = "AndroidManifest.xml";
    private final boolean mAlignFileSize;
    private final boolean mAlignmentPreserved;
    private final String mCreatedBy;
    private final boolean mDebuggableApkPermitted;
    private final boolean mForceSourceStampOverwrite;
    private final DataSource mInputApkDataSource;
    private final File mInputApkFile;
    private final int mLibraryPageAlignmentBytes;
    private final Integer mMinSdkVersion;
    private final boolean mOtherSignersSignaturesPreserved;
    private final DataSink mOutputApkDataSink;
    private final DataSource mOutputApkDataSource;
    private final File mOutputApkFile;
    private final File mOutputV4File;
    private final int mRotationMinSdkVersion;
    private final boolean mRotationTargetsDevRelease;
    private final List<SignerConfig> mSignerConfigs;
    private final ApkSignerEngine mSignerEngine;
    private final SigningCertificateLineage mSigningCertificateLineage;
    private final SignerConfig mSourceStampSignerConfig;
    private final SigningCertificateLineage mSourceStampSigningCertificateLineage;
    private final boolean mSourceStampTimestampEnabled;
    private final boolean mV1SigningEnabled;
    private final boolean mV2SigningEnabled;
    private final boolean mV3SigningEnabled;
    private final boolean mV4ErrorReportingEnabled;
    private final boolean mV4SigningEnabled;
    private final boolean mVerityEnabled;

    /* synthetic */ ApkSigner(List list, SignerConfig signerConfig, SigningCertificateLineage signingCertificateLineage, boolean z, boolean z2, Integer num, int i, boolean z3, boolean z4, boolean z5, boolean z6, boolean z7, boolean z8, boolean z9, boolean z10, boolean z11, boolean z12, boolean z13, int i2, String str, ApkSignerEngine apkSignerEngine, File file, DataSource dataSource, File file2, DataSink dataSink, DataSource dataSource2, File file3, SigningCertificateLineage signingCertificateLineage2, C08571 c08571) {
        this(list, signerConfig, signingCertificateLineage, z, z2, num, i, z3, z4, z5, z6, z7, z8, z9, z10, z11, z12, z13, i2, str, apkSignerEngine, file, dataSource, file2, dataSink, dataSource2, file3, signingCertificateLineage2);
    }

    private ApkSigner(List<SignerConfig> signerConfigs, SignerConfig sourceStampSignerConfig, SigningCertificateLineage sourceStampSigningCertificateLineage, boolean forceSourceStampOverwrite, boolean sourceStampTimestampEnabled, Integer minSdkVersion, int rotationMinSdkVersion, boolean rotationTargetsDevRelease, boolean v1SigningEnabled, boolean v2SigningEnabled, boolean v3SigningEnabled, boolean v4SigningEnabled, boolean alignFileSize, boolean verityEnabled, boolean v4ErrorReportingEnabled, boolean debuggableApkPermitted, boolean otherSignersSignaturesPreserved, boolean alignmentPreserved, int libraryPageAlignmentBytes, String createdBy, ApkSignerEngine signerEngine, File inputApkFile, DataSource inputApkDataSource, File outputApkFile, DataSink outputApkDataSink, DataSource outputApkDataSource, File outputV4File, SigningCertificateLineage signingCertificateLineage) {
        this.mSignerConfigs = signerConfigs;
        this.mSourceStampSignerConfig = sourceStampSignerConfig;
        this.mSourceStampSigningCertificateLineage = sourceStampSigningCertificateLineage;
        this.mForceSourceStampOverwrite = forceSourceStampOverwrite;
        this.mSourceStampTimestampEnabled = sourceStampTimestampEnabled;
        this.mMinSdkVersion = minSdkVersion;
        this.mRotationMinSdkVersion = rotationMinSdkVersion;
        this.mRotationTargetsDevRelease = rotationTargetsDevRelease;
        this.mV1SigningEnabled = v1SigningEnabled;
        this.mV2SigningEnabled = v2SigningEnabled;
        this.mV3SigningEnabled = v3SigningEnabled;
        this.mV4SigningEnabled = v4SigningEnabled;
        this.mAlignFileSize = alignFileSize;
        this.mVerityEnabled = verityEnabled;
        this.mV4ErrorReportingEnabled = v4ErrorReportingEnabled;
        this.mDebuggableApkPermitted = debuggableApkPermitted;
        this.mOtherSignersSignaturesPreserved = otherSignersSignaturesPreserved;
        this.mAlignmentPreserved = alignmentPreserved;
        this.mLibraryPageAlignmentBytes = libraryPageAlignmentBytes;
        this.mCreatedBy = createdBy;
        this.mSignerEngine = signerEngine;
        this.mInputApkFile = inputApkFile;
        this.mInputApkDataSource = inputApkDataSource;
        this.mOutputApkFile = outputApkFile;
        this.mOutputApkDataSink = outputApkDataSink;
        this.mOutputApkDataSource = outputApkDataSource;
        this.mOutputV4File = outputV4File;
        this.mSigningCertificateLineage = signingCertificateLineage;
    }

    public void sign() throws IOException, ApkFormatException, NoSuchAlgorithmException, InvalidKeyException, SignatureException, IllegalStateException {
        RandomAccessFile randomAccessFile;
        DataSource asDataSource;
        DataSource asDataSource2;
        RandomAccessFile randomAccessFile2 = null;
        try {
            DataSource dataSource = this.mInputApkDataSource;
            if (dataSource != null) {
                asDataSource = dataSource;
                randomAccessFile = null;
            } else if (this.mInputApkFile != null) {
                randomAccessFile = new RandomAccessFile(this.mInputApkFile, "r");
                try {
                    asDataSource = DataSources.asDataSource(randomAccessFile);
                } catch (Throwable th) {
                    th = th;
                    randomAccessFile2 = randomAccessFile;
                    if (randomAccessFile2 != null) {
                        randomAccessFile2.close();
                    }
                    throw th;
                }
            } else {
                throw new IllegalStateException("Input APK not specified");
            }
            try {
                DataSink dataSink = this.mOutputApkDataSink;
                if (dataSink != null) {
                    asDataSource2 = this.mOutputApkDataSource;
                } else if (this.mOutputApkFile != null) {
                    RandomAccessFile randomAccessFile3 = new RandomAccessFile(this.mOutputApkFile, "rw");
                    try {
                        randomAccessFile3.setLength(0L);
                        DataSink asDataSink = DataSinks.asDataSink(randomAccessFile3);
                        asDataSource2 = DataSources.asDataSource(randomAccessFile3);
                        dataSink = asDataSink;
                        randomAccessFile2 = randomAccessFile3;
                    } catch (Throwable th2) {
                        th = th2;
                        randomAccessFile2 = randomAccessFile3;
                        if (randomAccessFile2 != null) {
                            randomAccessFile2.close();
                        }
                        throw th;
                    }
                } else {
                    throw new IllegalStateException("Output APK not specified");
                }
                sign(asDataSource, dataSink, asDataSource2);
                if (randomAccessFile2 != null) {
                    randomAccessFile2.close();
                }
                if (randomAccessFile != null) {
                    randomAccessFile.close();
                }
            } catch (Throwable th3) {
                th = th3;
            }
        } catch (Throwable th4) {
            th = th4;
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:104:0x02cc A[SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:11:0x001f  */
    /* JADX WARN: Removed duplicated region for block: B:14:0x0037  */
    /* JADX WARN: Removed duplicated region for block: B:173:0x0048  */
    /* JADX WARN: Removed duplicated region for block: B:17:0x0043  */
    /* JADX WARN: Removed duplicated region for block: B:197:0x0039  */
    /* JADX WARN: Removed duplicated region for block: B:20:0x0124  */
    /* JADX WARN: Removed duplicated region for block: B:24:0x014f  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private void sign(DataSource inputApk, DataSink outputApkOut, DataSource outputApkIn) throws IOException, ApkFormatException, NoSuchAlgorithmException, InvalidKeyException, SignatureException {
        long j;
        DataSource dataSource;
        ApkSignerEngine apkSignerEngine;
        int minSdkVersionFromApk;
        long j2;
        Iterator it;
        ApkSigner apkSigner;
        int i;
        int i2;
        int i3;
        DataSink dataSink;
        boolean z;
        DataSource dataSource2;
        List<Hints.PatternWithRange> list;
        boolean z2;
        int i4;
        byte[] bArr;
        Iterator it2;
        int i5;
        DataSource dataSource3;
        int i6;
        Hints.ByteRange ClampToAbsoluteByteRange;
        try {
            ApkUtils.ZipSections findZipSections = ApkUtils.findZipSections(inputApk);
            try {
                ApkUtils.ApkSigningBlock findApkSigningBlock = ApkUtils.findApkSigningBlock(inputApk, findZipSections);
                j = findApkSigningBlock.getStartOffset();
                try {
                    dataSource = findApkSigningBlock.getContents();
                } catch (ApkSigningBlockNotFoundException unused) {
                    dataSource = null;
                    if (j == -1) {
                    }
                    long j3 = 0;
                    DataSource slice = inputApk.slice(0L, j);
                    List<CentralDirectoryRecord> parseZipCentralDirectory = parseZipCentralDirectory(getZipCentralDirectory(inputApk, findZipSections), findZipSections);
                    List<Hints.PatternWithRange> extractPinPatterns = extractPinPatterns(parseZipCentralDirectory, slice);
                    if (extractPinPatterns != null) {
                    }
                    apkSignerEngine = this.mSignerEngine;
                    if (apkSignerEngine == null) {
                    }
                    ApkSignerEngine apkSignerEngine2 = apkSignerEngine;
                    if (dataSource != null) {
                    }
                    ArrayList arrayList = new ArrayList(parseZipCentralDirectory);
                    Collections.sort(arrayList, CentralDirectoryRecord.BY_LOCAL_FILE_HEADER_OFFSET_COMPARATOR);
                    HashMap hashMap = new HashMap(parseZipCentralDirectory.size());
                    it = arrayList.iterator();
                    long j4 = j2;
                    long j5 = j4;
                    int i7 = -1;
                    int i8 = -1;
                    byte[] bArr2 = null;
                    while (true) {
                        ApkUtils.ZipSections zipSections = findZipSections;
                        if (!it.hasNext()) {
                        }
                    }
                }
            } catch (ApkSigningBlockNotFoundException unused2) {
                j = -1;
            }
            if (j == -1) {
                j = findZipSections.getZipCentralDirectoryOffset();
            }
            long j32 = 0;
            DataSource slice2 = inputApk.slice(0L, j);
            List<CentralDirectoryRecord> parseZipCentralDirectory2 = parseZipCentralDirectory(getZipCentralDirectory(inputApk, findZipSections), findZipSections);
            List<Hints.PatternWithRange> extractPinPatterns2 = extractPinPatterns(parseZipCentralDirectory2, slice2);
            ArrayList arrayList2 = extractPinPatterns2 != null ? null : new ArrayList();
            apkSignerEngine = this.mSignerEngine;
            if (apkSignerEngine == null) {
                j2 = 0;
            } else {
                Integer num = this.mMinSdkVersion;
                if (num != null) {
                    minSdkVersionFromApk = num.intValue();
                } else {
                    minSdkVersionFromApk = getMinSdkVersionFromApk(parseZipCentralDirectory2, slice2);
                }
                ArrayList arrayList3 = new ArrayList(this.mSignerConfigs.size());
                Iterator<SignerConfig> it3 = this.mSignerConfigs.iterator();
                while (it3.hasNext()) {
                    SignerConfig next = it3.next();
                    long j6 = j32;
                    Iterator<SignerConfig> it4 = it3;
                    DefaultApkSignerEngine.SignerConfig.Builder builder = new DefaultApkSignerEngine.SignerConfig.Builder(next.getName(), next.getKeyConfig(), next.getCertificates(), next.getDeterministicDsaSigning());
                    int minSdkVersion = next.getMinSdkVersion();
                    SigningCertificateLineage signingCertificateLineage = next.getSigningCertificateLineage();
                    if (minSdkVersion > 0) {
                        builder.setLineageForMinSdkVersion(signingCertificateLineage, minSdkVersion);
                    }
                    arrayList3.add(builder.build());
                    it3 = it4;
                    j32 = j6;
                }
                j2 = j32;
                DefaultApkSignerEngine.Builder rotationTargetsDevRelease = new DefaultApkSignerEngine.Builder(arrayList3, minSdkVersionFromApk).setV1SigningEnabled(this.mV1SigningEnabled).setV2SigningEnabled(this.mV2SigningEnabled).setV3SigningEnabled(this.mV3SigningEnabled).setVerityEnabled(this.mVerityEnabled).setDebuggableApkPermitted(this.mDebuggableApkPermitted).setOtherSignersSignaturesPreserved(this.mOtherSignersSignaturesPreserved).setSigningCertificateLineage(this.mSigningCertificateLineage).setMinSdkVersionForRotation(this.mRotationMinSdkVersion).setRotationTargetsDevRelease(this.mRotationTargetsDevRelease);
                String str = this.mCreatedBy;
                if (str != null) {
                    rotationTargetsDevRelease.setCreatedBy(str);
                }
                if (this.mSourceStampSignerConfig != null) {
                    rotationTargetsDevRelease.setStampSignerConfig(new DefaultApkSignerEngine.SignerConfig.Builder(this.mSourceStampSignerConfig.getName(), this.mSourceStampSignerConfig.getKeyConfig(), this.mSourceStampSignerConfig.getCertificates(), this.mSourceStampSignerConfig.getDeterministicDsaSigning()).build());
                    rotationTargetsDevRelease.setSourceStampTimestampEnabled(this.mSourceStampTimestampEnabled);
                }
                SigningCertificateLineage signingCertificateLineage2 = this.mSourceStampSigningCertificateLineage;
                if (signingCertificateLineage2 != null) {
                    rotationTargetsDevRelease.setSourceStampSigningCertificateLineage(signingCertificateLineage2);
                }
                apkSignerEngine = rotationTargetsDevRelease.build();
            }
            ApkSignerEngine apkSignerEngine22 = apkSignerEngine;
            if (dataSource != null) {
                apkSignerEngine22.inputApkSigningBlock(dataSource);
            }
            ArrayList arrayList4 = new ArrayList(parseZipCentralDirectory2);
            Collections.sort(arrayList4, CentralDirectoryRecord.BY_LOCAL_FILE_HEADER_OFFSET_COMPARATOR);
            HashMap hashMap2 = new HashMap(parseZipCentralDirectory2.size());
            it = arrayList4.iterator();
            long j42 = j2;
            long j52 = j42;
            int i72 = -1;
            int i82 = -1;
            byte[] bArr22 = null;
            while (true) {
                ApkUtils.ZipSections zipSections2 = findZipSections;
                if (!it.hasNext()) {
                    CentralDirectoryRecord centralDirectoryRecord = (CentralDirectoryRecord) it.next();
                    List<CentralDirectoryRecord> list2 = parseZipCentralDirectory2;
                    String name = centralDirectoryRecord.getName();
                    if (Hints.PIN_BYTE_RANGE_ZIP_ENTRY_NAME.equals(name)) {
                        parseZipCentralDirectory2 = list2;
                        findZipSections = zipSections2;
                    } else if ("stamp-cert-sha256".equals(name)) {
                        int i9 = i72;
                        try {
                            bArr22 = LocalFileRecord.getUncompressedData(slice2, centralDirectoryRecord, slice2.size());
                            parseZipCentralDirectory2 = list2;
                            findZipSections = zipSections2;
                            i72 = i9;
                        } catch (ZipFormatException unused3) {
                            throw new ApkFormatException("Bad source stamp entry");
                        }
                    } else {
                        int i10 = i72;
                        ApkSignerEngine.InputJarEntryInstructions inputJarEntry = apkSignerEngine22.inputJarEntry(name);
                        int i11 = C08571.f229x62cebf84[inputJarEntry.getOutputPolicy().ordinal()];
                        if (i11 == 1) {
                            z = true;
                        } else {
                            if (i11 != 2 && i11 != 3) {
                                throw new RuntimeException("Unknown output policy: " + inputJarEntry.getOutputPolicy());
                            }
                            z = false;
                        }
                        long localFileHeaderOffset = centralDirectoryRecord.getLocalFileHeaderOffset();
                        if (localFileHeaderOffset > j42) {
                            dataSource2 = slice2;
                            byte[] bArr3 = bArr22;
                            long j7 = j42;
                            long j8 = localFileHeaderOffset - j7;
                            z2 = z;
                            bArr = bArr3;
                            list = extractPinPatterns2;
                            i4 = i10;
                            it2 = it;
                            i5 = i82;
                            dataSource2.feed(j7, j8, outputApkOut);
                            j52 += j8;
                            j42 = localFileHeaderOffset;
                        } else {
                            dataSource2 = slice2;
                            list = extractPinPatterns2;
                            z2 = z;
                            i4 = i10;
                            bArr = bArr22;
                            it2 = it;
                            i5 = i82;
                        }
                        try {
                            LocalFileRecord record = LocalFileRecord.getRecord(dataSource2, centralDirectoryRecord, dataSource2.size());
                            long size = j42 + record.getSize();
                            ApkSignerEngine.InspectJarEntryRequest inspectJarEntryRequest = inputJarEntry.getInspectJarEntryRequest();
                            if (inspectJarEntryRequest != null) {
                                fulfillInspectInputJarEntryRequest(dataSource2, record, inspectJarEntryRequest);
                            }
                            if (z2) {
                                int lastModificationDate = centralDirectoryRecord.getLastModificationDate();
                                int lastModificationTime = centralDirectoryRecord.getLastModificationTime();
                                if (i4 == -1 || lastModificationDate > i4 || (lastModificationDate == i4 && lastModificationTime > i5)) {
                                    i4 = lastModificationDate;
                                    i5 = lastModificationTime;
                                }
                                ApkSignerEngine.InspectJarEntryRequest outputJarEntry = apkSignerEngine22.outputJarEntry(name);
                                if (outputJarEntry != null) {
                                    fulfillInspectInputJarEntryRequest(dataSource2, record, outputJarEntry);
                                }
                                long j9 = j52;
                                OutputSizeAndDataOffset outputInputJarEntryLfhRecord = outputInputJarEntryLfhRecord(dataSource2, record, outputApkOut, j9);
                                dataSource3 = dataSource2;
                                long j10 = outputInputJarEntryLfhRecord.outputBytes + j9;
                                long j11 = outputInputJarEntryLfhRecord.dataOffsetBytes + j9;
                                if (list != null) {
                                    Iterator<Hints.PatternWithRange> it5 = list.iterator();
                                    boolean z3 = false;
                                    while (it5.hasNext()) {
                                        Iterator<Hints.PatternWithRange> it6 = it5;
                                        Hints.PatternWithRange next2 = it5.next();
                                        int i12 = i4;
                                        if (next2.matcher(centralDirectoryRecord.getName()).matches() && (ClampToAbsoluteByteRange = next2.ClampToAbsoluteByteRange(new Hints.ByteRange(j11, j10))) != null) {
                                            arrayList2.add(ClampToAbsoluteByteRange);
                                            z3 = true;
                                        }
                                        i4 = i12;
                                        it5 = it6;
                                    }
                                    i6 = i4;
                                    if (z3) {
                                        arrayList2.add(new Hints.ByteRange(j9, j11));
                                    }
                                } else {
                                    i6 = i4;
                                }
                                if (j9 != record.getStartOffsetInArchive()) {
                                    centralDirectoryRecord = centralDirectoryRecord.createWithModifiedLocalFileHeaderOffset(j9);
                                }
                                hashMap2.put(name, centralDirectoryRecord);
                                i72 = i6;
                                j52 = j10;
                            } else {
                                dataSource3 = dataSource2;
                                i72 = i4;
                            }
                            i82 = i5;
                            bArr22 = bArr;
                            parseZipCentralDirectory2 = list2;
                            findZipSections = zipSections2;
                            it = it2;
                            j42 = size;
                            slice2 = dataSource3;
                            extractPinPatterns2 = list;
                        } catch (ZipFormatException e) {
                            throw new ApkFormatException("Malformed ZIP entry: " + centralDirectoryRecord.getName(), e);
                        }
                    }
                } else {
                    int i13 = i72;
                    DataSource dataSource4 = slice2;
                    int i14 = i82;
                    long j12 = j42;
                    List<CentralDirectoryRecord> list3 = parseZipCentralDirectory2;
                    byte[] bArr4 = bArr22;
                    long size2 = dataSource4.size();
                    if (j12 < size2) {
                        long j13 = size2 - j12;
                        apkSigner = this;
                        dataSource4.feed(j12, j13, outputApkOut);
                        j52 += j13;
                    } else {
                        apkSigner = this;
                    }
                    long j14 = j52;
                    ArrayList arrayList5 = new ArrayList(list3.size() + 10);
                    Iterator<CentralDirectoryRecord> it7 = list3.iterator();
                    while (it7.hasNext()) {
                        CentralDirectoryRecord centralDirectoryRecord2 = (CentralDirectoryRecord) hashMap2.get(it7.next().getName());
                        if (centralDirectoryRecord2 != null) {
                            arrayList5.add(centralDirectoryRecord2);
                        }
                    }
                    if (i13 == -1) {
                        i = 14881;
                        i2 = 0;
                    } else {
                        i = i13;
                        i2 = i14;
                    }
                    if (apkSignerEngine22.isEligibleForSourceStamp()) {
                        i3 = i;
                        byte[] generateSourceStampCertificateDigest = apkSignerEngine22.generateSourceStampCertificateDigest();
                        if (apkSigner.mForceSourceStampOverwrite || bArr4 == null || Arrays.equals(generateSourceStampCertificateDigest, bArr4)) {
                            j14 += outputDataToOutputApk("stamp-cert-sha256", generateSourceStampCertificateDigest, j14, arrayList5, i2, i3, outputApkOut);
                        } else {
                            throw new ApkFormatException(String.format("Cannot generate SourceStamp. APK contains an existing entry with the name: %s, and it is different than the provided source stamp certificate", "stamp-cert-sha256"));
                        }
                    } else {
                        i3 = i;
                    }
                    if (arrayList2 != null) {
                        arrayList2.add(new Hints.ByteRange(j14, Long.MAX_VALUE));
                        byte[] encodeByteRangeList = Hints.encodeByteRangeList(arrayList2);
                        requestOutputEntryInspection(apkSignerEngine22, Hints.PIN_BYTE_RANGE_ZIP_ENTRY_NAME, encodeByteRangeList);
                        j14 += outputDataToOutputApk(Hints.PIN_BYTE_RANGE_ZIP_ENTRY_NAME, encodeByteRangeList, j14, arrayList5, i2, i3, outputApkOut);
                    }
                    ApkSignerEngine.OutputJarSignatureRequest outputJarEntries = apkSignerEngine22.outputJarEntries();
                    if (outputJarEntries != null) {
                        for (ApkSignerEngine.OutputJarSignatureRequest.JarEntry jarEntry : outputJarEntries.getAdditionalJarEntries()) {
                            String name2 = jarEntry.getName();
                            byte[] data = jarEntry.getData();
                            requestOutputEntryInspection(apkSignerEngine22, name2, data);
                            j14 += outputDataToOutputApk(name2, data, j14, arrayList5, i2, i3, outputApkOut);
                        }
                        dataSink = outputApkOut;
                        outputJarEntries.done();
                    } else {
                        dataSink = outputApkOut;
                    }
                    long j15 = j14;
                    long j16 = j2;
                    while (arrayList5.iterator().hasNext()) {
                        j16 += ((CentralDirectoryRecord) r0.next()).getSize();
                    }
                    if (j16 > SieveCacheKt.NodeLinkMask) {
                        throw new IOException("Output ZIP Central Directory too large: " + j16 + " bytes");
                    }
                    ByteBuffer allocate = ByteBuffer.allocate((int) j16);
                    Iterator it8 = arrayList5.iterator();
                    while (it8.hasNext()) {
                        ((CentralDirectoryRecord) it8.next()).copyTo(allocate);
                    }
                    allocate.flip();
                    ByteBufferDataSource byteBufferDataSource = new ByteBufferDataSource(allocate);
                    ByteBuffer createWithModifiedCentralDirectoryInfo = EocdRecord.createWithModifiedCentralDirectoryInfo(zipSections2.getZipEndOfCentralDirectory(), arrayList5.size(), byteBufferDataSource.size(), j15);
                    ApkSignerEngine.OutputApkSigningBlockRequest2 outputZipSections2 = apkSignerEngine22.outputZipSections2(outputApkIn, byteBufferDataSource, DataSources.asDataSource(createWithModifiedCentralDirectoryInfo));
                    if (outputZipSections2 != null) {
                        int paddingSizeBeforeApkSigningBlock = outputZipSections2.getPaddingSizeBeforeApkSigningBlock();
                        byte[] apkSigningBlock = outputZipSections2.getApkSigningBlock();
                        outputZipSections2.done();
                        long j17 = paddingSizeBeforeApkSigningBlock;
                        long size3 = j15 + byteBufferDataSource.size() + j17 + apkSigningBlock.length + createWithModifiedCentralDirectoryInfo.remaining();
                        if (apkSigner.mAlignFileSize) {
                            long j18 = size3 % 4096;
                            if (j18 != j2) {
                                createWithModifiedCentralDirectoryInfo = EocdRecord.createWithPaddedComment(createWithModifiedCentralDirectoryInfo, (int) (4096 - j18));
                                ApkSignerEngine.OutputApkSigningBlockRequest2 outputZipSections22 = apkSignerEngine22.outputZipSections2(outputApkIn, new ByteBufferDataSource(allocate), DataSources.asDataSource(createWithModifiedCentralDirectoryInfo));
                                apkSigningBlock = outputZipSections22.getApkSigningBlock();
                                outputZipSections22.done();
                            }
                        }
                        dataSink.consume(ByteBuffer.allocate(paddingSizeBeforeApkSigningBlock));
                        dataSink.consume(apkSigningBlock, 0, apkSigningBlock.length);
                        ZipUtils.setZipEocdCentralDirectoryOffset(createWithModifiedCentralDirectoryInfo, j15 + j17 + apkSigningBlock.length);
                    }
                    byteBufferDataSource.feed(0L, byteBufferDataSource.size(), dataSink);
                    dataSink.consume(createWithModifiedCentralDirectoryInfo);
                    apkSignerEngine22.outputDone();
                    if (apkSigner.mV4SigningEnabled) {
                        apkSignerEngine22.signV4(outputApkIn, apkSigner.mOutputV4File, !apkSigner.mV4ErrorReportingEnabled);
                        return;
                    }
                    return;
                }
            }
        } catch (ZipFormatException e2) {
            throw new ApkFormatException("Malformed APK: not a ZIP archive", e2);
        }
    }

    /* renamed from: com.android.apksig.ApkSigner$1 */
    static /* synthetic */ class C08571 {

        /* renamed from: $SwitchMap$com$android$apksig$ApkSignerEngine$InputJarEntryInstructions$OutputPolicy */
        static final /* synthetic */ int[] f229x62cebf84;

        static {
            int[] iArr = new int[ApkSignerEngine.InputJarEntryInstructions.OutputPolicy.values().length];
            f229x62cebf84 = iArr;
            try {
                iArr[ApkSignerEngine.InputJarEntryInstructions.OutputPolicy.OUTPUT.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                f229x62cebf84[ApkSignerEngine.InputJarEntryInstructions.OutputPolicy.OUTPUT_BY_ENGINE.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                f229x62cebf84[ApkSignerEngine.InputJarEntryInstructions.OutputPolicy.SKIP.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
        }
    }

    private static void requestOutputEntryInspection(ApkSignerEngine signerEngine, String entryName, byte[] uncompressedData) throws IOException {
        ApkSignerEngine.InspectJarEntryRequest outputJarEntry = signerEngine.outputJarEntry(entryName);
        if (outputJarEntry != null) {
            outputJarEntry.getDataSink().consume(uncompressedData, 0, uncompressedData.length);
            outputJarEntry.done();
        }
    }

    private static long outputDataToOutputApk(String entryName, byte[] uncompressedData, long localFileHeaderOffset, List<CentralDirectoryRecord> outputCdRecords, int lastModifiedTimeForNewEntries, int lastModifiedDateForNewEntries, DataSink outputApkOut) throws IOException {
        ZipUtils.DeflateResult deflate = ZipUtils.deflate(ByteBuffer.wrap(uncompressedData));
        byte[] bArr = deflate.output;
        long j = deflate.inputCrc32;
        long outputRecordWithDeflateCompressedData = LocalFileRecord.outputRecordWithDeflateCompressedData(entryName, lastModifiedTimeForNewEntries, lastModifiedDateForNewEntries, bArr, j, uncompressedData.length, outputApkOut);
        outputCdRecords.add(CentralDirectoryRecord.createWithDeflateCompressedData(entryName, lastModifiedTimeForNewEntries, lastModifiedDateForNewEntries, j, bArr.length, uncompressedData.length, localFileHeaderOffset));
        return outputRecordWithDeflateCompressedData;
    }

    private static void fulfillInspectInputJarEntryRequest(DataSource lfhSection, LocalFileRecord localFileRecord, ApkSignerEngine.InspectJarEntryRequest inspectEntryRequest) throws IOException, ApkFormatException {
        try {
            localFileRecord.outputUncompressedData(lfhSection, inspectEntryRequest.getDataSink());
            inspectEntryRequest.done();
        } catch (ZipFormatException e) {
            throw new ApkFormatException("Malformed ZIP entry: " + localFileRecord.getName(), e);
        }
    }

    private static class OutputSizeAndDataOffset {
        public long dataOffsetBytes;
        public long outputBytes;

        public OutputSizeAndDataOffset(long outputBytes, long dataOffsetBytes) {
            this.outputBytes = outputBytes;
            this.dataOffsetBytes = dataOffsetBytes;
        }
    }

    private OutputSizeAndDataOffset outputInputJarEntryLfhRecord(DataSource inputLfhSection, LocalFileRecord inputRecord, DataSink outputLfhSection, long outputOffset) throws IOException {
        long startOffsetInArchive = inputRecord.getStartOffsetInArchive();
        if (startOffsetInArchive == outputOffset && this.mAlignmentPreserved) {
            return new OutputSizeAndDataOffset(inputRecord.outputRecord(inputLfhSection, outputLfhSection), inputRecord.getDataStartOffsetInRecord());
        }
        int inputJarEntryDataAlignmentMultiple = getInputJarEntryDataAlignmentMultiple(inputRecord);
        if (inputJarEntryDataAlignmentMultiple > 1) {
            long j = inputJarEntryDataAlignmentMultiple;
            if (startOffsetInArchive % j != outputOffset % j || !this.mAlignmentPreserved) {
                if ((startOffsetInArchive + inputRecord.getDataStartOffsetInRecord()) % j != 0 && this.mAlignmentPreserved) {
                    return new OutputSizeAndDataOffset(inputRecord.outputRecord(inputLfhSection, outputLfhSection), inputRecord.getDataStartOffsetInRecord());
                }
                return new OutputSizeAndDataOffset(inputRecord.outputRecordWithModifiedExtra(inputLfhSection, createExtraFieldToAlignData(inputRecord.getExtra(), outputOffset + inputRecord.getExtraFieldStartOffsetInsideRecord(), inputJarEntryDataAlignmentMultiple), outputLfhSection), (inputRecord.getDataStartOffsetInRecord() + r9.remaining()) - inputRecord.getExtra().remaining());
            }
        }
        return new OutputSizeAndDataOffset(inputRecord.outputRecord(inputLfhSection, outputLfhSection), inputRecord.getDataStartOffsetInRecord());
    }

    private int getInputJarEntryDataAlignmentMultiple(LocalFileRecord entry) {
        if (entry.isDataCompressed()) {
            return 1;
        }
        ByteBuffer extra = entry.getExtra();
        if (extra.hasRemaining()) {
            extra.order(ByteOrder.LITTLE_ENDIAN);
            while (true) {
                if (extra.remaining() < 4) {
                    break;
                }
                short s = extra.getShort();
                int unsignedInt16 = ZipUtils.getUnsignedInt16(extra);
                if (unsignedInt16 > extra.remaining()) {
                    break;
                }
                if (s != -9931) {
                    extra.position(extra.position() + unsignedInt16);
                } else if (unsignedInt16 >= 2) {
                    return ZipUtils.getUnsignedInt16(extra);
                }
            }
        }
        if (entry.getName().endsWith(".so")) {
            return this.mLibraryPageAlignmentBytes;
        }
        return 4;
    }

    private static ByteBuffer createExtraFieldToAlignData(ByteBuffer original, long extraStartOffset, int dataAlignmentMultiple) {
        if (dataAlignmentMultiple <= 1) {
            return original;
        }
        ByteBuffer allocate = ByteBuffer.allocate(original.remaining() + 5 + dataAlignmentMultiple);
        allocate.order(ByteOrder.LITTLE_ENDIAN);
        while (original.remaining() >= 4) {
            short s = original.getShort();
            int unsignedInt16 = ZipUtils.getUnsignedInt16(original);
            if (unsignedInt16 > original.remaining()) {
                break;
            }
            if ((s == 0 && unsignedInt16 == 0) || s == -9931) {
                original.position(original.position() + unsignedInt16);
            } else {
                original.position(original.position() - 4);
                int limit = original.limit();
                original.limit(original.position() + 4 + unsignedInt16);
                allocate.put(original);
                original.limit(limit);
            }
        }
        int position = (dataAlignmentMultiple - ((int) (((extraStartOffset + allocate.position()) + 6) % dataAlignmentMultiple))) % dataAlignmentMultiple;
        allocate.putShort(ALIGNMENT_ZIP_EXTRA_DATA_FIELD_HEADER_ID);
        ZipUtils.putUnsignedInt16(allocate, position + 2);
        ZipUtils.putUnsignedInt16(allocate, dataAlignmentMultiple);
        allocate.position(allocate.position() + position);
        allocate.flip();
        return allocate;
    }

    private static ByteBuffer getZipCentralDirectory(DataSource apk, ApkUtils.ZipSections apkSections) throws IOException, ApkFormatException {
        long zipCentralDirectorySizeBytes = apkSections.getZipCentralDirectorySizeBytes();
        if (zipCentralDirectorySizeBytes > SieveCacheKt.NodeLinkMask) {
            throw new ApkFormatException("ZIP Central Directory too large: " + zipCentralDirectorySizeBytes);
        }
        ByteBuffer byteBuffer = apk.getByteBuffer(apkSections.getZipCentralDirectoryOffset(), (int) zipCentralDirectorySizeBytes);
        byteBuffer.order(ByteOrder.LITTLE_ENDIAN);
        return byteBuffer;
    }

    private static List<CentralDirectoryRecord> parseZipCentralDirectory(ByteBuffer cd, ApkUtils.ZipSections apkSections) throws ApkFormatException {
        long zipCentralDirectoryOffset = apkSections.getZipCentralDirectoryOffset();
        int zipCentralDirectoryRecordCount = apkSections.getZipCentralDirectoryRecordCount();
        ArrayList arrayList = new ArrayList(zipCentralDirectoryRecordCount);
        HashSet hashSet = new HashSet(zipCentralDirectoryRecordCount);
        for (int i = 0; i < zipCentralDirectoryRecordCount; i++) {
            int position = cd.position();
            try {
                CentralDirectoryRecord record = CentralDirectoryRecord.getRecord(cd);
                String name = record.getName();
                if (!hashSet.add(name)) {
                    throw new ApkFormatException("Multiple ZIP entries with the same name: " + name);
                }
                arrayList.add(record);
            } catch (ZipFormatException e) {
                throw new ApkFormatException("Malformed ZIP Central Directory record #" + (i + 1) + " at file offset " + (zipCentralDirectoryOffset + position), e);
            }
        }
        if (cd.hasRemaining()) {
            throw new ApkFormatException("Unused space at the end of ZIP Central Directory: " + cd.remaining() + " bytes starting at file offset " + (zipCentralDirectoryOffset + cd.position()));
        }
        return arrayList;
    }

    private static CentralDirectoryRecord findCdRecord(List<CentralDirectoryRecord> cdRecords, String name) {
        for (CentralDirectoryRecord centralDirectoryRecord : cdRecords) {
            if (name.equals(centralDirectoryRecord.getName())) {
                return centralDirectoryRecord;
            }
        }
        return null;
    }

    static ByteBuffer getAndroidManifestFromApk(List<CentralDirectoryRecord> cdRecords, DataSource lhfSection) throws IOException, ApkFormatException, ZipFormatException {
        CentralDirectoryRecord findCdRecord = findCdRecord(cdRecords, "AndroidManifest.xml");
        if (findCdRecord == null) {
            throw new ApkFormatException("Missing AndroidManifest.xml");
        }
        return ByteBuffer.wrap(LocalFileRecord.getUncompressedData(lhfSection, findCdRecord, lhfSection.size()));
    }

    private static List<Hints.PatternWithRange> extractPinPatterns(List<CentralDirectoryRecord> cdRecords, DataSource lhfSection) throws IOException, ApkFormatException {
        CentralDirectoryRecord findCdRecord = findCdRecord(cdRecords, Hints.PIN_HINT_ASSET_ZIP_ENTRY_NAME);
        if (findCdRecord == null) {
            return null;
        }
        new ArrayList();
        try {
            return Hints.parsePinPatterns(LocalFileRecord.getUncompressedData(lhfSection, findCdRecord, lhfSection.size()));
        } catch (ZipFormatException unused) {
            throw new ApkFormatException("Bad " + findCdRecord);
        }
    }

    private static int getMinSdkVersionFromApk(List<CentralDirectoryRecord> cdRecords, DataSource lhfSection) throws IOException, MinSdkVersionException {
        try {
            return ApkUtils.getMinSdkVersionFromBinaryAndroidManifest(getAndroidManifestFromApk(cdRecords, lhfSection));
        } catch (ApkFormatException | ZipFormatException e) {
            throw new MinSdkVersionException("Failed to determine APK's minimum supported Android platform version", e);
        }
    }

    public static class SignerConfig {
        private final List<X509Certificate> mCertificates;
        private final boolean mDeterministicDsaSigning;
        private final KeyConfig mKeyConfig;
        private final int mMinSdkVersion;
        private final String mName;
        private final SigningCertificateLineage mSigningCertificateLineage;

        static /* synthetic */ PrivateKey lambda$getPrivateKey$1(KeyConfig.Kms kms) {
            return null;
        }

        /* synthetic */ SignerConfig(Builder builder, C08571 c08571) {
            this(builder);
        }

        private SignerConfig(Builder builder) {
            this.mName = builder.mName;
            this.mKeyConfig = builder.mKeyConfig;
            this.mCertificates = Collections.unmodifiableList(new ArrayList(builder.mCertificates));
            this.mDeterministicDsaSigning = builder.mDeterministicDsaSigning;
            this.mMinSdkVersion = builder.mMinSdkVersion;
            this.mSigningCertificateLineage = builder.mSigningCertificateLineage;
        }

        public String getName() {
            return this.mName;
        }

        @Deprecated
        public PrivateKey getPrivateKey() {
            return (PrivateKey) this.mKeyConfig.match(new Function() { // from class: com.android.apksig.ApkSigner$SignerConfig$$ExternalSyntheticLambda0
                @Override // java.util.function.Function
                public final Object apply(Object obj) {
                    PrivateKey privateKey;
                    privateKey = ((KeyConfig.Jca) obj).privateKey;
                    return privateKey;
                }
            }, new Function() { // from class: com.android.apksig.ApkSigner$SignerConfig$$ExternalSyntheticLambda1
                @Override // java.util.function.Function
                public final Object apply(Object obj) {
                    return ApkSigner.SignerConfig.lambda$getPrivateKey$1((KeyConfig.Kms) obj);
                }
            });
        }

        public KeyConfig getKeyConfig() {
            return this.mKeyConfig;
        }

        public List<X509Certificate> getCertificates() {
            return this.mCertificates;
        }

        public boolean getDeterministicDsaSigning() {
            return this.mDeterministicDsaSigning;
        }

        public int getMinSdkVersion() {
            return this.mMinSdkVersion;
        }

        public SigningCertificateLineage getSigningCertificateLineage() {
            return this.mSigningCertificateLineage;
        }

        public static class Builder {
            private final List<X509Certificate> mCertificates;
            private final boolean mDeterministicDsaSigning;
            private final KeyConfig mKeyConfig;
            private int mMinSdkVersion;
            private final String mName;
            private SigningCertificateLineage mSigningCertificateLineage;

            @Deprecated
            public Builder(String name, PrivateKey privateKey, List<X509Certificate> certificates) {
                this(name, privateKey, certificates, false);
            }

            @Deprecated
            public Builder(String name, PrivateKey privateKey, List<X509Certificate> certificates, boolean deterministicDsaSigning) {
                if (name.isEmpty()) {
                    throw new IllegalArgumentException("Empty name");
                }
                this.mName = name;
                this.mKeyConfig = new KeyConfig.Jca(privateKey);
                this.mCertificates = new ArrayList(certificates);
                this.mDeterministicDsaSigning = deterministicDsaSigning;
            }

            public Builder(String name, KeyConfig keyConfig, List<X509Certificate> certificates) {
                this(name, keyConfig, certificates, false);
            }

            public Builder(String name, KeyConfig keyConfig, List<X509Certificate> certificates, boolean deterministicDsaSigning) {
                if (name.isEmpty()) {
                    throw new IllegalArgumentException("Empty name");
                }
                this.mName = name;
                this.mKeyConfig = keyConfig;
                this.mCertificates = new ArrayList(certificates);
                this.mDeterministicDsaSigning = deterministicDsaSigning;
            }

            public Builder setMinSdkVersion(int minSdkVersion) {
                return setLineageForMinSdkVersion(null, minSdkVersion);
            }

            public Builder setLineageForMinSdkVersion(SigningCertificateLineage lineage, int minSdkVersion) {
                if (minSdkVersion < 28) {
                    throw new IllegalArgumentException("SDK targeted signing config is only supported with the V3 signature scheme on Android P (SDK version 28) and later");
                }
                if (minSdkVersion < 33) {
                    minSdkVersion = 28;
                }
                this.mMinSdkVersion = minSdkVersion;
                if (lineage != null && !lineage.isCertificateInLineage(this.mCertificates.get(0))) {
                    throw new IllegalArgumentException("The provided lineage does not contain the signing certificate, " + this.mCertificates.get(0).getSubjectDN() + ", for this SignerConfig");
                }
                this.mSigningCertificateLineage = lineage;
                return this;
            }

            public SignerConfig build() {
                return new SignerConfig(this, null);
            }
        }
    }

    public static class Builder {
        private boolean mAlignFileSize;
        private boolean mAlignmentPreserved;
        private String mCreatedBy;
        private boolean mDebuggableApkPermitted;
        private boolean mForceSourceStampOverwrite;
        private DataSource mInputApkDataSource;
        private File mInputApkFile;
        private int mLibraryPageAlignmentBytes;
        private Integer mMinSdkVersion;
        private boolean mOtherSignersSignaturesPreserved;
        private DataSink mOutputApkDataSink;
        private DataSource mOutputApkDataSource;
        private File mOutputApkFile;
        private File mOutputV4File;
        private int mRotationMinSdkVersion;
        private boolean mRotationTargetsDevRelease;
        private final List<SignerConfig> mSignerConfigs;
        private final ApkSignerEngine mSignerEngine;
        private SigningCertificateLineage mSigningCertificateLineage;
        private SignerConfig mSourceStampSignerConfig;
        private SigningCertificateLineage mSourceStampSigningCertificateLineage;
        private boolean mSourceStampTimestampEnabled;
        private boolean mV1SigningEnabled;
        private boolean mV2SigningEnabled;
        private boolean mV3SigningEnabled;
        private boolean mV3SigningExplicitlyDisabled;
        private boolean mV3SigningExplicitlyEnabled;
        private boolean mV4ErrorReportingEnabled;
        private boolean mV4SigningEnabled;
        private boolean mVerityEnabled;

        public Builder(List<SignerConfig> signerConfigs) {
            this.mForceSourceStampOverwrite = false;
            this.mSourceStampTimestampEnabled = true;
            this.mV1SigningEnabled = true;
            this.mV2SigningEnabled = true;
            this.mV3SigningEnabled = true;
            this.mV4SigningEnabled = false;
            this.mAlignFileSize = false;
            this.mVerityEnabled = false;
            this.mV4ErrorReportingEnabled = false;
            this.mDebuggableApkPermitted = true;
            this.mAlignmentPreserved = false;
            this.mLibraryPageAlignmentBytes = 16384;
            this.mRotationMinSdkVersion = 33;
            this.mRotationTargetsDevRelease = false;
            this.mV3SigningExplicitlyDisabled = false;
            this.mV3SigningExplicitlyEnabled = false;
            if (signerConfigs.isEmpty()) {
                throw new IllegalArgumentException("At least one signer config must be provided");
            }
            if (signerConfigs.size() > 1) {
                this.mV3SigningEnabled = false;
            }
            this.mSignerConfigs = new ArrayList(signerConfigs);
            this.mSignerEngine = null;
        }

        public Builder(ApkSignerEngine signerEngine) {
            this.mForceSourceStampOverwrite = false;
            this.mSourceStampTimestampEnabled = true;
            this.mV1SigningEnabled = true;
            this.mV2SigningEnabled = true;
            this.mV3SigningEnabled = true;
            this.mV4SigningEnabled = false;
            this.mAlignFileSize = false;
            this.mVerityEnabled = false;
            this.mV4ErrorReportingEnabled = false;
            this.mDebuggableApkPermitted = true;
            this.mAlignmentPreserved = false;
            this.mLibraryPageAlignmentBytes = 16384;
            this.mRotationMinSdkVersion = 33;
            this.mRotationTargetsDevRelease = false;
            this.mV3SigningExplicitlyDisabled = false;
            this.mV3SigningExplicitlyEnabled = false;
            if (signerEngine == null) {
                throw new NullPointerException("signerEngine == null");
            }
            this.mSignerEngine = signerEngine;
            this.mSignerConfigs = null;
        }

        public Builder setSourceStampSignerConfig(SignerConfig sourceStampSignerConfig) {
            this.mSourceStampSignerConfig = sourceStampSignerConfig;
            return this;
        }

        public Builder setSourceStampSigningCertificateLineage(SigningCertificateLineage sourceStampSigningCertificateLineage) {
            this.mSourceStampSigningCertificateLineage = sourceStampSigningCertificateLineage;
            return this;
        }

        public Builder setForceSourceStampOverwrite(boolean force) {
            this.mForceSourceStampOverwrite = force;
            return this;
        }

        public Builder setSourceStampTimestampEnabled(boolean value) {
            this.mSourceStampTimestampEnabled = value;
            return this;
        }

        public Builder setInputApk(File inputApk) {
            if (inputApk == null) {
                throw new NullPointerException("inputApk == null");
            }
            this.mInputApkFile = inputApk;
            this.mInputApkDataSource = null;
            return this;
        }

        public Builder setInputApk(DataSource inputApk) {
            if (inputApk == null) {
                throw new NullPointerException("inputApk == null");
            }
            this.mInputApkDataSource = inputApk;
            this.mInputApkFile = null;
            return this;
        }

        public Builder setOutputApk(File outputApk) {
            if (outputApk == null) {
                throw new NullPointerException("outputApk == null");
            }
            this.mOutputApkFile = outputApk;
            this.mOutputApkDataSink = null;
            this.mOutputApkDataSource = null;
            return this;
        }

        public Builder setOutputApk(ReadableDataSink outputApk) {
            if (outputApk == null) {
                throw new NullPointerException("outputApk == null");
            }
            return setOutputApk(outputApk, outputApk);
        }

        public Builder setOutputApk(DataSink outputApkOut, DataSource outputApkIn) {
            if (outputApkOut == null) {
                throw new NullPointerException("outputApkOut == null");
            }
            if (outputApkIn == null) {
                throw new NullPointerException("outputApkIn == null");
            }
            this.mOutputApkFile = null;
            this.mOutputApkDataSink = outputApkOut;
            this.mOutputApkDataSource = outputApkIn;
            return this;
        }

        public Builder setV4SignatureOutputFile(File v4SignatureOutputFile) {
            if (v4SignatureOutputFile == null) {
                throw new NullPointerException("v4HashRootOutputFile == null");
            }
            this.mOutputV4File = v4SignatureOutputFile;
            return this;
        }

        public Builder setMinSdkVersion(int minSdkVersion) {
            checkInitializedWithoutEngine();
            this.mMinSdkVersion = Integer.valueOf(minSdkVersion);
            return this;
        }

        public Builder setMinSdkVersionForRotation(int minSdkVersion) {
            checkInitializedWithoutEngine();
            if (minSdkVersion < 33) {
                this.mRotationMinSdkVersion = 28;
                return this;
            }
            this.mRotationMinSdkVersion = minSdkVersion;
            return this;
        }

        public Builder setRotationTargetsDevRelease(boolean enabled) {
            checkInitializedWithoutEngine();
            this.mRotationTargetsDevRelease = enabled;
            return this;
        }

        public Builder setV1SigningEnabled(boolean enabled) {
            checkInitializedWithoutEngine();
            this.mV1SigningEnabled = enabled;
            return this;
        }

        public Builder setV2SigningEnabled(boolean enabled) {
            checkInitializedWithoutEngine();
            this.mV2SigningEnabled = enabled;
            return this;
        }

        public Builder setV3SigningEnabled(boolean enabled) {
            checkInitializedWithoutEngine();
            this.mV3SigningEnabled = enabled;
            if (enabled) {
                this.mV3SigningExplicitlyEnabled = true;
                return this;
            }
            this.mV3SigningExplicitlyDisabled = true;
            return this;
        }

        public Builder setV4SigningEnabled(boolean enabled) {
            checkInitializedWithoutEngine();
            this.mV4SigningEnabled = enabled;
            this.mV4ErrorReportingEnabled = enabled;
            return this;
        }

        public Builder setV4ErrorReportingEnabled(boolean enabled) {
            checkInitializedWithoutEngine();
            this.mV4ErrorReportingEnabled = enabled;
            return this;
        }

        public Builder setAlignFileSize(boolean alignFileSize) {
            checkInitializedWithoutEngine();
            this.mAlignFileSize = alignFileSize;
            return this;
        }

        public Builder setVerityEnabled(boolean enabled) {
            checkInitializedWithoutEngine();
            this.mVerityEnabled = enabled;
            return this;
        }

        public Builder setDebuggableApkPermitted(boolean permitted) {
            checkInitializedWithoutEngine();
            this.mDebuggableApkPermitted = permitted;
            return this;
        }

        public Builder setOtherSignersSignaturesPreserved(boolean preserved) {
            checkInitializedWithoutEngine();
            this.mOtherSignersSignaturesPreserved = preserved;
            return this;
        }

        public Builder setCreatedBy(String createdBy) {
            checkInitializedWithoutEngine();
            createdBy.getClass();
            this.mCreatedBy = createdBy;
            return this;
        }

        private void checkInitializedWithoutEngine() {
            if (this.mSignerEngine != null) {
                throw new IllegalStateException("Operation is not available when builder initialized with an engine");
            }
        }

        public Builder setSigningCertificateLineage(SigningCertificateLineage signingCertificateLineage) {
            if (signingCertificateLineage != null) {
                this.mV3SigningEnabled = true;
                this.mSigningCertificateLineage = signingCertificateLineage;
            }
            return this;
        }

        public Builder setAlignmentPreserved(boolean alignmentPreserved) {
            this.mAlignmentPreserved = alignmentPreserved;
            return this;
        }

        public Builder setLibraryPageAlignmentBytes(int libraryPageAlignmentBytes) {
            this.mLibraryPageAlignmentBytes = libraryPageAlignmentBytes;
            return this;
        }

        public ApkSigner build() {
            boolean z = this.mV3SigningExplicitlyDisabled;
            if (z && this.mV3SigningExplicitlyEnabled) {
                throw new IllegalStateException("Builder configured to both enable and disable APK Signature Scheme v3 signing");
            }
            if (z) {
                this.mV3SigningEnabled = false;
            }
            if (this.mV3SigningExplicitlyEnabled) {
                this.mV3SigningEnabled = true;
            }
            if (this.mV4SigningEnabled && !this.mV2SigningEnabled && !this.mV3SigningEnabled) {
                if (!this.mV4ErrorReportingEnabled) {
                    this.mV4SigningEnabled = false;
                } else {
                    throw new IllegalStateException("APK Signature Scheme v4 signing requires at least v2 or v3 signing to be enabled");
                }
            }
            return new ApkSigner(this.mSignerConfigs, this.mSourceStampSignerConfig, this.mSourceStampSigningCertificateLineage, this.mForceSourceStampOverwrite, this.mSourceStampTimestampEnabled, this.mMinSdkVersion, this.mRotationMinSdkVersion, this.mRotationTargetsDevRelease, this.mV1SigningEnabled, this.mV2SigningEnabled, this.mV3SigningEnabled, this.mV4SigningEnabled, this.mAlignFileSize, this.mVerityEnabled, this.mV4ErrorReportingEnabled, this.mDebuggableApkPermitted, this.mOtherSignersSignaturesPreserved, this.mAlignmentPreserved, this.mLibraryPageAlignmentBytes, this.mCreatedBy, this.mSignerEngine, this.mInputApkFile, this.mInputApkDataSource, this.mOutputApkFile, this.mOutputApkDataSink, this.mOutputApkDataSource, this.mOutputV4File, this.mSigningCertificateLineage, null);
        }
    }
}
