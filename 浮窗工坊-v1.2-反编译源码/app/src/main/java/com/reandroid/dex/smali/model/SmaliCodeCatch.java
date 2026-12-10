package com.reandroid.dex.smali.model;

import com.reandroid.dex.key.TypeKey;
import com.reandroid.dex.smali.SmaliDirective;
import com.reandroid.dex.smali.SmaliReader;
import com.reandroid.dex.smali.SmaliWriter;
import java.io.IOException;

/* loaded from: classes2.dex */
public class SmaliCodeCatch extends SmaliCodeExceptionHandler {
    private TypeKey type;

    public TypeKey getType() {
        return this.type;
    }

    public void setType(TypeKey typeKey) {
        this.type = typeKey;
    }

    @Override // com.reandroid.dex.smali.SmaliRegion
    public SmaliDirective getSmaliDirective() {
        return SmaliDirective.CATCH;
    }

    @Override // com.reandroid.dex.smali.model.SmaliCodeExceptionHandler
    public void appendType(SmaliWriter smaliWriter) throws IOException {
        getType().append(smaliWriter);
        smaliWriter.append(' ');
    }

    @Override // com.reandroid.dex.smali.model.SmaliCodeExceptionHandler
    void parseType(SmaliReader smaliReader) throws IOException {
        setType(TypeKey.read(smaliReader));
    }
}
