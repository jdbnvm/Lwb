package com.reandroid.dex.reference;

import com.reandroid.dex.common.SectionItem;
import com.reandroid.dex.data.TypeList;
import com.reandroid.dex.key.Key;
import com.reandroid.dex.key.TypeKey;
import com.reandroid.dex.key.TypeListKey;
import com.reandroid.dex.p012id.TypeId;
import com.reandroid.dex.sections.SectionType;
import com.reandroid.utils.collection.EmptyIterator;
import java.util.Iterator;

/* loaded from: classes2.dex */
public class TypeListReference extends DataItemIndirectReference<TypeList> implements Iterable<TypeId> {
    public TypeListReference(SectionItem sectionItem, int i, int i2) {
        super(SectionType.TYPE_LIST, sectionItem, i, i2);
    }

    @Override // java.lang.Iterable
    public Iterator<TypeId> iterator() {
        TypeList typeList = (TypeList) getItem();
        if (typeList != null) {
            return typeList.iterator();
        }
        return EmptyIterator.m187of();
    }

    public Iterator<TypeKey> getTypeKeys() {
        TypeList typeList = (TypeList) getItem();
        if (typeList != null) {
            return typeList.getTypeKeys();
        }
        return EmptyIterator.m187of();
    }

    @Override // com.reandroid.dex.reference.DataItemIndirectReference, com.reandroid.dex.key.KeyItem
    public TypeListKey getKey() {
        return (TypeListKey) super.getKey();
    }

    @Override // com.reandroid.dex.reference.DataItemIndirectReference, com.reandroid.dex.key.KeyReference
    public void setKey(Key key) {
        TypeListKey typeListKey = (TypeListKey) key;
        if (typeListKey != null && typeListKey.isEmpty()) {
            key = null;
        }
        super.setKey(key);
    }

    public void add(TypeKey typeKey) {
        TypeListKey create;
        TypeListKey key = getKey();
        if (key != null) {
            create = key.add(typeKey);
        } else {
            create = TypeListKey.create(typeKey);
        }
        setKey(create);
    }

    public void remove(TypeKey typeKey) {
        TypeListKey key = getKey();
        if (key == null) {
            return;
        }
        setKey(key.remove(typeKey));
    }

    public void remove(int i) {
        TypeListKey key = getKey();
        if (key == null) {
            return;
        }
        setKey(key.remove2(i));
    }

    public TypeKey getType(int i) {
        TypeId typeId = get(i);
        if (typeId != null) {
            return typeId.getKey();
        }
        return null;
    }

    public TypeId get(int i) {
        TypeList typeList = (TypeList) getItem();
        if (typeList != null) {
            return typeList.getItem(i);
        }
        return null;
    }

    public TypeId getForRegister(int i) {
        TypeList typeList = (TypeList) getItem();
        if (typeList != null) {
            return typeList.getTypeIdForRegister(i);
        }
        return null;
    }

    public int size() {
        TypeList typeList = (TypeList) getItem();
        if (typeList != null) {
            return typeList.size();
        }
        return 0;
    }
}
