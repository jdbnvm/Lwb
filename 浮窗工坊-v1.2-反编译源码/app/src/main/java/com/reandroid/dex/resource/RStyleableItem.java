package com.reandroid.dex.resource;

import com.reandroid.arsc.chunk.TableBlock;
import com.reandroid.dex.key.FieldKey;
import com.reandroid.dex.key.TypeKey;
import com.reandroid.dex.model.DexField;
import com.reandroid.dex.smali.SmaliWriter;
import com.reandroid.utils.ObjectsUtil;
import java.io.IOException;
import org.xmlpull.p020v1.XmlSerializer;

/* loaded from: classes2.dex */
public abstract class RStyleableItem {
    private final DexField dexField;

    public abstract void appendJavaValue(SmaliWriter smaliWriter) throws IOException;

    public void serialize(TableBlock tableBlock, XmlSerializer xmlSerializer) throws IOException {
    }

    public RStyleableItem(DexField dexField) {
        this.dexField = dexField;
    }

    public String getName() {
        return getKey().getName();
    }

    public FieldKey getKey() {
        return getDexField().getKey();
    }

    public DexField getDexField() {
        return this.dexField;
    }

    public boolean isValid() {
        DexField dexField = getDexField();
        return dexField.isPublic() && dexField.isStatic();
    }

    public void appendJava(SmaliWriter smaliWriter) throws IOException {
        DexField dexField = getDexField();
        smaliWriter.appendModifiers(dexField.getAccessFlags());
        smaliWriter.append((CharSequence) TypeKey.create(dexField.getKey().getType().getTypeName()).getSourceName());
        smaliWriter.append(' ');
        smaliWriter.append((CharSequence) dexField.getName());
        smaliWriter.append(" = ");
        appendJavaValue(smaliWriter);
        smaliWriter.append(';');
    }

    public boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (obj == null || obj.getClass() != getClass()) {
            return false;
        }
        return ObjectsUtil.equals(getName(), ((RStyleableItem) obj).getName());
    }

    public int hashCode() {
        return ObjectsUtil.hash(getName());
    }

    public String toString() {
        return getName();
    }
}
