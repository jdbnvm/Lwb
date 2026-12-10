package com.android.apksig.internal.apk.p003v1;

import java.util.Comparator;

/* loaded from: classes2.dex */
public enum DigestAlgorithm {
    SHA1("SHA-1"),
    SHA256("SHA-256");

    public static Comparator<DigestAlgorithm> BY_STRENGTH_COMPARATOR = new StrengthComparator();
    private final String mJcaMessageDigestAlgorithm;

    DigestAlgorithm(String jcaMessageDigestAlgoritm) {
        this.mJcaMessageDigestAlgorithm = jcaMessageDigestAlgoritm;
    }

    String getJcaMessageDigestAlgorithm() {
        return this.mJcaMessageDigestAlgorithm;
    }

    private static class StrengthComparator implements Comparator<DigestAlgorithm> {
        private StrengthComparator() {
        }

        @Override // java.util.Comparator
        public int compare(DigestAlgorithm a1, DigestAlgorithm a2) {
            int ordinal = a1.ordinal();
            if (ordinal == 0) {
                int ordinal2 = a2.ordinal();
                if (ordinal2 == 0) {
                    return 0;
                }
                if (ordinal2 == 1) {
                    return -1;
                }
                throw new RuntimeException("Unsupported algorithm: " + a2);
            }
            if (ordinal == 1) {
                int ordinal3 = a2.ordinal();
                if (ordinal3 == 0) {
                    return 1;
                }
                if (ordinal3 == 1) {
                    return 0;
                }
                throw new RuntimeException("Unsupported algorithm: " + a2);
            }
            throw new RuntimeException("Unsupported algorithm: " + a1);
        }
    }
}
