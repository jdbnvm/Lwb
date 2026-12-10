package com.reandroid.dex.key;

import com.reandroid.dex.smali.SmaliParseException;
import com.reandroid.dex.smali.SmaliReader;
import com.reandroid.utils.StringsUtil;
import com.reandroid.utils.collection.ArrayCollection;
import com.reandroid.utils.collection.IterableIterator;
import java.io.IOException;
import java.util.Iterator;

/* loaded from: classes2.dex */
public class DalvikSignatureKey extends ArrayKey<ParameterisedTypeKey> {
    private DalvikSignatureKey(Key[] keyArr) {
        super(keyArr);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public ParameterisedTypeKey getProtoParameter(int i) {
        ParameterisedProtoKey methodProto = getMethodProto();
        if (methodProto != null) {
            return (ParameterisedTypeKey) methodProto.get(i);
        }
        return null;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public ParameterisedProtoKey getMethodProto() {
        int size = size();
        for (int i = 0; i < size; i++) {
            ParameterisedProtoKey protoKey = ((ParameterisedTypeKey) get(i)).getProtoKey();
            if (protoKey.isMethod()) {
                return protoKey;
            }
        }
        return null;
    }

    public Iterator<TypeKey> getTypes() {
        return new IterableIterator<ParameterisedTypeKey, TypeKey>(iterator()) { // from class: com.reandroid.dex.key.DalvikSignatureKey.1
            @Override // com.reandroid.utils.collection.IterableIterator
            public Iterator<TypeKey> iterator(ParameterisedTypeKey parameterisedTypeKey) {
                return parameterisedTypeKey.getTypes();
            }
        };
    }

    /* JADX WARN: Multi-variable type inference failed */
    public ArrayValueKey toStringValues() {
        DalvikSignatureBuilder dalvikSignatureBuilder = new DalvikSignatureBuilder();
        int size = size();
        for (int i = 0; i < size; i++) {
            ((ParameterisedTypeKey) get(i)).buildSignature(dalvikSignatureBuilder);
        }
        dalvikSignatureBuilder.flush();
        return dalvikSignatureBuilder.build();
    }

    @Override // com.reandroid.dex.key.ArrayKey, com.reandroid.dex.key.KeyList, com.reandroid.dex.key.Key
    public DalvikSignatureKey replaceKey(Key key, Key key2) {
        return (DalvikSignatureKey) super.replaceKey(key, key2);
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // com.reandroid.dex.key.ArrayKey, com.reandroid.dex.key.KeyList
    /* renamed from: newInstance */
    public DalvikSignatureKey newInstance2(Key[] keyArr) {
        return createKey(keyArr);
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.reandroid.dex.key.ArrayKey, com.reandroid.dex.key.KeyList
    public String toString() {
        StringBuilder sb = new StringBuilder();
        int size = size();
        for (int i = 0; i < size; i++) {
            ((ParameterisedTypeKey) get(i)).appendString(sb, false);
        }
        return sb.toString();
    }

    /* renamed from: of */
    public static DalvikSignatureKey m140of(ParameterisedTypeKey... parameterisedTypeKeyArr) {
        if (parameterisedTypeKeyArr == null || parameterisedTypeKeyArr.length == 0) {
            return null;
        }
        return createKey(parameterisedTypeKeyArr);
    }

    private static DalvikSignatureKey createKey(Key[] keyArr) {
        return new DalvikSignatureKey(keyArr);
    }

    public static DalvikSignatureKey parseAnnotationValue(ArrayValueKey arrayValueKey) {
        if (arrayValueKey != null) {
            return parse(StringsUtil.join(arrayValueKey.stringValuesIterator(), ""));
        }
        return null;
    }

    public static DalvikSignatureKey parse(String str) {
        try {
            return read(SmaliReader.m157of(str));
        } catch (IOException unused) {
            return null;
        }
    }

    public static DalvikSignatureKey read(SmaliReader smaliReader) throws IOException {
        SmaliReader ensurePlainString = ensurePlainString(smaliReader);
        ArrayCollection arrayCollection = null;
        while (!ensurePlainString.finished() && !ensurePlainString.skipWhitespaces()) {
            ParameterisedTypeKey read = ParameterisedTypeKey.read(ensurePlainString);
            if (arrayCollection == null) {
                arrayCollection = new ArrayCollection();
            }
            arrayCollection.add(read);
        }
        if (arrayCollection == null) {
            if (ensurePlainString.finished()) {
                throw new IOException("EOF: Invalid signature");
            }
            ensurePlainString.position(ensurePlainString.position() - 1);
            throw new SmaliParseException("Whitespace detected", ensurePlainString);
        }
        return createKey((Key[]) arrayCollection.toArrayFill(new Key[arrayCollection.size()]));
    }

    private static SmaliReader ensurePlainString(SmaliReader smaliReader) throws IOException {
        if (smaliReader.finished()) {
            return smaliReader;
        }
        int position = smaliReader.position();
        smaliReader.skipWhitespacesOrComment();
        if (smaliReader.finished() || smaliReader.get() != 123) {
            smaliReader.position(position);
            return smaliReader;
        }
        return SmaliReader.m157of(StringsUtil.join(ArrayValueKey.read(smaliReader).stringValuesIterator(), ""));
    }
}
