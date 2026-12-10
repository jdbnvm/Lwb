package com.android.apksig.internal.apk.p006v4;

import com.android.apksig.apk.ApkUtils;
import com.android.apksig.internal.apk.ApkSigningBlockUtils;
import com.android.apksig.internal.apk.ContentDigestAlgorithm;
import com.android.apksig.internal.apk.SignatureAlgorithm;
import com.android.apksig.internal.apk.p004v2.V2SchemeVerifier;
import com.android.apksig.internal.apk.p005v3.V3SchemeSigner;
import com.android.apksig.internal.apk.p005v3.V3SchemeVerifier;
import com.android.apksig.internal.apk.p006v4.V4Signature;
import com.android.apksig.internal.util.Pair;
import com.android.apksig.util.DataSource;
import com.android.apksig.zip.ZipFormatException;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.security.InvalidKeyException;
import java.security.NoSuchAlgorithmException;
import java.security.PublicKey;
import java.security.SignatureException;
import java.security.cert.CertificateEncodingException;
import java.util.Collections;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.ListIterator;
import java.util.Map;

/* loaded from: classes2.dex */
public abstract class V4SchemeSigner {
    private V4SchemeSigner() {
    }

    public static class SignerConfig {
        public final ApkSigningBlockUtils.SignerConfig v41Config;
        public final ApkSigningBlockUtils.SignerConfig v4Config;

        public SignerConfig(List<ApkSigningBlockUtils.SignerConfig> v4Configs, List<ApkSigningBlockUtils.SignerConfig> v41Configs) throws InvalidKeyException {
            if (v4Configs == null || v4Configs.size() != 1) {
                throw new InvalidKeyException("Only accepting one signer config for V4 Signature.");
            }
            if (v41Configs != null && v41Configs.size() != 1) {
                throw new InvalidKeyException("Only accepting one signer config for V4.1 Signature.");
            }
            this.v4Config = v4Configs.get(0);
            this.v41Config = v41Configs != null ? v41Configs.get(0) : null;
        }
    }

    public static List<SignatureAlgorithm> getSuggestedSignatureAlgorithms(PublicKey signingKey, int minSdkVersion, boolean apkSigningBlockPaddingSupported, boolean deterministicDsaSigning) throws InvalidKeyException {
        List<SignatureAlgorithm> suggestedSignatureAlgorithms = V3SchemeSigner.getSuggestedSignatureAlgorithms(signingKey, minSdkVersion, apkSigningBlockPaddingSupported, deterministicDsaSigning);
        ListIterator<SignatureAlgorithm> listIterator = suggestedSignatureAlgorithms.listIterator();
        while (listIterator.hasNext()) {
            if (!isSupported(listIterator.next().getContentDigestAlgorithm(), false)) {
                listIterator.remove();
            }
        }
        return suggestedSignatureAlgorithms;
    }

    public static void generateV4Signature(DataSource apkContent, SignerConfig signerConfig, File outputFile) throws IOException, InvalidKeyException, NoSuchAlgorithmException {
        Pair<V4Signature, byte[]> generateV4Signature = generateV4Signature(apkContent, signerConfig);
        try {
            FileOutputStream fileOutputStream = new FileOutputStream(outputFile);
            try {
                generateV4Signature.getFirst().writeTo(fileOutputStream);
                V4Signature.writeBytes(fileOutputStream, generateV4Signature.getSecond());
                fileOutputStream.close();
            } finally {
            }
        } catch (IOException e) {
            outputFile.delete();
            throw e;
        }
    }

    public static Pair<V4Signature, byte[]> generateV4Signature(DataSource apkContent, SignerConfig signerConfig) throws IOException, InvalidKeyException, NoSuchAlgorithmException {
        long size = apkContent.size();
        Map<Integer, byte[]> apkDigests = getApkDigests(apkContent);
        ApkSigningBlockUtils.VerityTreeAndDigest computeChunkVerityTreeAndDigest = ApkSigningBlockUtils.computeChunkVerityTreeAndDigest(apkContent);
        ContentDigestAlgorithm contentDigestAlgorithm = computeChunkVerityTreeAndDigest.contentDigestAlgorithm;
        byte[] bArr = computeChunkVerityTreeAndDigest.rootHash;
        byte[] bArr2 = computeChunkVerityTreeAndDigest.tree;
        Pair<Integer, Byte> convertToV4HashingInfo = convertToV4HashingInfo(contentDigestAlgorithm);
        try {
            return Pair.m86of(generateSignature(signerConfig, new V4Signature.HashingInfo(convertToV4HashingInfo.getFirst().intValue(), convertToV4HashingInfo.getSecond().byteValue(), null, bArr), apkDigests, null, size), bArr2);
        } catch (InvalidKeyException | SignatureException | CertificateEncodingException e) {
            throw new InvalidKeyException("Signer failed", e);
        }
    }

    private static V4Signature.SigningInfo generateSigningInfo(ApkSigningBlockUtils.SignerConfig signerConfig, V4Signature.HashingInfo hashingInfo, byte[] apkDigest, byte[] additionalData, long fileSize) throws NoSuchAlgorithmException, InvalidKeyException, SignatureException, CertificateEncodingException {
        if (signerConfig.certificates.isEmpty()) {
            throw new SignatureException("No certificates configured for signer");
        }
        if (signerConfig.certificates.size() != 1) {
            throw new CertificateEncodingException("Should only have one certificate");
        }
        PublicKey publicKey = signerConfig.certificates.get(0).getPublicKey();
        byte[] bArr = ApkSigningBlockUtils.encodeCertificates(signerConfig.certificates).get(0);
        List<Pair<Integer, byte[]>> generateSignaturesOverData = ApkSigningBlockUtils.generateSignaturesOverData(signerConfig, V4Signature.getSignedData(fileSize, hashingInfo, new V4Signature.SigningInfo(apkDigest, bArr, additionalData, publicKey.getEncoded(), -1, null)));
        if (generateSignaturesOverData.size() != 1) {
            throw new SignatureException("Should only be one signature generated");
        }
        return new V4Signature.SigningInfo(apkDigest, bArr, additionalData, publicKey.getEncoded(), generateSignaturesOverData.get(0).getFirst().intValue(), generateSignaturesOverData.get(0).getSecond());
    }

    private static V4Signature generateSignature(SignerConfig signerConfig, V4Signature.HashingInfo hashingInfo, Map<Integer, byte[]> apkDigests, byte[] additionalData, long fileSize) throws NoSuchAlgorithmException, InvalidKeyException, SignatureException, CertificateEncodingException {
        byte[] bArr;
        V4Signature.SigningInfos signingInfos;
        if (apkDigests.containsKey(3)) {
            bArr = apkDigests.get(3);
        } else {
            bArr = apkDigests.get(2);
        }
        V4Signature.SigningInfo generateSigningInfo = generateSigningInfo(signerConfig.v4Config, hashingInfo, bArr, additionalData, fileSize);
        if (signerConfig.v41Config != null) {
            if (!apkDigests.containsKey(31)) {
                throw new IllegalStateException("V4.1 cannot be signed without a V3.1 content digest");
            }
            signingInfos = new V4Signature.SigningInfos(generateSigningInfo, new V4Signature.SigningInfoBlock(462663009, generateSigningInfo(signerConfig.v41Config, hashingInfo, apkDigests.get(31), additionalData, fileSize).toByteArray()));
        } else {
            signingInfos = new V4Signature.SigningInfos(generateSigningInfo);
        }
        return new V4Signature(2, hashingInfo.toByteArray(), signingInfos.toByteArray());
    }

    private static Map<Integer, byte[]> getApkDigests(DataSource apk) throws IOException {
        try {
            ApkUtils.ZipSections findZipSections = ApkUtils.findZipSections(apk);
            HashMap hashMap = new HashMap(1);
            try {
                hashMap.put(31, getBestV3Digest(apk, findZipSections, 31));
            } catch (SignatureException unused) {
            }
            SignatureException signatureException = null;
            try {
                hashMap.put(3, getBestV3Digest(apk, findZipSections, 3));
                e = null;
            } catch (SignatureException e) {
                e = e;
            }
            try {
                hashMap.put(2, getBestV2Digest(apk, findZipSections));
            } catch (SignatureException e2) {
                signatureException = e2;
            }
            if (hashMap.size() > 0) {
                return hashMap;
            }
            throw new IOException("Failed to obtain v2/v3 digest, v3 exception: " + e + ", v2 exception: " + signatureException);
        } catch (ZipFormatException e3) {
            throw new IOException("Malformed APK: not a ZIP archive", e3);
        }
    }

    private static byte[] getBestV3Digest(DataSource apk, ApkUtils.ZipSections zipSections, int v3SchemeVersion) throws SignatureException {
        int i;
        HashSet hashSet = new HashSet(1);
        ApkSigningBlockUtils.Result result = new ApkSigningBlockUtils.Result(v3SchemeVersion);
        if (v3SchemeVersion == 3) {
            i = -262969152;
        } else {
            if (v3SchemeVersion != 31) {
                throw new IllegalArgumentException("Invalid V3 scheme provided: " + v3SchemeVersion);
            }
            i = 462663009;
        }
        try {
            V3SchemeVerifier.parseSigners(ApkSigningBlockUtils.findSignature(apk, zipSections, i, result).signatureBlock, hashSet, result);
            if (result.signers.size() != 1) {
                throw new SignatureException("Should only have one signer, errors: " + result.getErrors());
            }
            ApkSigningBlockUtils.Result.SignerInfo signerInfo = result.signers.get(0);
            if (signerInfo.containsErrors()) {
                throw new SignatureException("Parsing failed: " + signerInfo.getErrors());
            }
            return pickBestDigest(result.signers.get(0).contentDigests);
        } catch (Exception e) {
            throw new SignatureException("Failed to extract and parse v3 block", e);
        }
    }

    private static byte[] getBestV2Digest(DataSource apk, ApkUtils.ZipSections zipSections) throws SignatureException {
        HashSet hashSet = new HashSet(1);
        HashSet hashSet2 = new HashSet(1);
        ApkSigningBlockUtils.Result result = new ApkSigningBlockUtils.Result(2);
        try {
            V2SchemeVerifier.parseSigners(ApkSigningBlockUtils.findSignature(apk, zipSections, 1896449818, result).signatureBlock, hashSet, Collections.emptyMap(), hashSet2, Integer.MAX_VALUE, Integer.MAX_VALUE, result);
            if (result.signers.size() != 1) {
                throw new SignatureException("Should only have one signer, errors: " + result.getErrors());
            }
            ApkSigningBlockUtils.Result.SignerInfo signerInfo = result.signers.get(0);
            if (signerInfo.containsErrors()) {
                throw new SignatureException("Parsing failed: " + signerInfo.getErrors());
            }
            return pickBestDigest(signerInfo.contentDigests);
        } catch (Exception e) {
            throw new SignatureException("Failed to extract and parse v2 block", e);
        }
    }

    private static byte[] pickBestDigest(List<ApkSigningBlockUtils.Result.SignerInfo.ContentDigest> contentDigests) throws SignatureException {
        int digestAlgorithmSortingOrder;
        if (contentDigests == null || contentDigests.isEmpty()) {
            throw new SignatureException("Should have at least one digest");
        }
        int i = -1;
        byte[] bArr = null;
        for (ApkSigningBlockUtils.Result.SignerInfo.ContentDigest contentDigest : contentDigests) {
            ContentDigestAlgorithm contentDigestAlgorithm = SignatureAlgorithm.findById(contentDigest.getSignatureAlgorithmId()).getContentDigestAlgorithm();
            if (isSupported(contentDigestAlgorithm, true) && i < (digestAlgorithmSortingOrder = digestAlgorithmSortingOrder(contentDigestAlgorithm))) {
                bArr = contentDigest.getValue();
                i = digestAlgorithmSortingOrder;
            }
        }
        if (bArr != null) {
            return bArr;
        }
        throw new SignatureException("Failed to find a supported digest in the source APK");
    }

    /* renamed from: com.android.apksig.internal.apk.v4.V4SchemeSigner$1 */
    static /* synthetic */ class C08761 {

        /* renamed from: $SwitchMap$com$android$apksig$internal$apk$ContentDigestAlgorithm */
        static final /* synthetic */ int[] f239x5cfc638a;

        static {
            int[] iArr = new int[ContentDigestAlgorithm.values().length];
            f239x5cfc638a = iArr;
            try {
                iArr[ContentDigestAlgorithm.CHUNKED_SHA256.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                f239x5cfc638a[ContentDigestAlgorithm.VERITY_CHUNKED_SHA256.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                f239x5cfc638a[ContentDigestAlgorithm.CHUNKED_SHA512.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
        }
    }

    public static int digestAlgorithmSortingOrder(ContentDigestAlgorithm contentDigestAlgorithm) {
        int i = C08761.f239x5cfc638a[contentDigestAlgorithm.ordinal()];
        if (i == 1) {
            return 0;
        }
        if (i != 2) {
            return i != 3 ? -1 : 2;
        }
        return 1;
    }

    private static boolean isSupported(final ContentDigestAlgorithm contentDigestAlgorithm, boolean forV3Digest) {
        if (contentDigestAlgorithm == null) {
            return false;
        }
        if (contentDigestAlgorithm == ContentDigestAlgorithm.CHUNKED_SHA256 || contentDigestAlgorithm == ContentDigestAlgorithm.CHUNKED_SHA512) {
            return true;
        }
        return forV3Digest && contentDigestAlgorithm == ContentDigestAlgorithm.VERITY_CHUNKED_SHA256;
    }

    private static Pair<Integer, Byte> convertToV4HashingInfo(ContentDigestAlgorithm algorithm) throws NoSuchAlgorithmException {
        if (C08761.f239x5cfc638a[algorithm.ordinal()] == 2) {
            return Pair.m86of(1, (byte) 12);
        }
        throw new NoSuchAlgorithmException("Invalid hash algorithm, only SHA2-256 over 4 KB chunks supported.");
    }
}
