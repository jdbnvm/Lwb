package com.android.apksig.internal.apk.p005v3;

import com.android.apksig.apk.ApkFormatException;
import com.android.apksig.internal.apk.ApkSigningBlockUtils;
import com.android.apksig.internal.apk.SignatureAlgorithm;
import com.android.apksig.internal.util.GuaranteedEncodedFormX509Certificate;
import com.android.apksig.internal.util.X509CertificateUtils;
import java.io.IOException;
import java.nio.BufferUnderflowException;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.security.InvalidAlgorithmParameterException;
import java.security.InvalidKeyException;
import java.security.NoSuchAlgorithmException;
import java.security.PublicKey;
import java.security.Signature;
import java.security.SignatureException;
import java.security.cert.CertificateEncodingException;
import java.security.cert.CertificateException;
import java.security.cert.X509Certificate;
import java.security.spec.AlgorithmParameterSpec;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Objects;

/* loaded from: classes2.dex */
public class V3SigningCertificateLineage {
    private static final int CURRENT_VERSION = 1;
    private static final int FIRST_VERSION = 1;

    public static List<SigningCertificateNode> readSigningCertificateLineage(ByteBuffer inputBytes) throws IOException {
        ArrayList arrayList = new ArrayList();
        GuaranteedEncodedFormX509Certificate guaranteedEncodedFormX509Certificate = null;
        if (inputBytes == null || !inputBytes.hasRemaining()) {
            return null;
        }
        ApkSigningBlockUtils.checkByteOrderLittleEndian(inputBytes);
        int i = 0;
        try {
            if (inputBytes.getInt() != 1) {
                throw new IllegalArgumentException("Encoded SigningCertificateLineage has a version different than any of which we are aware");
            }
            HashSet hashSet = new HashSet();
            int i2 = 0;
            while (inputBytes.hasRemaining()) {
                i++;
                ByteBuffer lengthPrefixedSlice = ApkSigningBlockUtils.getLengthPrefixedSlice(inputBytes);
                ByteBuffer lengthPrefixedSlice2 = ApkSigningBlockUtils.getLengthPrefixedSlice(lengthPrefixedSlice);
                int i3 = lengthPrefixedSlice.getInt();
                int i4 = lengthPrefixedSlice.getInt();
                SignatureAlgorithm findById = SignatureAlgorithm.findById(i2);
                byte[] readLengthPrefixedByteArray = ApkSigningBlockUtils.readLengthPrefixedByteArray(lengthPrefixedSlice);
                if (guaranteedEncodedFormX509Certificate != null) {
                    String first = findById.getJcaSignatureAlgorithmAndParams().getFirst();
                    AlgorithmParameterSpec second = findById.getJcaSignatureAlgorithmAndParams().getSecond();
                    PublicKey publicKey = guaranteedEncodedFormX509Certificate.getPublicKey();
                    Signature signature = Signature.getInstance(first);
                    signature.initVerify(publicKey);
                    if (second != null) {
                        signature.setParameter(second);
                    }
                    signature.update(lengthPrefixedSlice2);
                    if (!signature.verify(readLengthPrefixedByteArray)) {
                        throw new SecurityException("Unable to verify signature of certificate #" + i + " using " + first + " when verifying V3SigningCertificateLineage object");
                    }
                }
                lengthPrefixedSlice2.rewind();
                byte[] readLengthPrefixedByteArray2 = ApkSigningBlockUtils.readLengthPrefixedByteArray(lengthPrefixedSlice2);
                int i5 = lengthPrefixedSlice2.getInt();
                if (guaranteedEncodedFormX509Certificate != null && i2 != i5) {
                    throw new SecurityException("Signing algorithm ID mismatch for certificate #" + lengthPrefixedSlice + " when verifying V3SigningCertificateLineage object");
                }
                GuaranteedEncodedFormX509Certificate guaranteedEncodedFormX509Certificate2 = new GuaranteedEncodedFormX509Certificate(X509CertificateUtils.generateCertificate(readLengthPrefixedByteArray2), readLengthPrefixedByteArray2);
                if (hashSet.contains(guaranteedEncodedFormX509Certificate2)) {
                    throw new SecurityException("Encountered duplicate entries in SigningCertificateLineage at certificate #" + i + ".  All signing certificates should be unique");
                }
                hashSet.add(guaranteedEncodedFormX509Certificate2);
                arrayList.add(new SigningCertificateNode(guaranteedEncodedFormX509Certificate2, SignatureAlgorithm.findById(i5), SignatureAlgorithm.findById(i4), readLengthPrefixedByteArray, i3));
                guaranteedEncodedFormX509Certificate = guaranteedEncodedFormX509Certificate2;
                i2 = i4;
            }
            return arrayList;
        } catch (ApkFormatException e) {
            e = e;
            throw new IOException("Failed to parse V3SigningCertificateLineage object", e);
        } catch (BufferUnderflowException e2) {
            e = e2;
            throw new IOException("Failed to parse V3SigningCertificateLineage object", e);
        } catch (InvalidAlgorithmParameterException e3) {
            e = e3;
            throw new SecurityException("Failed to verify signature over signed data for certificate #0 when parsing V3SigningCertificateLineage object", e);
        } catch (InvalidKeyException e4) {
            e = e4;
            throw new SecurityException("Failed to verify signature over signed data for certificate #0 when parsing V3SigningCertificateLineage object", e);
        } catch (NoSuchAlgorithmException e5) {
            e = e5;
            throw new SecurityException("Failed to verify signature over signed data for certificate #0 when parsing V3SigningCertificateLineage object", e);
        } catch (SignatureException e6) {
            e = e6;
            throw new SecurityException("Failed to verify signature over signed data for certificate #0 when parsing V3SigningCertificateLineage object", e);
        } catch (CertificateException e7) {
            throw new SecurityException("Failed to decode certificate #0 when parsing V3SigningCertificateLineage object", e7);
        }
    }

    public static byte[] encodeSigningCertificateLineage(List<SigningCertificateNode> signingCertificateLineage) {
        ArrayList arrayList = new ArrayList();
        Iterator<SigningCertificateNode> it = signingCertificateLineage.iterator();
        while (it.hasNext()) {
            arrayList.add(encodeSigningCertificateNode(it.next()));
        }
        byte[] encodeAsSequenceOfLengthPrefixedElements = ApkSigningBlockUtils.encodeAsSequenceOfLengthPrefixedElements(arrayList);
        ByteBuffer allocate = ByteBuffer.allocate(encodeAsSequenceOfLengthPrefixedElements.length + 4);
        allocate.order(ByteOrder.LITTLE_ENDIAN);
        allocate.putInt(1);
        allocate.put(encodeAsSequenceOfLengthPrefixedElements);
        return allocate.array();
    }

    public static byte[] encodeSigningCertificateNode(SigningCertificateNode node) {
        int id = node.parentSigAlgorithm != null ? node.parentSigAlgorithm.getId() : 0;
        int id2 = node.sigAlgorithm != null ? node.sigAlgorithm.getId() : 0;
        byte[] encodeSignedData = encodeSignedData(node.signingCert, id);
        byte[] encodeAsLengthPrefixedElement = ApkSigningBlockUtils.encodeAsLengthPrefixedElement(node.signature);
        ByteBuffer allocate = ByteBuffer.allocate(encodeSignedData.length + 8 + encodeAsLengthPrefixedElement.length);
        allocate.order(ByteOrder.LITTLE_ENDIAN);
        allocate.put(encodeSignedData);
        allocate.putInt(node.flags);
        allocate.putInt(id2);
        allocate.put(encodeAsLengthPrefixedElement);
        return allocate.array();
    }

    public static byte[] encodeSignedData(X509Certificate certificate, int flags) {
        try {
            byte[] encodeAsLengthPrefixedElement = ApkSigningBlockUtils.encodeAsLengthPrefixedElement(certificate.getEncoded());
            ByteBuffer allocate = ByteBuffer.allocate(encodeAsLengthPrefixedElement.length + 4);
            allocate.order(ByteOrder.LITTLE_ENDIAN);
            allocate.put(encodeAsLengthPrefixedElement);
            allocate.putInt(flags);
            return ApkSigningBlockUtils.encodeAsLengthPrefixedElement(allocate.array());
        } catch (CertificateEncodingException e) {
            throw new RuntimeException("Failed to encode V3SigningCertificateLineage certificate", e);
        }
    }

    public static class SigningCertificateNode {
        public int flags;
        public final SignatureAlgorithm parentSigAlgorithm;
        public SignatureAlgorithm sigAlgorithm;
        public final byte[] signature;
        public final X509Certificate signingCert;

        public SigningCertificateNode(X509Certificate signingCert, SignatureAlgorithm parentSigAlgorithm, SignatureAlgorithm sigAlgorithm, byte[] signature, int flags) {
            this.signingCert = signingCert;
            this.parentSigAlgorithm = parentSigAlgorithm;
            this.sigAlgorithm = sigAlgorithm;
            this.signature = signature;
            this.flags = flags;
        }

        public boolean equals(Object o) {
            if (this == o) {
                return true;
            }
            if (!(o instanceof SigningCertificateNode)) {
                return false;
            }
            SigningCertificateNode signingCertificateNode = (SigningCertificateNode) o;
            return this.signingCert.equals(signingCertificateNode.signingCert) && this.parentSigAlgorithm == signingCertificateNode.parentSigAlgorithm && this.sigAlgorithm == signingCertificateNode.sigAlgorithm && Arrays.equals(this.signature, signingCertificateNode.signature) && this.flags == signingCertificateNode.flags;
        }

        public int hashCode() {
            return (Objects.hash(this.signingCert, this.parentSigAlgorithm, this.sigAlgorithm, Integer.valueOf(this.flags)) * 31) + Arrays.hashCode(this.signature);
        }
    }
}
