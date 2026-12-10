package com.reandroid.dex.data;

import com.reandroid.dex.base.PositionAlignedItem;
import com.reandroid.dex.base.UsageMarker;
import com.reandroid.dex.key.Key;
import com.reandroid.dex.key.KeyReference;
import com.reandroid.dex.key.TypeKey;
import com.reandroid.dex.key.TypeListKey;
import com.reandroid.dex.p012id.TypeId;
import com.reandroid.dex.sections.SectionType;
import com.reandroid.dex.smali.SmaliDirective;
import com.reandroid.dex.smali.SmaliFormat;
import com.reandroid.dex.smali.SmaliWriter;
import com.reandroid.utils.collection.ComputeIterator;
import java.io.IOException;
import java.util.Iterator;
import java.util.function.Function;

/* loaded from: classes2.dex */
public class TypeList extends ShortIdList<TypeId> implements KeyReference, PositionAlignedItem, SmaliFormat, Iterable<TypeId> {
    public TypeList() {
        super(SectionType.TYPE_ID, UsageMarker.USAGE_DEFINITION);
    }

    @Override // com.reandroid.dex.data.ShortIdList, com.reandroid.dex.data.DataItem, com.reandroid.dex.common.SectionItem, com.reandroid.dex.key.KeyItem
    public TypeListKey getKey() {
        TypeListKey typeListKey = (TypeListKey) getLastKey();
        if (typeListKey != null && equalsKey(typeListKey)) {
            return typeListKey;
        }
        Key[] keyArr = new TypeKey[size()];
        getItemKeys(keyArr);
        return (TypeListKey) checkKey(TypeListKey.create(keyArr));
    }

    @Override // com.reandroid.dex.common.SectionItem
    public SectionType<TypeList> getSectionType() {
        return SectionType.TYPE_LIST;
    }

    public Iterator<TypeKey> getTypeKeys() {
        return ComputeIterator.m186of(iterator(), new Function() { // from class: com.reandroid.dex.data.TypeList$$ExternalSyntheticLambda0
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return ((TypeId) obj).getKey();
            }
        });
    }

    @Override // com.reandroid.dex.data.ShortIdList
    public int size() {
        return super.size();
    }

    public TypeId get(TypeKey typeKey) {
        if (typeKey == null) {
            return null;
        }
        Iterator<TypeId> it = iterator();
        while (it.hasNext()) {
            TypeId next = it.next();
            if (typeKey.equals(next.getKey())) {
                return next;
            }
        }
        return null;
    }

    public TypeId getTypeIdForRegister(int i) {
        int size = size();
        int i2 = 0;
        for (int i3 = 0; i3 < size; i3++) {
            TypeId item = getItem(i3);
            if (i2 == i) {
                return item;
            }
            i2 = item.isWide() ? i2 + 2 : i2 + 1;
        }
        return null;
    }

    public int getParameterRegistersCount() {
        int size = size();
        int i = 0;
        for (int i2 = 0; i2 < size; i2++) {
            i = getItem(i2).isWide() ? i + 2 : i + 1;
        }
        return i;
    }

    @Override // com.reandroid.dex.smali.SmaliFormat
    public void append(SmaliWriter smaliWriter) throws IOException {
        Iterator<TypeId> it = iterator();
        while (it.hasNext()) {
            it.next().append(smaliWriter);
        }
    }

    public void appendInterfaces(SmaliWriter smaliWriter) throws IOException {
        Iterator<TypeId> it = iterator();
        SmaliDirective smaliDirective = null;
        while (it.hasNext()) {
            TypeId next = it.next();
            if (smaliDirective == null) {
                smaliWriter.appendCommentNewLine("interfaces");
                smaliDirective = SmaliDirective.IMPLEMENTS;
            }
            smaliWriter.newLine();
            smaliDirective.append(smaliWriter);
            next.append(smaliWriter);
        }
        if (smaliDirective != null) {
            smaliWriter.newLine();
        }
    }

    @Override // com.reandroid.dex.common.SectionItem
    public boolean isBlank() {
        return isRemoved() || isEmpty();
    }

    public String toString() {
        StringBuilder sb = new StringBuilder();
        Iterator<TypeId> it = iterator();
        while (it.hasNext()) {
            sb.append(it.next());
        }
        return sb.toString();
    }
}
