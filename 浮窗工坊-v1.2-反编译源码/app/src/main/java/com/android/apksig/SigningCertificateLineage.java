package com.android.apksig;

import com.android.apksig.DefaultApkSignerEngine;
import com.android.apksig.KeyConfig;
import com.android.apksig.SigningCertificateLineage;
import com.android.apksig.apk.ApkFormatException;
import com.android.apksig.apk.ApkUtils;
import com.android.apksig.internal.apk.ApkSigningBlockUtils;
import com.android.apksig.internal.apk.SignatureAlgorithm;
import com.android.apksig.internal.apk.SignatureInfo;
import com.android.apksig.internal.apk.p005v3.V3SchemeSigner;
import com.android.apksig.internal.apk.p005v3.V3SigningCertificateLineage;
import com.android.apksig.internal.util.ByteBufferUtils;
import com.android.apksig.internal.util.Pair;
import com.android.apksig.internal.util.RandomAccessFileDataSink;
import com.android.apksig.util.DataSink;
import com.android.apksig.util.DataSource;
import com.android.apksig.util.DataSources;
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
import java.security.cert.CertificateEncodingException;
import java.security.cert.X509Certificate;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;
import java.util.function.Function;

/* loaded from: classes2.dex */
public class SigningCertificateLineage {
    private static final int CURRENT_VERSION = 1;
    private static final int FIRST_VERSION = 1;
    public static final int MAGIC = 1056913873;
    private static final int PAST_CERT_AUTH = 16;
    private static final int PAST_CERT_INSTALLED_DATA = 1;
    private static final int PAST_CERT_PERMISSION = 4;
    private static final int PAST_CERT_ROLLBACK = 8;
    private static final int PAST_CERT_SHARED_USER_ID = 2;
    private final int mMinSdkVersion;
    private final List<V3SigningCertificateLineage.SigningCertificateNode> mSigningLineage;

    /* JADX INFO: Access modifiers changed from: private */
    public static int calculateDefaultFlags() {
        return 23;
    }

    private SigningCertificateLineage(int minSdkVersion, List<V3SigningCertificateLineage.SigningCertificateNode> list) {
        this.mMinSdkVersion = minSdkVersion;
        this.mSigningLineage = list;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static SigningCertificateLineage createSigningLineage(int minSdkVersion, SignerConfig signer, SignerCapabilities capabilities) {
        return new SigningCertificateLineage(minSdkVersion, new ArrayList()).spawnFirstDescendant(signer, capabilities);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static SigningCertificateLineage createSigningLineage(int minSdkVersion, SignerConfig parent, SignerCapabilities parentCapabilities, SignerConfig child, SignerCapabilities childCapabilities) throws CertificateEncodingException, InvalidKeyException, NoSuchAlgorithmException, SignatureException {
        return new SigningCertificateLineage(minSdkVersion, new ArrayList()).spawnFirstDescendant(parent, parentCapabilities).spawnDescendant(parent, child, childCapabilities);
    }

    public static SigningCertificateLineage readFromBytes(byte[] lineageBytes) throws IOException {
        return readFromDataSource(DataSources.asDataSource(ByteBuffer.wrap(lineageBytes)));
    }

    public static SigningCertificateLineage readFromFile(File file) throws IOException {
        if (file == null) {
            throw new NullPointerException("file == null");
        }
        return readFromDataSource(DataSources.asDataSource(new RandomAccessFile(file, "r")));
    }

    public static SigningCertificateLineage readFromDataSource(DataSource dataSource) throws IOException {
        if (dataSource == null) {
            throw new NullPointerException("dataSource == null");
        }
        ByteBuffer byteBuffer = dataSource.getByteBuffer(0L, (int) dataSource.size());
        byteBuffer.order(ByteOrder.LITTLE_ENDIAN);
        return read(byteBuffer);
    }

    public static SigningCertificateLineage readFromV3AttributeValue(byte[] attrValue) throws IOException {
        List<V3SigningCertificateLineage.SigningCertificateNode> readSigningCertificateLineage = V3SigningCertificateLineage.readSigningCertificateLineage(ByteBuffer.wrap(attrValue).order(ByteOrder.LITTLE_ENDIAN));
        return new SigningCertificateLineage(calculateMinSdkVersion(readSigningCertificateLineage), readSigningCertificateLineage);
    }

    public static SigningCertificateLineage readFromApkFile(File apkFile) throws IOException, ApkFormatException {
        RandomAccessFile randomAccessFile = new RandomAccessFile(apkFile, "r");
        try {
            SigningCertificateLineage readFromApkDataSource = readFromApkDataSource(DataSources.asDataSource(randomAccessFile, 0L, randomAccessFile.length()));
            randomAccessFile.close();
            return readFromApkDataSource;
        } catch (Throwable th) {
            try {
                randomAccessFile.close();
            } catch (Throwable th2) {
                th.addSuppressed(th2);
            }
            throw th;
        }
    }

    public static SigningCertificateLineage readFromApkDataSource(DataSource apk) throws IOException, ApkFormatException {
        return readFromApkDataSource(apk, true, true);
    }

    public static SigningCertificateLineage readV31FromApkDataSource(DataSource apk) throws IOException, ApkFormatException {
        return readFromApkDataSource(apk, true, false);
    }

    private static SigningCertificateLineage readFromApkDataSource(DataSource apk, boolean readV31Lineage, boolean readV3Lineage) throws IOException, ApkFormatException {
        String str;
        try {
            ApkUtils.ZipSections findZipSections = ApkUtils.findZipSections(apk);
            ArrayList arrayList = new ArrayList();
            if (readV31Lineage) {
                try {
                    arrayList.add(ApkSigningBlockUtils.findSignature(apk, findZipSections, 462663009, new ApkSigningBlockUtils.Result(31)));
                } catch (ApkSigningBlockUtils.SignatureNotFoundException unused) {
                }
            }
            if (readV3Lineage) {
                try {
                    arrayList.add(ApkSigningBlockUtils.findSignature(apk, findZipSections, -262969152, new ApkSigningBlockUtils.Result(3)));
                } catch (ApkSigningBlockUtils.SignatureNotFoundException unused2) {
                }
            }
            if (arrayList.isEmpty()) {
                if (readV31Lineage) {
                    if (readV3Lineage) {
                        str = "The provided APK does not contain a valid V3 nor V3.1 signature block.";
                    } else {
                        str = "The provided APK does not contain a valid V3.1 signature block.";
                    }
                } else if (readV3Lineage) {
                    str = "The provided APK does not contain a valid V3 signature block.";
                } else {
                    str = "No signature blocks were requested.";
                }
                throw new IllegalArgumentException(str);
            }
            ArrayList arrayList2 = new ArrayList(1);
            Iterator it = arrayList.iterator();
            while (it.hasNext()) {
                ByteBuffer lengthPrefixedSlice = ApkSigningBlockUtils.getLengthPrefixedSlice(((SignatureInfo) it.next()).signatureBlock);
                while (lengthPrefixedSlice.hasRemaining()) {
                    try {
                        arrayList2.add(readFromSignedData(ApkSigningBlockUtils.getLengthPrefixedSlice(ApkSigningBlockUtils.getLengthPrefixedSlice(lengthPrefixedSlice))));
                    } catch (IllegalArgumentException unused3) {
                    }
                }
            }
            if (arrayList2.isEmpty()) {
                throw new IllegalArgumentException("The provided APK does not contain a valid lineage.");
            }
            if (arrayList2.size() > 1) {
                return consolidateLineages(arrayList2);
            }
            return (SigningCertificateLineage) arrayList2.get(0);
        } catch (ZipFormatException e) {
            throw new ApkFormatException(e.getMessage());
        }
    }

    public static SigningCertificateLineage readFromSignedData(ByteBuffer signedData) throws IOException, ApkFormatException {
        ApkSigningBlockUtils.getLengthPrefixedSlice(signedData);
        ApkSigningBlockUtils.getLengthPrefixedSlice(signedData);
        signedData.getInt();
        signedData.getInt();
        ByteBuffer lengthPrefixedSlice = ApkSigningBlockUtils.getLengthPrefixedSlice(signedData);
        ArrayList arrayList = new ArrayList(1);
        while (lengthPrefixedSlice.hasRemaining()) {
            ByteBuffer lengthPrefixedSlice2 = ApkSigningBlockUtils.getLengthPrefixedSlice(lengthPrefixedSlice);
            if (lengthPrefixedSlice2.getInt() == 1000370060) {
                arrayList.add(readFromV3AttributeValue(ByteBufferUtils.toByteArray(lengthPrefixedSlice2)));
            }
        }
        if (arrayList.isEmpty()) {
            throw new IllegalArgumentException("The signed data does not contain a valid lineage.");
        }
        if (arrayList.size() > 1) {
            return consolidateLineages(arrayList);
        }
        return (SigningCertificateLineage) arrayList.get(0);
    }

    public byte[] getBytes() {
        return write().array();
    }

    public void writeToFile(File file) throws IOException {
        if (file == null) {
            throw new NullPointerException("file == null");
        }
        writeToDataSink(new RandomAccessFileDataSink(new RandomAccessFile(file, "rw")));
    }

    public void writeToDataSink(DataSink dataSink) throws IOException {
        if (dataSink == null) {
            throw new NullPointerException("dataSink == null");
        }
        dataSink.consume(write());
    }

    public SigningCertificateLineage spawnDescendant(SignerConfig parent, SignerConfig child) throws CertificateEncodingException, InvalidKeyException, NoSuchAlgorithmException, SignatureException {
        if (parent == null || child == null) {
            throw new NullPointerException("can't add new descendant to lineage with null inputs");
        }
        return spawnDescendant(parent, child, new SignerCapabilities.Builder().build());
    }

    public SigningCertificateLineage spawnDescendant(SignerConfig parent, SignerConfig child, SignerCapabilities childCapabilities) throws CertificateEncodingException, InvalidKeyException, NoSuchAlgorithmException, SignatureException {
        if (parent == null) {
            throw new NullPointerException("parent == null");
        }
        if (child == null) {
            throw new NullPointerException("child == null");
        }
        if (childCapabilities == null) {
            throw new NullPointerException("childCapabilities == null");
        }
        if (this.mSigningLineage.isEmpty()) {
            throw new IllegalArgumentException("Cannot spawn descendant signing certificate on an empty SigningCertificateLineage: no parent node");
        }
        List<V3SigningCertificateLineage.SigningCertificateNode> list = this.mSigningLineage;
        V3SigningCertificateLineage.SigningCertificateNode signingCertificateNode = list.get(list.size() - 1);
        if (!Arrays.equals(signingCertificateNode.signingCert.getEncoded(), parent.getCertificate().getEncoded())) {
            throw new IllegalArgumentException("SignerConfig Certificate containing private key to sign the new SigningCertificateLineage record does not match the existing most recent record");
        }
        SignatureAlgorithm signatureAlgorithm = getSignatureAlgorithm(parent);
        ByteBuffer wrap = ByteBuffer.wrap(V3SigningCertificateLineage.encodeSignedData(child.getCertificate(), signatureAlgorithm.getId()));
        wrap.position(4);
        ByteBuffer allocate = ByteBuffer.allocate(wrap.remaining());
        allocate.put(wrap);
        byte[] array = allocate.array();
        ArrayList arrayList = new ArrayList(1);
        arrayList.add(parent.getCertificate());
        ApkSigningBlockUtils.SignerConfig signerConfig = new ApkSigningBlockUtils.SignerConfig();
        signerConfig.keyConfig = parent.getKeyConfig();
        signerConfig.certificates = arrayList;
        signerConfig.signatureAlgorithms = Collections.singletonList(signatureAlgorithm);
        List<Pair<Integer, byte[]>> generateSignaturesOverData = ApkSigningBlockUtils.generateSignaturesOverData(signerConfig, array);
        SignatureAlgorithm findById = SignatureAlgorithm.findById(generateSignaturesOverData.get(0).getFirst().intValue());
        byte[] second = generateSignaturesOverData.get(0).getSecond();
        signingCertificateNode.sigAlgorithm = findById;
        V3SigningCertificateLineage.SigningCertificateNode signingCertificateNode2 = new V3SigningCertificateLineage.SigningCertificateNode(child.getCertificate(), findById, null, second, childCapabilities.getFlags());
        ArrayList arrayList2 = new ArrayList(this.mSigningLineage);
        arrayList2.add(signingCertificateNode2);
        return new SigningCertificateLineage(this.mMinSdkVersion, arrayList2);
    }

    public int size() {
        return this.mSigningLineage.size();
    }

    private SignatureAlgorithm getSignatureAlgorithm(SignerConfig parent) throws InvalidKeyException {
        return V3SchemeSigner.getSuggestedSignatureAlgorithms(parent.getCertificate().getPublicKey(), this.mMinSdkVersion, false, false).get(0);
    }

    private SigningCertificateLineage spawnFirstDescendant(SignerConfig parent, SignerCapabilities signerCapabilities) {
        if (!this.mSigningLineage.isEmpty()) {
            throw new IllegalStateException("SigningCertificateLineage already has its first node");
        }
        try {
            getSignatureAlgorithm(parent);
            return new SigningCertificateLineage(this.mMinSdkVersion, Collections.singletonList(new V3SigningCertificateLineage.SigningCertificateNode(parent.getCertificate(), null, null, new byte[0], signerCapabilities.getFlags())));
        } catch (InvalidKeyException e) {
            throw new IllegalArgumentException("Algorithm associated with first signing certificate invalid on desired platform versions", e);
        }
    }

    private static SigningCertificateLineage read(ByteBuffer inputByteBuffer) throws IOException {
        ApkSigningBlockUtils.checkByteOrderLittleEndian(inputByteBuffer);
        if (inputByteBuffer.remaining() < 8) {
            throw new IllegalArgumentException("Improper SigningCertificateLineage format: insufficient data for header.");
        }
        if (inputByteBuffer.getInt() != 1056913873) {
            throw new IllegalArgumentException("Improper SigningCertificateLineage format: MAGIC header mismatch.");
        }
        return read(inputByteBuffer, inputByteBuffer.getInt());
    }

    private static SigningCertificateLineage read(ByteBuffer inputByteBuffer, int version) throws IOException {
        if (version == 1) {
            try {
                List<V3SigningCertificateLineage.SigningCertificateNode> readSigningCertificateLineage = V3SigningCertificateLineage.readSigningCertificateLineage(ApkSigningBlockUtils.getLengthPrefixedSlice(inputByteBuffer));
                return new SigningCertificateLineage(calculateMinSdkVersion(readSigningCertificateLineage), readSigningCertificateLineage);
            } catch (ApkFormatException e) {
                throw new IOException("Unable to read list of signing certificate nodes in SigningCertificateLineage", e);
            }
        }
        throw new IllegalArgumentException("Improper SigningCertificateLineage format: unrecognized version.");
    }

    private static int calculateMinSdkVersion(List<V3SigningCertificateLineage.SigningCertificateNode> nodes) {
        int minSdkVersion;
        if (nodes == null) {
            throw new IllegalArgumentException("Can't calculate minimum SDK version of null nodes");
        }
        int i = 28;
        for (V3SigningCertificateLineage.SigningCertificateNode signingCertificateNode : nodes) {
            if (signingCertificateNode.sigAlgorithm != null && (minSdkVersion = signingCertificateNode.sigAlgorithm.getMinSdkVersion()) > i) {
                i = minSdkVersion;
            }
        }
        return i;
    }

    private ByteBuffer write() {
        byte[] encodeSigningCertificateLineage = V3SigningCertificateLineage.encodeSigningCertificateLineage(this.mSigningLineage);
        ByteBuffer allocate = ByteBuffer.allocate(encodeSigningCertificateLineage.length + 12);
        allocate.order(ByteOrder.LITTLE_ENDIAN);
        allocate.putInt(MAGIC);
        allocate.putInt(1);
        allocate.putInt(encodeSigningCertificateLineage.length);
        allocate.put(encodeSigningCertificateLineage);
        allocate.flip();
        return allocate;
    }

    public byte[] encodeSigningCertificateLineage() {
        return V3SigningCertificateLineage.encodeSigningCertificateLineage(this.mSigningLineage);
    }

    public List<DefaultApkSignerEngine.SignerConfig> sortSignerConfigs(List<DefaultApkSignerEngine.SignerConfig> signerConfigs) {
        if (signerConfigs == null) {
            throw new NullPointerException("signerConfigs == null");
        }
        ArrayList arrayList = new ArrayList(signerConfigs.size());
        for (int i = 0; i < this.mSigningLineage.size(); i++) {
            int i2 = 0;
            while (true) {
                if (i2 < signerConfigs.size()) {
                    DefaultApkSignerEngine.SignerConfig signerConfig = signerConfigs.get(i2);
                    if (this.mSigningLineage.get(i).signingCert.equals(signerConfig.getCertificates().get(0))) {
                        arrayList.add(signerConfig);
                        break;
                    }
                    i2++;
                }
            }
        }
        if (arrayList.size() == signerConfigs.size()) {
            return arrayList;
        }
        throw new IllegalArgumentException("SignerConfigs supplied which are not present in the SigningCertificateLineage");
    }

    public SignerCapabilities getSignerCapabilities(SignerConfig config) {
        if (config == null) {
            throw new NullPointerException("config == null");
        }
        return getSignerCapabilities(config.getCertificate());
    }

    public SignerCapabilities getSignerCapabilities(X509Certificate cert) {
        if (cert == null) {
            throw new NullPointerException("cert == null");
        }
        for (int i = 0; i < this.mSigningLineage.size(); i++) {
            V3SigningCertificateLineage.SigningCertificateNode signingCertificateNode = this.mSigningLineage.get(i);
            if (signingCertificateNode.signingCert.equals(cert)) {
                return new SignerCapabilities.Builder(signingCertificateNode.flags).build();
            }
        }
        throw new IllegalArgumentException("Certificate (" + cert.getSubjectDN() + ") not found in the SigningCertificateLineage");
    }

    public void updateSignerCapabilities(SignerConfig config, SignerCapabilities capabilities) {
        if (config == null) {
            throw new NullPointerException("config == null");
        }
        updateSignerCapabilities(config.getCertificate(), capabilities);
    }

    public void updateSignerCapabilities(X509Certificate certificate, SignerCapabilities capabilities) {
        if (certificate == null) {
            throw new NullPointerException("config == null");
        }
        for (int i = 0; i < this.mSigningLineage.size(); i++) {
            V3SigningCertificateLineage.SigningCertificateNode signingCertificateNode = this.mSigningLineage.get(i);
            if (signingCertificateNode.signingCert.equals(certificate)) {
                signingCertificateNode.flags = new SignerCapabilities.Builder(signingCertificateNode.flags).setCallerConfiguredCapabilities(capabilities).build().getFlags();
                return;
            }
        }
        throw new IllegalArgumentException("Certificate (" + certificate.getSubjectDN() + ") not found in the SigningCertificateLineage");
    }

    public List<X509Certificate> getCertificatesInLineage() {
        ArrayList arrayList = new ArrayList();
        for (int i = 0; i < this.mSigningLineage.size(); i++) {
            arrayList.add(this.mSigningLineage.get(i).signingCert);
        }
        return arrayList;
    }

    public boolean isSignerInLineage(SignerConfig config) {
        if (config == null) {
            throw new NullPointerException("config == null");
        }
        return isCertificateInLineage(config.getCertificate());
    }

    public boolean isCertificateInLineage(X509Certificate cert) {
        if (cert == null) {
            throw new NullPointerException("cert == null");
        }
        for (int i = 0; i < this.mSigningLineage.size(); i++) {
            if (this.mSigningLineage.get(i).signingCert.equals(cert)) {
                return true;
            }
        }
        return false;
    }

    public boolean isCertificateLatestInLineage(X509Certificate cert) {
        if (cert == null) {
            throw new NullPointerException("cert == null");
        }
        return this.mSigningLineage.get(r1.size() - 1).signingCert.equals(cert);
    }

    public SigningCertificateLineage getSubLineage(X509Certificate x509Certificate) {
        if (x509Certificate == null) {
            throw new NullPointerException("x509Certificate == null");
        }
        for (int i = 0; i < this.mSigningLineage.size(); i++) {
            if (this.mSigningLineage.get(i).signingCert.equals(x509Certificate)) {
                return new SigningCertificateLineage(this.mMinSdkVersion, new ArrayList(this.mSigningLineage.subList(0, i + 1)));
            }
        }
        throw new IllegalArgumentException("Certificate not found in SigningCertificateLineage");
    }

    public static SigningCertificateLineage consolidateLineages(List<SigningCertificateLineage> lineages) {
        if (lineages == null || lineages.isEmpty()) {
            return null;
        }
        SigningCertificateLineage signingCertificateLineage = lineages.get(0);
        for (int i = 1; i < lineages.size(); i++) {
            signingCertificateLineage = signingCertificateLineage.mergeLineageWith(lineages.get(i));
        }
        return signingCertificateLineage;
    }

    public SigningCertificateLineage mergeLineageWith(SigningCertificateLineage otherLineage) {
        SigningCertificateLineage signingCertificateLineage;
        SigningCertificateLineage signingCertificateLineage2;
        int i = 0;
        if (otherLineage.isCertificateInLineage(this.mSigningLineage.get(0).signingCert)) {
            signingCertificateLineage2 = this;
            signingCertificateLineage = otherLineage;
        } else {
            signingCertificateLineage = this;
            signingCertificateLineage2 = otherLineage;
        }
        V3SigningCertificateLineage.SigningCertificateNode signingCertificateNode = signingCertificateLineage2.mSigningLineage.get(0);
        ArrayList arrayList = new ArrayList();
        while (true) {
            if (i >= signingCertificateLineage.size()) {
                break;
            }
            int i2 = i + 1;
            V3SigningCertificateLineage.SigningCertificateNode signingCertificateNode2 = signingCertificateLineage.mSigningLineage.get(i);
            if (signingCertificateNode2.signingCert.equals(signingCertificateNode.signingCert)) {
                i = i2;
                break;
            }
            arrayList.add(signingCertificateNode2);
            i = i2;
        }
        if (i == arrayList.size()) {
            throw new IllegalArgumentException("The provided lineage is not a descendant or an ancestor of this lineage");
        }
        arrayList.add(signingCertificateNode);
        int i3 = 1;
        while (i < signingCertificateLineage.size() && i3 < signingCertificateLineage2.size()) {
            int i4 = i + 1;
            V3SigningCertificateLineage.SigningCertificateNode signingCertificateNode3 = signingCertificateLineage.mSigningLineage.get(i);
            int i5 = i3 + 1;
            V3SigningCertificateLineage.SigningCertificateNode signingCertificateNode4 = signingCertificateLineage2.mSigningLineage.get(i3);
            if (!signingCertificateNode3.signingCert.equals(signingCertificateNode4.signingCert)) {
                throw new IllegalArgumentException("The provided lineage diverges from this lineage");
            }
            arrayList.add(signingCertificateNode4);
            i = i4;
            i3 = i5;
        }
        while (i < signingCertificateLineage.size()) {
            arrayList.add(signingCertificateLineage.mSigningLineage.get(i));
            i++;
        }
        while (i3 < signingCertificateLineage2.size()) {
            arrayList.add(signingCertificateLineage2.mSigningLineage.get(i3));
            i3++;
        }
        return new SigningCertificateLineage(Math.min(this.mMinSdkVersion, otherLineage.mMinSdkVersion), arrayList);
    }

    public static boolean checkLineagesCompatibility(SigningCertificateLineage oldLineage, SigningCertificateLineage newLineage) {
        ArrayList arrayList;
        ArrayList arrayList2;
        if (oldLineage == null) {
            arrayList = new ArrayList();
        } else {
            arrayList = new ArrayList(oldLineage.getCertificatesInLineage());
        }
        if (newLineage == null) {
            arrayList2 = new ArrayList();
        } else {
            arrayList2 = new ArrayList(newLineage.getCertificatesInLineage());
        }
        if (arrayList.isEmpty()) {
            return true;
        }
        if (arrayList2.isEmpty()) {
            return false;
        }
        if (arrayList2.size() >= arrayList.size() && arrayList2.subList(0, arrayList.size()).equals(arrayList)) {
            return true;
        }
        ArrayList arrayList3 = new ArrayList(arrayList2);
        ArrayList arrayList4 = new ArrayList(arrayList);
        int lastIndexOf = arrayList3.lastIndexOf(arrayList4.get(arrayList4.size() - 1));
        if (lastIndexOf >= 0) {
            return arrayList3.subList(0, lastIndexOf + 1).equals(arrayList4.subList((arrayList.size() - 1) - lastIndexOf, arrayList4.size()));
        }
        return arrayList.subList(0, arrayList2.size()).equals(arrayList2) && oldLineage.getSignerCapabilities((X509Certificate) arrayList.get(arrayList2.size() - 1)).hasRollback();
    }

    public static class SignerCapabilities {
        private final int mCallerConfiguredFlags;
        private final int mFlags;

        private SignerCapabilities(int flags) {
            this(flags, 0);
        }

        private SignerCapabilities(int flags, int callerConfiguredFlags) {
            this.mFlags = flags;
            this.mCallerConfiguredFlags = callerConfiguredFlags;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public int getFlags() {
            return this.mFlags;
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            return (other instanceof SignerCapabilities) && this.mFlags == ((SignerCapabilities) other).mFlags;
        }

        public int hashCode() {
            return this.mFlags * 31;
        }

        public boolean hasInstalledData() {
            return (this.mFlags & 1) != 0;
        }

        public boolean hasSharedUid() {
            return (this.mFlags & 2) != 0;
        }

        public boolean hasPermission() {
            return (this.mFlags & 4) != 0;
        }

        public boolean hasRollback() {
            return (this.mFlags & 8) != 0;
        }

        public boolean hasAuth() {
            return (this.mFlags & 16) != 0;
        }

        public static class Builder {
            private int mCallerConfiguredFlags;
            private int mFlags;

            public Builder() {
                this.mFlags = SigningCertificateLineage.calculateDefaultFlags();
            }

            public Builder(int flags) {
                this.mFlags = flags;
            }

            public Builder setInstalledData(boolean enabled) {
                this.mCallerConfiguredFlags |= 1;
                int i = this.mFlags;
                if (enabled) {
                    this.mFlags = i | 1;
                    return this;
                }
                this.mFlags = i & (-2);
                return this;
            }

            public Builder setSharedUid(boolean enabled) {
                this.mCallerConfiguredFlags |= 2;
                int i = this.mFlags;
                if (enabled) {
                    this.mFlags = i | 2;
                    return this;
                }
                this.mFlags = i & (-3);
                return this;
            }

            public Builder setPermission(boolean enabled) {
                this.mCallerConfiguredFlags |= 4;
                int i = this.mFlags;
                if (enabled) {
                    this.mFlags = i | 4;
                    return this;
                }
                this.mFlags = i & (-5);
                return this;
            }

            public Builder setRollback(boolean enabled) {
                this.mCallerConfiguredFlags |= 8;
                int i = this.mFlags;
                if (enabled) {
                    this.mFlags = i | 8;
                    return this;
                }
                this.mFlags = i & (-9);
                return this;
            }

            public Builder setAuth(boolean enabled) {
                this.mCallerConfiguredFlags |= 16;
                int i = this.mFlags;
                if (enabled) {
                    this.mFlags = i | 16;
                    return this;
                }
                this.mFlags = i & (-17);
                return this;
            }

            public Builder setCallerConfiguredCapabilities(SignerCapabilities capabilities) {
                this.mFlags = (this.mFlags & (~capabilities.mCallerConfiguredFlags)) | (capabilities.mFlags & capabilities.mCallerConfiguredFlags);
                return this;
            }

            public SignerCapabilities build() {
                return new SignerCapabilities(this.mFlags, this.mCallerConfiguredFlags);
            }
        }
    }

    public static class SignerConfig {
        private final X509Certificate mCertificate;
        private final KeyConfig mKeyConfig;

        static /* synthetic */ PrivateKey lambda$getPrivateKey$1(KeyConfig.Kms kms) {
            return null;
        }

        private SignerConfig(KeyConfig keyConfig, X509Certificate certificate) {
            this.mKeyConfig = keyConfig;
            this.mCertificate = certificate;
        }

        @Deprecated
        public PrivateKey getPrivateKey() {
            return (PrivateKey) this.mKeyConfig.match(new Function() { // from class: com.android.apksig.SigningCertificateLineage$SignerConfig$$ExternalSyntheticLambda0
                @Override // java.util.function.Function
                public final Object apply(Object obj) {
                    PrivateKey privateKey;
                    privateKey = ((KeyConfig.Jca) obj).privateKey;
                    return privateKey;
                }
            }, new Function() { // from class: com.android.apksig.SigningCertificateLineage$SignerConfig$$ExternalSyntheticLambda1
                @Override // java.util.function.Function
                public final Object apply(Object obj) {
                    return SigningCertificateLineage.SignerConfig.lambda$getPrivateKey$1((KeyConfig.Kms) obj);
                }
            });
        }

        public KeyConfig getKeyConfig() {
            return this.mKeyConfig;
        }

        public X509Certificate getCertificate() {
            return this.mCertificate;
        }

        public static class Builder {
            private final X509Certificate mCertificate;
            private final KeyConfig mKeyConfig;

            @Deprecated
            public Builder(PrivateKey privateKey, X509Certificate certificate) {
                this.mKeyConfig = new KeyConfig.Jca(privateKey);
                this.mCertificate = certificate;
            }

            public Builder(KeyConfig keyConfig, X509Certificate certificate) {
                this.mKeyConfig = keyConfig;
                this.mCertificate = certificate;
            }

            public SignerConfig build() {
                return new SignerConfig(this.mKeyConfig, this.mCertificate);
            }
        }
    }

    public static class Builder {
        private int mMinSdkVersion;
        private SignerCapabilities mNewCapabilities;
        private final SignerConfig mNewSignerConfig;
        private SignerCapabilities mOriginalCapabilities;
        private final SignerConfig mOriginalSignerConfig;

        public Builder(SignerConfig originalSignerConfig, SignerConfig newSignerConfig) {
            if (originalSignerConfig == null || newSignerConfig == null) {
                throw new NullPointerException("Can't pass null SignerConfigs when constructing a new SigningCertificateLineage");
            }
            this.mOriginalSignerConfig = originalSignerConfig;
            this.mNewSignerConfig = newSignerConfig;
        }

        public Builder(SignerConfig originalSignerConfig) {
            if (originalSignerConfig == null) {
                throw new NullPointerException("Can't pass null SignerConfigs when constructing a new SigningCertificateLineage");
            }
            this.mOriginalSignerConfig = originalSignerConfig;
            this.mNewSignerConfig = null;
        }

        public Builder setMinSdkVersion(int minSdkVersion) {
            this.mMinSdkVersion = minSdkVersion;
            return this;
        }

        public Builder setOriginalCapabilities(SignerCapabilities signerCapabilities) {
            if (signerCapabilities == null) {
                throw new NullPointerException("signerCapabilities == null");
            }
            this.mOriginalCapabilities = signerCapabilities;
            return this;
        }

        public Builder setNewCapabilities(SignerCapabilities signerCapabilities) {
            if (signerCapabilities == null) {
                throw new NullPointerException("signerCapabilities == null");
            }
            this.mNewCapabilities = signerCapabilities;
            return this;
        }

        public SigningCertificateLineage build() throws CertificateEncodingException, InvalidKeyException, NoSuchAlgorithmException, SignatureException {
            if (this.mMinSdkVersion < 28) {
                this.mMinSdkVersion = 28;
            }
            SignerCapabilities signerCapabilities = this.mOriginalCapabilities;
            if (signerCapabilities == null) {
                signerCapabilities = new SignerCapabilities.Builder().build();
                this.mOriginalCapabilities = signerCapabilities;
            }
            if (this.mNewSignerConfig == null) {
                return SigningCertificateLineage.createSigningLineage(this.mMinSdkVersion, this.mOriginalSignerConfig, signerCapabilities);
            }
            SignerCapabilities signerCapabilities2 = this.mNewCapabilities;
            if (signerCapabilities2 == null) {
                signerCapabilities2 = new SignerCapabilities.Builder().build();
                this.mNewCapabilities = signerCapabilities2;
            }
            return SigningCertificateLineage.createSigningLineage(this.mMinSdkVersion, this.mOriginalSignerConfig, this.mOriginalCapabilities, this.mNewSignerConfig, signerCapabilities2);
        }
    }
}
