package com.android.apksig;

import com.android.apksig.KeyConfig;
import com.android.apksig.kms.KmsException;
import com.android.apksig.kms.KmsSignerEngineProvider;
import java.security.spec.AlgorithmParameterSpec;
import java.util.Iterator;
import java.util.Objects;
import java.util.ServiceLoader;
import java.util.function.Function;

/* loaded from: classes2.dex */
public class SignerEngineFactory {
    private SignerEngineFactory() {
    }

    public static SignerEngine getImplementation(KeyConfig keyConfig, final String jcaSignatureAlgorithm, final AlgorithmParameterSpec algorithmParameterSpec) {
        return (SignerEngine) keyConfig.match(new Function() { // from class: com.android.apksig.SignerEngineFactory$$ExternalSyntheticLambda0
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return SignerEngineFactory.lambda$getImplementation$0(jcaSignatureAlgorithm, algorithmParameterSpec, (KeyConfig.Jca) obj);
            }
        }, new Function() { // from class: com.android.apksig.SignerEngineFactory$$ExternalSyntheticLambda1
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                SignerEngine kmsImplementation;
                kmsImplementation = SignerEngineFactory.getKmsImplementation((KeyConfig.Kms) obj, jcaSignatureAlgorithm, algorithmParameterSpec);
                return kmsImplementation;
            }
        });
    }

    static /* synthetic */ SignerEngine lambda$getImplementation$0(String str, AlgorithmParameterSpec algorithmParameterSpec, KeyConfig.Jca jca) {
        return new JcaSignerEngine(jca.privateKey, str, algorithmParameterSpec);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static SignerEngine getKmsImplementation(KeyConfig.Kms keyConfig, String jcaSignatureAlgorithm, AlgorithmParameterSpec algorithmParameterSpec) {
        Iterator it = ServiceLoader.load(KmsSignerEngineProvider.class).iterator();
        while (it.hasNext()) {
            KmsSignerEngineProvider kmsSignerEngineProvider = (KmsSignerEngineProvider) it.next();
            if (Objects.equals(kmsSignerEngineProvider.getKmsType(), keyConfig.kmsType)) {
                return kmsSignerEngineProvider.getInstance(keyConfig, jcaSignatureAlgorithm, algorithmParameterSpec);
            }
        }
        throw new KmsException(keyConfig.kmsType, "No SignerEngine implementation found on the classpath");
    }
}
