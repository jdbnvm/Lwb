package com.reandroid.arsc.array;

import com.reandroid.arsc.base.BlockArray;
import com.reandroid.arsc.chunk.ChunkType;
import com.reandroid.arsc.chunk.SpecBlock;
import com.reandroid.arsc.chunk.TypeBlock;
import com.reandroid.arsc.container.SpecTypePair;
import com.reandroid.arsc.header.InfoHeader;
import com.reandroid.arsc.header.TypeHeader;
import com.reandroid.arsc.item.TypeString;
import com.reandroid.arsc.p011io.BlockReader;
import com.reandroid.arsc.value.Entry;
import com.reandroid.arsc.value.ResConfig;
import com.reandroid.json.JSONArray;
import com.reandroid.json.JSONConvert;
import com.reandroid.json.JSONObject;
import com.reandroid.utils.collection.ComputeIterator;
import java.io.IOException;
import java.util.Comparator;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.Map;
import java.util.Set;
import java.util.function.Function;
import java.util.function.Predicate;
import kotlin.UByte;
import kotlin.UShort;

/* loaded from: classes2.dex */
public class TypeBlockArray extends BlockArray<TypeBlock> implements JSONConvert<JSONArray>, Comparator<TypeBlock> {
    private Boolean mHasComplexEntry;
    private Map<String, TypeBlock> mQualifiersMap;
    private byte mTypeId;

    public Boolean hasComplexEntry() {
        Boolean bool = this.mHasComplexEntry;
        if (bool != null) {
            return bool;
        }
        Iterator<TypeBlock> it = listItems(true).iterator();
        while (it.hasNext()) {
            Boolean hasComplexEntry = it.next().getEntryArray().hasComplexEntry();
            if (hasComplexEntry != null) {
                this.mHasComplexEntry = hasComplexEntry;
            }
        }
        return this.mHasComplexEntry;
    }

    @Override // com.reandroid.arsc.container.BlockList
    public void destroy() {
        for (TypeBlock typeBlock : listItems()) {
            if (typeBlock != null) {
                typeBlock.destroy();
            }
        }
        clear();
    }

    public void sort() {
        sort(this);
    }

    public boolean removeNullEntries(int i) {
        Iterator<TypeBlock> it = listItems().iterator();
        while (true) {
            boolean z = true;
            while (it.hasNext()) {
                boolean removeNullEntries = it.next().removeNullEntries(i);
                if (!z || !removeNullEntries) {
                    z = false;
                }
            }
            return z;
        }
    }

    public void removeEmptyBlocks() {
        removeIf(new Predicate() { // from class: com.reandroid.arsc.array.TypeBlockArray$$ExternalSyntheticLambda1
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return ((TypeBlock) obj).isEmpty();
            }
        });
    }

    public Entry getOrCreateEntry(short s, String str) {
        return getOrCreate(str).getOrCreateEntry(s & UShort.MAX_VALUE);
    }

    public Entry getOrCreateEntry(short s, ResConfig resConfig) {
        return getOrCreate(resConfig).getOrCreateEntry(s & UShort.MAX_VALUE);
    }

    public boolean isEmpty() {
        for (TypeBlock typeBlock : listItems()) {
            if (typeBlock != null && !typeBlock.isEmpty()) {
                return false;
            }
        }
        return true;
    }

    public Entry getEntry(short s, String str) {
        TypeBlock typeBlock = getTypeBlock(str);
        if (typeBlock == null) {
            return null;
        }
        return typeBlock.getEntry(s);
    }

    public Entry getEntry(ResConfig resConfig, String str) {
        TypeBlock typeBlock = getTypeBlock(resConfig);
        if (typeBlock != null) {
            return typeBlock.getEntry(str);
        }
        return null;
    }

    public Entry getEntry(ResConfig resConfig, int i) {
        TypeBlock typeBlock = getTypeBlock(resConfig);
        if (typeBlock != null) {
            return typeBlock.getEntry(i);
        }
        return null;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public TypeBlock getOrCreate(ResConfig resConfig) {
        TypeBlock typeBlock = getTypeBlock(resConfig);
        if (typeBlock != null) {
            return typeBlock;
        }
        TypeBlock typeBlock2 = (TypeBlock) createNext();
        typeBlock2.setId(getTypeId() & UByte.MAX_VALUE);
        typeBlock2.getResConfig().copyFrom(resConfig);
        return typeBlock2;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public TypeBlock getOrCreate(String str) {
        TypeBlock typeBlock = getTypeBlock(str);
        if (typeBlock != null) {
            return typeBlock;
        }
        int highestEntryCount = getHighestEntryCount();
        TypeBlock typeBlock2 = (TypeBlock) createNext();
        typeBlock2.ensureEntriesCount(highestEntryCount);
        typeBlock2.getResConfig().parseQualifiers(str);
        return typeBlock2;
    }

    public TypeBlock getTypeBlock(String str) {
        if (str == null) {
            return null;
        }
        TypeBlock fromQualifiersMap = getFromQualifiersMap(str);
        if (fromQualifiersMap != null) {
            return fromQualifiersMap;
        }
        Iterator<T> it = iterator();
        while (it.hasNext()) {
            TypeBlock typeBlock = (TypeBlock) it.next();
            if (typeBlock.getResConfig().isEqualQualifiers(str)) {
                return typeBlock;
            }
        }
        return null;
    }

    private TypeBlock getFromQualifiersMap(String str) {
        Map<String, TypeBlock> map = this.mQualifiersMap;
        if (map == null) {
            buildQualifiersMap();
            return this.mQualifiersMap.get(str);
        }
        TypeBlock typeBlock = map.get(str);
        if (typeBlock == null || (str.equals(typeBlock.getQualifiers()) && typeBlock.getParent() != null)) {
            return typeBlock;
        }
        buildQualifiersMap();
        return this.mQualifiersMap.get(str);
    }

    public TypeBlock getTypeBlock(ResConfig resConfig) {
        if (resConfig == null) {
            return null;
        }
        TypeBlock fromQualifiersMap = getFromQualifiersMap(resConfig.getQualifiers());
        if (fromQualifiersMap != null) {
            return fromQualifiersMap;
        }
        Iterator<T> it = iterator();
        while (it.hasNext()) {
            TypeBlock typeBlock = (TypeBlock) it.next();
            if (typeBlock != null && resConfig.equals(typeBlock.getResConfig())) {
                return typeBlock;
            }
        }
        return null;
    }

    private void buildQualifiersMap() {
        HashMap hashMap = new HashMap(size());
        this.mQualifiersMap = hashMap;
        Iterator<T> it = iterator();
        while (it.hasNext()) {
            TypeBlock typeBlock = (TypeBlock) it.next();
            hashMap.put(typeBlock.getQualifiers(), typeBlock);
        }
    }

    public void setTypeId(byte b) {
        this.mTypeId = b;
        Iterator<T> it = iterator();
        while (it.hasNext()) {
            ((TypeBlock) it.next()).setTypeId(b);
        }
    }

    public byte getTypeId() {
        byte typeId;
        byte typeId2;
        SpecBlock specBlock = getSpecBlock();
        if (specBlock != null && (typeId2 = specBlock.getTypeId()) != 0) {
            return typeId2;
        }
        byte b = this.mTypeId;
        if (b != 0) {
            return b;
        }
        Iterator<T> it = iterator();
        while (it.hasNext()) {
            TypeBlock typeBlock = (TypeBlock) it.next();
            if (typeBlock != null && (typeId = typeBlock.getTypeId()) != 0) {
                if (specBlock != null) {
                    specBlock.setTypeId(typeId);
                }
                this.mTypeId = typeId;
                return typeId;
            }
        }
        return (byte) 0;
    }

    public Set<ResConfig> listResConfig() {
        HashSet hashSet = new HashSet();
        Iterator<T> it = iterator();
        while (it.hasNext()) {
            hashSet.add(((TypeBlock) it.next()).getResConfig());
        }
        return hashSet;
    }

    public Iterator<ResConfig> getResConfigs() {
        return new ComputeIterator(super.m7805lambda$listItems$0$comreandroidarscbaseBlockArray(true), new Function() { // from class: com.reandroid.arsc.array.TypeBlockArray$$ExternalSyntheticLambda3
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return ((TypeBlock) obj).getResConfig();
            }
        });
    }

    public Iterator<TypeBlock> iteratorNonEmpty() {
        return super.iterator(new Predicate() { // from class: com.reandroid.arsc.array.TypeBlockArray$$ExternalSyntheticLambda2
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return TypeBlockArray.lambda$iteratorNonEmpty$0((TypeBlock) obj);
            }
        });
    }

    static /* synthetic */ boolean lambda$iteratorNonEmpty$0(TypeBlock typeBlock) {
        if (typeBlock == null || typeBlock.isNull()) {
            return false;
        }
        return !typeBlock.isEmpty();
    }

    public Iterator<TypeBlock> iterator(final ResConfig resConfig) {
        return iterator(new Predicate() { // from class: com.reandroid.arsc.array.TypeBlockArray$$ExternalSyntheticLambda0
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                boolean equals;
                equals = ((TypeBlock) obj).getResConfig().equals(ResConfig.this);
                return equals;
            }
        });
    }

    public boolean hasDuplicateResConfig(boolean z) {
        Iterator<TypeBlock> it;
        HashSet hashSet = new HashSet();
        if (z) {
            it = iteratorNonEmpty();
        } else {
            it = m7805lambda$listItems$0$comreandroidarscbaseBlockArray(true);
        }
        while (it.hasNext()) {
            Integer valueOf = Integer.valueOf(it.next().getResConfig().hashCode());
            if (hashSet.contains(valueOf)) {
                return true;
            }
            hashSet.add(valueOf);
        }
        return false;
    }

    private SpecBlock getSpecBlock() {
        SpecTypePair specTypePair = (SpecTypePair) getParent(SpecTypePair.class);
        if (specTypePair != null) {
            return specTypePair.getSpecBlock();
        }
        return null;
    }

    @Override // com.reandroid.arsc.base.Creator, com.reandroid.arsc.base.BlockCreator
    public TypeBlock newInstance() {
        byte typeId = getTypeId();
        TypeBlock typeBlock = new TypeBlock();
        typeBlock.setTypeId(typeId);
        return typeBlock;
    }

    @Override // com.reandroid.arsc.container.BlockList
    protected void onRefreshed() {
        this.mQualifiersMap = null;
    }

    @Override // com.reandroid.arsc.container.BlockList
    public void onChanged() {
        super.onChanged();
        this.mQualifiersMap = null;
    }

    @Override // com.reandroid.arsc.base.BlockArray, com.reandroid.arsc.base.Block
    public void onReadBytes(BlockReader blockReader) throws IOException {
        boolean z = true;
        while (z) {
            z = readTypeBlockArray(blockReader);
        }
        this.mQualifiersMap = null;
    }

    /* JADX WARN: Multi-variable type inference failed */
    private boolean readTypeBlockArray(BlockReader blockReader) throws IOException {
        InfoHeader readHeaderBlock = blockReader.readHeaderBlock();
        if (readHeaderBlock == null || readHeaderBlock.getChunkType() != ChunkType.TYPE) {
            return false;
        }
        TypeHeader read = TypeHeader.read(blockReader);
        byte typeId = getTypeId();
        if (typeId != 0 && read.getId().get() != typeId) {
            return false;
        }
        int position = blockReader.getPosition();
        ((TypeBlock) createNext()).readBytes(blockReader);
        return blockReader.getPosition() > position;
    }

    public int getHighestEntryId() {
        Iterator<T> it = iterator();
        int i = -1;
        while (it.hasNext()) {
            int highestEntryId = ((TypeBlock) it.next()).getEntryArray().getHighestEntryId();
            if (highestEntryId > i) {
                i = highestEntryId;
            }
        }
        return i;
    }

    public int getHighestEntryCount() {
        Iterator<T> it = iterator();
        int i = 0;
        while (it.hasNext()) {
            int size = ((TypeBlock) it.next()).getEntryArray().size();
            if (size > i) {
                i = size;
            }
        }
        return i;
    }

    public void setEntryCount(int i) {
        Iterator<T> it = iterator();
        while (it.hasNext()) {
            TypeBlock typeBlock = (TypeBlock) it.next();
            if (!typeBlock.isSparse()) {
                typeBlock.setEntryCount(i);
            }
        }
    }

    public TypeString getTypeString() {
        Iterator<T> it = iterator();
        while (it.hasNext()) {
            TypeString typeString = ((TypeBlock) it.next()).getTypeString();
            if (typeString != null) {
                return typeString;
            }
        }
        return null;
    }

    /* JADX WARN: Can't rename method to resolve collision */
    @Override // com.reandroid.json.JSONConvert
    public JSONArray toJson() {
        int size = size();
        JSONArray jSONArray = new JSONArray(size);
        for (int i = 0; i < size; i++) {
            JSONObject json = ((TypeBlock) get(i)).toJson();
            if (json != null) {
                jSONArray.put(json);
            }
        }
        return jSONArray;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.reandroid.json.JSONConvert
    public void fromJson(JSONArray jSONArray) {
        if (jSONArray != null) {
            int length = jSONArray.length();
            for (int i = 0; i < length; i++) {
                ((TypeBlock) createNext()).fromJson(jSONArray.getJSONObject(i));
            }
        }
    }

    public void merge(TypeBlockArray typeBlockArray) {
        if (typeBlockArray == null || typeBlockArray == this) {
            return;
        }
        int size = typeBlockArray.size();
        for (int i = 0; i < size; i++) {
            TypeBlock typeBlock = (TypeBlock) typeBlockArray.get(i);
            getOrCreate(typeBlock.getResConfig()).merge(typeBlock);
        }
    }

    @Override // java.util.Comparator
    public int compare(TypeBlock typeBlock, TypeBlock typeBlock2) {
        return typeBlock.compareTo(typeBlock2);
    }
}
