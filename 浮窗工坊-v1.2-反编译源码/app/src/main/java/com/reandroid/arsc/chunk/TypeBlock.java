package com.reandroid.arsc.chunk;

import com.reandroid.arsc.container.SpecTypePair;
import com.reandroid.arsc.header.TypeHeader;
import com.reandroid.arsc.item.IntegerReference;
import com.reandroid.arsc.item.SpecString;
import com.reandroid.arsc.item.TypeString;
import com.reandroid.arsc.list.EntryItemList;
import com.reandroid.arsc.list.EntryItemOffsetList;
import com.reandroid.arsc.pool.TypeStringPool;
import com.reandroid.arsc.value.Entry;
import com.reandroid.arsc.value.ResConfig;
import com.reandroid.arsc.value.ValueItem;
import com.reandroid.json.JSONConvert;
import com.reandroid.json.JSONObject;
import com.reandroid.utils.CompareUtil;
import com.reandroid.utils.HexUtil;
import com.reandroid.utils.ObjectsUtil;
import com.reandroid.utils.collection.CollectionUtil;
import com.reandroid.utils.collection.IterableIterator;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.util.Iterator;
import java.util.List;

/* loaded from: classes2.dex */
public class TypeBlock extends Chunk<TypeHeader> implements Iterable<Entry>, JSONConvert<JSONObject>, Comparable<TypeBlock> {
    public static final String NAME_config = "config";
    public static final String NAME_entries = "entries";
    public static final String NAME_id = "id";
    public static final String NAME_is_offset16 = "is_offset16";
    public static final String NAME_is_sparse = "is_sparse";
    public static final String NAME_name = "name";
    private final EntryItemList mEntryArray;
    private TypeString mTypeString;

    private static boolean isWildTypeNamePrefix(char c) {
        return c == '*' || c == '+' || c == '^';
    }

    @Override // com.reandroid.arsc.chunk.Chunk
    protected void onChunkRefreshed() {
    }

    public TypeBlock() {
        super(new TypeHeader(), 2);
        TypeHeader typeHeader = (TypeHeader) getHeaderBlock();
        EntryItemOffsetList entryItemOffsetList = new EntryItemOffsetList(typeHeader.getCountItem());
        EntryItemList entryItemList = new EntryItemList(typeHeader, entryItemOffsetList);
        this.mEntryArray = entryItemList;
        addChild(entryItemOffsetList);
        addChild(entryItemList);
    }

    public Iterator<ValueItem> allValues() {
        return new IterableIterator<Entry, ValueItem>(iterator()) { // from class: com.reandroid.arsc.chunk.TypeBlock.1
            @Override // com.reandroid.utils.collection.IterableIterator
            public Iterator<ValueItem> iterator(Entry entry) {
                return entry.allValues();
            }
        };
    }

    public boolean isTypeAttr() {
        TypeString typeString = getTypeString();
        if (typeString != null) {
            return typeString.isTypeAttr();
        }
        return false;
    }

    public boolean isTypeId() {
        TypeString typeString = getTypeString();
        if (typeString != null) {
            return typeString.isTypeId();
        }
        return false;
    }

    public String buildUniqueDirectoryName() {
        PackageBlock packageBlock = getPackageBlock();
        if (packageBlock != null && packageBlock.hasValidTypeNames()) {
            return getTypeName() + getResConfig().getQualifiers();
        }
        return "type_" + HexUtil.toHex2(getTypeId()) + getResConfig().getQualifiers();
    }

    public boolean isSparse() {
        return getHeaderBlock().isSparse();
    }

    public boolean isOffset16() {
        return getHeaderBlock().isOffset16();
    }

    public void destroy() {
        getEntryArray().destroy();
        setId(0);
        setParent(null);
    }

    public boolean removeNullEntries(int i) {
        int i2 = i & 65535;
        EntryItemList entryArray = getEntryArray();
        entryArray.removeAllNull(i2);
        return entryArray.size() == i2;
    }

    public PackageBlock getPackageBlock() {
        SpecTypePair specTypePair = (SpecTypePair) getParent(SpecTypePair.class);
        if (specTypePair != null) {
            return specTypePair.getPackageBlock();
        }
        return null;
    }

    public String getTypeName() {
        TypeString typeString = getTypeString();
        if (typeString != null) {
            return typeString.get();
        }
        return null;
    }

    public TypeString getTypeString() {
        TypeString typeString = this.mTypeString;
        if (typeString != null) {
            if (typeString.getId() == getTypeId()) {
                return this.mTypeString;
            }
            this.mTypeString = null;
        }
        PackageBlock packageBlock = getPackageBlock();
        if (packageBlock == null) {
            return null;
        }
        TypeString byId = packageBlock.getTypeStringPool().getById(getId());
        this.mTypeString = byId;
        return byId;
    }

    public byte getTypeId() {
        return getHeaderBlock().getId().getByte();
    }

    public int getId() {
        return getHeaderBlock().getId().get();
    }

    public void setId(int i) {
        setTypeId((byte) (i & 255));
    }

    public void setTypeId(byte b) {
        getHeaderBlock().getId().set(b);
    }

    public void setTypeName(String str) {
        TypeStringPool typeStringPool = getTypeStringPool();
        int id = getId();
        TypeString byId = typeStringPool.getById(id);
        if (byId == null) {
            byId = typeStringPool.getOrCreate(id, str);
        }
        byId.set(str);
    }

    private TypeStringPool getTypeStringPool() {
        PackageBlock packageBlock = getPackageBlock();
        if (packageBlock != null) {
            return packageBlock.getTypeStringPool();
        }
        return (TypeStringPool) ObjectsUtil.cast(null);
    }

    public void setEntryCount(int i) {
        IntegerReference countItem = getHeaderBlock().getCountItem();
        if (i == countItem.get()) {
            return;
        }
        countItem.set(i);
        onSetEntryCount(i);
    }

    public boolean isEmpty() {
        return getEntryArray().isEmptyEntries();
    }

    public boolean isDefault() {
        return getResConfig().isDefault();
    }

    public String getQualifiers() {
        return getResConfig().getQualifiers();
    }

    public void setQualifiers(String str) {
        getResConfig().parseQualifiers(str);
    }

    public SpecTypePair getParentSpecTypePair() {
        return (SpecTypePair) getParent(SpecTypePair.class);
    }

    public Entry getOrCreateDefinedEntry(String str) {
        int resolveResourceId;
        Entry entry = getEntry(str);
        if (entry != null) {
            return entry;
        }
        PackageBlock packageBlock = getPackageBlock();
        if (packageBlock == null || (resolveResourceId = packageBlock.resolveResourceId(getId(), str)) == 0) {
            return null;
        }
        SpecString orCreate = packageBlock.getSpecStringPool().getOrCreate(str);
        Entry orCreateEntry = getOrCreateEntry(resolveResourceId & 65535);
        orCreateEntry.setSpecReference(orCreate);
        return orCreateEntry;
    }

    public Entry getOrCreateEntry(String str) {
        if (str == null) {
            return null;
        }
        Entry entry = getEntry(str);
        if (entry != null) {
            return entry;
        }
        PackageBlock packageBlock = getPackageBlock();
        if (packageBlock == null) {
            return null;
        }
        int resolveResourceId = packageBlock.resolveResourceId(getId(), str);
        int highestEntryId = resolveResourceId != 0 ? resolveResourceId & 65535 : getParentSpecTypePair().getHighestEntryId() + 1;
        SpecString orCreate = packageBlock.getSpecStringPool().getOrCreate(str);
        Entry orCreateEntry = getOrCreateEntry(highestEntryId & 65535);
        orCreateEntry.setSpecReference(orCreate);
        return orCreateEntry;
    }

    public Entry getOrCreateEntry(int i) {
        return getEntryArray().getOrCreate(i);
    }

    public Entry getEntry(short s) {
        return getEntryArray().getEntry(s);
    }

    public int realSize() {
        return getEntryArray().countNonNull();
    }

    public int size() {
        return getEntryArray().size();
    }

    @Override // java.lang.Iterable
    public Iterator<Entry> iterator() {
        return getEntryArray().iterator(false);
    }

    public void clear() {
        getEntryArray().clear();
    }

    public Entry getEntry(String str) {
        return getEntryArray().getEntry(str);
    }

    public Boolean hasComplexEntry() {
        SpecTypePair parentSpecTypePair = getParentSpecTypePair();
        if (parentSpecTypePair != null) {
            return parentSpecTypePair.hasComplexEntry();
        }
        return null;
    }

    public ResConfig getResConfig() {
        return getHeaderBlock().getConfig();
    }

    public EntryItemList getEntryArray() {
        return this.mEntryArray;
    }

    public void ensureEntriesCount(int i) {
        getEntryArray().ensureSize(i);
    }

    public List<Entry> listEntries(boolean z) {
        return CollectionUtil.toList(getEntryArray().iterator(z));
    }

    public Entry getEntry(int i) {
        return getEntryArray().getEntry(i);
    }

    private void onSetEntryCount(int i) {
        getEntryArray().setSize(i);
    }

    @Override // com.reandroid.arsc.base.BlockContainer
    protected void onPreRefresh() {
        getHeaderBlock().getConfig().refresh();
        super.onPreRefresh();
    }

    @Override // com.reandroid.arsc.base.BlockContainer, com.reandroid.arsc.base.Block
    public byte[] getBytes() {
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        try {
            writeBytes(byteArrayOutputStream);
            byteArrayOutputStream.close();
        } catch (IOException unused) {
        }
        return byteArrayOutputStream.toByteArray();
    }

    @Override // com.reandroid.json.JSONConvert
    public JSONObject toJson() {
        JSONObject jSONObject = new JSONObject();
        if (isSparse()) {
            jSONObject.put(NAME_is_sparse, true);
        }
        if (isOffset16()) {
            jSONObject.put(NAME_is_offset16, true);
        }
        jSONObject.put("id", getId());
        jSONObject.put("name", getTypeName());
        jSONObject.put(NAME_config, getResConfig().toJson());
        jSONObject.put(NAME_entries, getEntryArray().toJson());
        return jSONObject;
    }

    @Override // com.reandroid.json.JSONConvert
    public void fromJson(JSONObject jSONObject) {
        setId(jSONObject.getInt("id"));
        String optString = jSONObject.optString("name");
        if (optString != null) {
            setTypeName(optString);
        }
        if (isEmpty()) {
            getHeaderBlock().setOffsetType(jSONObject.optBoolean(NAME_is_sparse, false), jSONObject.optBoolean(NAME_is_offset16, false));
        }
        getResConfig().fromJson(jSONObject.getJSONObject(NAME_config));
        getEntryArray().fromJson(jSONObject.getJSONArray(NAME_entries));
    }

    public void merge(TypeBlock typeBlock) {
        if (typeBlock == null || typeBlock == this) {
            return;
        }
        if (getTypeId() != typeBlock.getTypeId()) {
            throw new IllegalArgumentException("Can not merge different id types: " + ((int) getTypeId()) + "!=" + ((int) typeBlock.getTypeId()));
        }
        setTypeName(typeBlock.getTypeName());
        if (isEmpty()) {
            getHeaderBlock().setOffsetType(typeBlock.getHeaderBlock().getOffsetType());
        }
        getEntryArray().merge(typeBlock.getEntryArray());
    }

    @Override // java.lang.Comparable
    public int compareTo(TypeBlock typeBlock) {
        int id = getId();
        int id2 = typeBlock.getId();
        if (id != id2) {
            return CompareUtil.compare(id, id2);
        }
        return ((isSparse() ? "1" : "0") + getResConfig().getQualifiers()).compareTo((typeBlock.isSparse() ? "1" : "0") + typeBlock.getResConfig().getQualifiers());
    }

    public boolean isEqualTypeName(String str) {
        return isEqualTypeName(getTypeName(), str);
    }

    @Override // com.reandroid.arsc.chunk.Chunk
    public String toString() {
        return getTypeName() + '{' + getHeaderBlock() + '}';
    }

    public static boolean canHaveResourceFile(String str) {
        return !isEqualTypeName("string", str);
    }

    public static boolean isEqualTypeName(String str, String str2) {
        if (str == null) {
            return str2 == null;
        }
        if (str2 == null) {
            return false;
        }
        if (str.equals(str2)) {
            return true;
        }
        return trimTypeName(str).equals(trimTypeName(str2));
    }

    private static String trimTypeName(String str) {
        while (str.length() > 0 && isWildTypeNamePrefix(str.charAt(0))) {
            str = str.substring(1);
        }
        return str;
    }
}
