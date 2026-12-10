package com.android.apksig.kms;

import com.android.apksig.KeyConfig;
import com.android.apksig.SignerEngine;
import java.security.spec.AlgorithmParameterSpec;

/* loaded from: classes2.dex */
public interface KmsSignerEngineProvider {
    SignerEngine getInstance(KeyConfig.Kms kmsConfig, String jcaSignatureAlgorithm, AlgorithmParameterSpec algorithmParameterSpec);

    String getKmsType();
}
