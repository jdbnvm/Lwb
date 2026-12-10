package com.bo.injector.core;

import com.android.apksig.ApkSigner;
import com.android.apksig.ApkVerifier;
import java.io.File;
import java.io.IOException;
import java.security.PrivateKey;
import java.security.cert.X509Certificate;
import java.util.Collections;
import java.util.List;

/* loaded from: classes2.dex */
public final class Signer {
    private Signer() {
    }

    public static void sign(File file, File file2, PrivateKey privateKey, X509Certificate x509Certificate, int i) throws Exception {
        new ApkSigner.Builder((List<ApkSigner.SignerConfig>) Collections.singletonList(new ApkSigner.SignerConfig.Builder("bo", privateKey, (List<X509Certificate>) Collections.singletonList(x509Certificate)).build())).setInputApk(file).setOutputApk(file2).setV1SigningEnabled(true).setV2SigningEnabled(true).setV3SigningEnabled(true).setMinSdkVersion(i).build().sign();
        ApkVerifier.Result resultVerify = new ApkVerifier.Builder(file2).build().verify();
        if (!resultVerify.isVerified()) {
            throw new IOException("签名自检失败: " + resultVerify.getErrors());
        }
    }
}
