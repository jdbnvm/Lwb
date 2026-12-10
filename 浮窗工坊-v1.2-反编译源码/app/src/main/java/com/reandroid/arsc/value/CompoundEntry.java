package com.reandroid.arsc.value;

import com.reandroid.arsc.array.CompoundItemArray;
import com.reandroid.arsc.chunk.PackageBlock;
import com.reandroid.arsc.chunk.TableBlock;
import com.reandroid.arsc.coder.ValueCoder;
import com.reandroid.arsc.model.ResourceEntry;
import com.reandroid.arsc.pool.TableStringPool;
import com.reandroid.arsc.value.ResValueMap;
import com.reandroid.json.JSONObject;
import com.reandroid.utils.collection.ComputeIterator;
import java.util.Iterator;
import java.util.List;
import java.util.function.Function;

/* loaded from: classes2.dex */
public abstract class CompoundEntry<ITEM extends ResValueMap, ARRAY extends CompoundItemArray<ITEM>> extends TableEntry<EntryHeaderMap, ARRAY> implements Iterable<ITEM> {
    public static final String NAME_values = "values";

    static /* synthetic */ ValueItem lambda$allValues$0(ResValueMap resValueMap) {
        return resValueMap;
    }

    public CompoundEntry(ARRAY array) {
        super(new EntryHeaderMap(), array);
    }

    @Override // com.reandroid.arsc.value.TableEntry
    public Iterator<ValueItem> allValues() {
        return new ComputeIterator(iterator(), new Function() { // from class: com.reandroid.arsc.value.CompoundEntry$$ExternalSyntheticLambda0
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return CompoundEntry.lambda$allValues$0((ResValueMap) obj);
            }
        });
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // java.lang.Iterable
    public Iterator<ITEM> iterator() {
        return (Iterator<ITEM>) ((CompoundItemArray) getValue()).iterator();
    }

    public AttributeDataFormat[] getAttributeTypeFormats() {
        ITEM byType = getByType(AttributeType.FORMATS);
        if (byType != null) {
            return byType.getAttributeTypeFormats();
        }
        return null;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public boolean containsType(AttributeType attributeType) {
        return ((CompoundItemArray) getValue()).containsType(attributeType);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public ITEM getByType(AttributeType attributeType) {
        return (ITEM) ((CompoundItemArray) getValue()).getByType(attributeType);
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.reandroid.arsc.value.TableEntry
    public void refresh() {
        getHeader().setValuesCount(((CompoundItemArray) getValue()).size());
    }

    /* JADX WARN: Multi-variable type inference failed */
    public List<ITEM> listResValueMap() {
        return (List<ITEM>) ((CompoundItemArray) getValue()).getChildes();
    }

    public String decodeParentId() {
        int parentId = getParentId();
        if (parentId == 0) {
            return null;
        }
        return ValueCoder.decodeReference(getPackageBlock(), ValueType.REFERENCE, parentId);
    }

    public int getParentId() {
        return getHeader().getParentId();
    }

    public void setParentId(int i) {
        getHeader().setParentId(i);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public int childesCount() {
        return ((CompoundItemArray) getValue()).size();
    }

    /* JADX WARN: Multi-variable type inference failed */
    public void setValuesCount(int i) {
        getHeader().setValuesCount(i);
        ((CompoundItemArray) getValue()).setSize(i);
    }

    public ResourceEntry resolveParentId() {
        PackageBlock packageBlock;
        TableBlock tableBlock;
        int parentId = getParentId();
        if (parentId == 0 || (packageBlock = getPackageBlock()) == null || (tableBlock = packageBlock.getTableBlock()) == null) {
            return null;
        }
        return tableBlock.getResource(packageBlock, parentId);
    }

    public PackageBlock getPackageBlock() {
        Entry parentEntry = getParentEntry();
        if (parentEntry != null) {
            return parentEntry.getPackageBlock();
        }
        return null;
    }

    @Override // com.reandroid.arsc.value.TableEntry
    void linkTableStringsInternal(TableStringPool tableStringPool) {
        Iterator<ITEM> it = listResValueMap().iterator();
        while (it.hasNext()) {
            it.next().linkTableStrings(tableStringPool);
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    @Override // com.reandroid.arsc.value.TableEntry
    public void onHeaderLoaded(ARRAY array, EntryHeaderMap entryHeaderMap) {
        array.setSize(entryHeaderMap.getValuesCount());
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.reandroid.arsc.value.TableEntry
    void onRemoved() {
        getHeader().onRemoved();
        ((CompoundItemArray) getValue()).onRemoved();
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.reandroid.arsc.value.TableEntry, com.reandroid.json.JSONConvert
    public JSONObject toJson() {
        JSONObject jSONObject = new JSONObject();
        jSONObject.put("id", getParentEntry().getId());
        getHeader().toJson(jSONObject);
        jSONObject.put(NAME_values, ((CompoundItemArray) getValue()).toJson());
        return jSONObject;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.reandroid.arsc.value.TableEntry, com.reandroid.json.JSONConvert
    public void fromJson(JSONObject jSONObject) {
        getHeader().fromJson(jSONObject);
        ((CompoundItemArray) getValue()).fromJson(jSONObject.optJSONArray(NAME_values));
        refresh();
    }

    @Override // com.reandroid.arsc.value.TableEntry
    public String toString() {
        StringBuilder sb = new StringBuilder();
        sb.append(getHeader());
        List<ITEM> listResValueMap = listResValueMap();
        int size = listResValueMap.size();
        int i = size <= 4 ? size : 4;
        for (int i2 = 0; i2 < i; i2++) {
            sb.append("\n    ");
            sb.append(listResValueMap.get(i2));
        }
        if (size > 0) {
            if (i != size) {
                sb.append("\n    ...");
            }
            sb.append("\n   ");
        }
        return sb.toString();
    }
}
