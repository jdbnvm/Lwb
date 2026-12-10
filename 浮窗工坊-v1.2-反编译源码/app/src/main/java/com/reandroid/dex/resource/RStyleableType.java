package com.reandroid.dex.resource;

import com.reandroid.apk.XmlHelper;
import com.reandroid.arsc.chunk.TableBlock;
import com.reandroid.dex.key.TypeKey;
import com.reandroid.dex.model.DexClass;
import com.reandroid.dex.model.DexField;
import com.reandroid.dex.model.DexMethod;
import com.reandroid.dex.smali.SmaliWriter;
import com.reandroid.utils.collection.CollectionUtil;
import com.reandroid.utils.collection.ComputeIterator;
import com.reandroid.utils.collection.InstanceIterator;
import java.io.IOException;
import java.util.Iterator;
import java.util.function.Function;
import org.xmlpull.p020v1.XmlSerializer;

/* loaded from: classes2.dex */
public class RStyleableType extends RTypeItem implements Iterable<RStyleableItem> {
    public RStyleableType(DexClass dexClass) {
        super(dexClass);
    }

    @Override // java.lang.Iterable
    public Iterator<RStyleableItem> iterator() {
        return ComputeIterator.m186of(getDexClass().getStaticFields(), new Function() { // from class: com.reandroid.dex.resource.RStyleableType$$ExternalSyntheticLambda0
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return RStyleableType.this.create((DexField) obj);
            }
        });
    }

    public Iterator<RDeclareStyleable> getRDeclareStyleables() {
        return InstanceIterator.m194of(iterator(), RDeclareStyleable.class);
    }

    public boolean isEmpty() {
        return !iterator().hasNext();
    }

    RStyleableItem create(DexField dexField) {
        if (dexField.isPublic() && dexField.isStatic()) {
            TypeKey type = dexField.getKey().getType();
            if (TypeKey.TYPE_I.equals(type)) {
                return new RStyleableIndex(dexField);
            }
            if (RDeclareStyleable.INT_ARRAY.equals(type)) {
                return new RDeclareStyleable(dexField);
            }
        }
        return null;
    }

    @Override // com.reandroid.dex.resource.RTypeItem
    public boolean isValid() {
        DexClass dexClass = getDexClass();
        if (dexClass.getInstanceFields().hasNext()) {
            return false;
        }
        Iterator<DexMethod> declaredMethods = dexClass.declaredMethods();
        while (declaredMethods.hasNext()) {
            if (!declaredMethods.next().isConstructor()) {
                return false;
            }
        }
        return isEntriesValid();
    }

    private boolean isEntriesValid() {
        Iterator<RStyleableItem> it = iterator();
        int i = 0;
        int i2 = 0;
        while (it.hasNext()) {
            RStyleableItem next = it.next();
            if (!next.isValid()) {
                return false;
            }
            if (next instanceof RStyleableIndex) {
                i++;
            } else {
                i2++;
            }
        }
        return (i == 0 || i2 == 0 || CollectionUtil.count(getDexClass().getStaticFields()) != i + i2) ? false : true;
    }

    @Override // com.reandroid.dex.resource.RTypeItem
    public void appendJavaEntries(SmaliWriter smaliWriter) throws IOException {
        Iterator<RStyleableItem> it = iterator();
        while (it.hasNext()) {
            RStyleableItem next = it.next();
            smaliWriter.newLine();
            next.appendJava(smaliWriter);
        }
    }

    public void serialize(TableBlock tableBlock, XmlSerializer xmlSerializer) throws IOException {
        xmlSerializer.startDocument("utf8", null);
        XmlHelper.setIndent(xmlSerializer, true);
        xmlSerializer.startTag(null, XmlHelper.RESOURCES_TAG);
        Iterator<RStyleableItem> it = iterator();
        while (it.hasNext()) {
            it.next().serialize(tableBlock, xmlSerializer);
        }
        XmlHelper.setIndent(xmlSerializer, true);
        xmlSerializer.endTag(null, XmlHelper.RESOURCES_TAG);
    }
}
