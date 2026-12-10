package com.android.apksig.internal.apk.stamp;

import com.android.apksig.apk.ApkFormatException;
import com.android.apksig.internal.apk.ApkSigningBlockUtilsLite;
import com.android.apksig.internal.apk.SignatureAlgorithm;
import com.android.apksig.internal.util.GuaranteedEncodedFormX509Certificate;
import java.io.ByteArrayInputStream;
import java.io.IOException;
import java.nio.BufferUnderflowException;
import java.nio.ByteBuffer;
import java.security.InvalidAlgorithmParameterException;
import java.security.InvalidKeyException;
import java.security.NoSuchAlgorithmException;
import java.security.PublicKey;
import java.security.Signature;
import java.security.SignatureException;
import java.security.cert.CertificateException;
import java.security.cert.CertificateFactory;
import java.security.cert.X509Certificate;
import java.security.spec.AlgorithmParameterSpec;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashSet;
import java.util.List;

/* loaded from: classes2.dex */
public class SourceStampCertificateLineage {
    private static final int CURRENT_VERSION = 1;
    private static final int FIRST_VERSION = 1;

    public static List<SigningCertificateNode> readSigningCertificateLineage(ByteBuffer inputBytes) throws IOException {
        GuaranteedEncodedFormX509Certificate guaranteedEncodedFormX509Certificate;
        ArrayList arrayList = new ArrayList();
        GuaranteedEncodedFormX509Certificate guaranteedEncodedFormX509Certificate2 = null;
        if (inputBytes == null || !inputBytes.hasRemaining()) {
            return null;
        }
        ApkSigningBlockUtilsLite.checkByteOrderLittleEndian(inputBytes);
        try {
            CertificateFactory certificateFactory = CertificateFactory.getInstance("X.509");
            int i = 0;
            try {
                if (inputBytes.getInt() != 1) {
                    throw new IllegalArgumentException("Encoded SigningCertificateLineage has a version different than any of which we are aware");
                }
                HashSet hashSet = new HashSet();
                int i2 = 0;
                while (inputBytes.hasRemaining()) {
                    i++;
                    ByteBuffer lengthPrefixedSlice = ApkSigningBlockUtilsLite.getLengthPrefixedSlice(inputBytes);
                    ByteBuffer lengthPrefixedSlice2 = ApkSigningBlockUtilsLite.getLengthPrefixedSlice(lengthPrefixedSlice);
                    int i3 = lengthPrefixedSlice.getInt();
                    int i4 = lengthPrefixedSlice.getInt();
                    SignatureAlgorithm findById = SignatureAlgorithm.findById(i2);
                    byte[] readLengthPrefixedByteArray = ApkSigningBlockUtilsLite.readLengthPrefixedByteArray(lengthPrefixedSlice);
                    if (guaranteedEncodedFormX509Certificate2 != null) {
                        String first = findById.getJcaSignatureAlgorithmAndParams().getFirst();
                        AlgorithmParameterSpec second = findById.getJcaSignatureAlgorithmAndParams().getSecond();
                        PublicKey publicKey = guaranteedEncodedFormX509Certificate2.getPublicKey();
                        guaranteedEncodedFormX509Certificate = guaranteedEncodedFormX509Certificate2;
                        Signature signature = Signature.getInstance(first);
                        signature.initVerify(publicKey);
                        if (second != null) {
                            signature.setParameter(second);
                        }
                        signature.update(lengthPrefixedSlice2);
                        if (!signature.verify(readLengthPrefixedByteArray)) {
                            throw new SecurityException("Unable to verify signature of certificate #" + i + " using " + first + " when verifying SourceStampCertificateLineage object");
                        }
                    } else {
                        guaranteedEncodedFormX509Certificate = guaranteedEncodedFormX509Certificate2;
                    }
                    lengthPrefixedSlice2.rewind();
                    byte[] readLengthPrefixedByteArray2 = ApkSigningBlockUtilsLite.readLengthPrefixedByteArray(lengthPrefixedSlice2);
                    int i5 = lengthPrefixedSlice2.getInt();
                    if (guaranteedEncodedFormX509Certificate != null && i2 != i5) {
                        throw new SecurityException("Signing algorithm ID mismatch for certificate #" + lengthPrefixedSlice + " when verifying SourceStampCertificateLineage object");
                    }
                    GuaranteedEncodedFormX509Certificate guaranteedEncodedFormX509Certificate3 = new GuaranteedEncodedFormX509Certificate((X509Certificate) certificateFactory.generateCertificate(new ByteArrayInputStream(readLengthPrefixedByteArray2)), readLengthPrefixedByteArray2);
                    if (hashSet.contains(guaranteedEncodedFormX509Certificate3)) {
                        throw new SecurityException("Encountered duplicate entries in SigningCertificateLineage at certificate #" + i + ".  All signing certificates should be unique");
                    }
                    hashSet.add(guaranteedEncodedFormX509Certificate3);
                    arrayList.add(new SigningCertificateNode(guaranteedEncodedFormX509Certificate3, SignatureAlgorithm.findById(i5), SignatureAlgorithm.findById(i4), readLengthPrefixedByteArray, i3));
                    guaranteedEncodedFormX509Certificate2 = guaranteedEncodedFormX509Certificate3;
                    i2 = i4;
                }
                return arrayList;
            } catch (ApkFormatException e) {
                e = e;
                throw new IOException("Failed to parse SourceStampCertificateLineage object", e);
            } catch (BufferUnderflowException e2) {
                e = e2;
                throw new IOException("Failed to parse SourceStampCertificateLineage object", e);
            } catch (InvalidAlgorithmParameterException e3) {
                e = e3;
                throw new SecurityException("Failed to verify signature over signed data for certificate #0 when parsing SourceStampCertificateLineage object", e);
            } catch (InvalidKeyException e4) {
                e = e4;
                throw new SecurityException("Failed to verify signature over signed data for certificate #0 when parsing SourceStampCertificateLineage object", e);
            } catch (NoSuchAlgorithmException e5) {
                e = e5;
                throw new SecurityException("Failed to verify signature over signed data for certificate #0 when parsing SourceStampCertificateLineage object", e);
            } catch (SignatureException e6) {
                e = e6;
                throw new SecurityException("Failed to verify signature over signed data for certificate #0 when parsing SourceStampCertificateLineage object", e);
            } catch (CertificateException e7) {
                throw new SecurityException("Failed to decode certificate #0 when parsing SourceStampCertificateLineage object", e7);
            }
        } catch (CertificateException e8) {
            throw new IllegalStateException("Failed to obtain X.509 CertificateFactory", e8);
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
            X509Certificate x509Certificate = this.signingCert;
            int hashCode = ((x509Certificate == null ? 0 : x509Certificate.hashCode()) + 31) * 31;
            SignatureAlgorithm signatureAlgorithm = this.parentSigAlgorithm;
            int hashCode2 = (hashCode + (signatureAlgorithm == null ? 0 : signatureAlgorithm.hashCode())) * 31;
            SignatureAlgorithm signatureAlgorithm2 = this.sigAlgorithm;
            return ((((hashCode2 + (signatureAlgorithm2 != null ? signatureAlgorithm2.hashCode() : 0)) * 31) + Arrays.hashCode(this.signature)) * 31) + this.flags;
        }
    }
}
