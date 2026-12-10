package com.reandroid.dex.data;

import com.reandroid.arsc.base.BlockRefresh;
import com.reandroid.arsc.p011io.BlockReader;
import com.reandroid.dex.base.DexBlockItem;
import com.reandroid.dex.base.UsageMarker;
import com.reandroid.dex.common.DefIndex;
import com.reandroid.dex.data.AnnotationsList;
import com.reandroid.dex.key.AnnotationsKey;
import com.reandroid.dex.key.Key;
import com.reandroid.dex.sections.SectionType;
import com.reandroid.utils.CompareUtil;
import com.reandroid.utils.ObjectsUtil;
import java.io.IOException;

/* loaded from: classes2.dex */
public class DirectoryEntry<DEFINITION extends DefIndex, VALUE extends AnnotationsList<?>> extends DexBlockItem implements BlockRefresh, Comparable<DirectoryEntry<?, ?>> {
    public static final int SIZE = 8;
    private DEFINITION mDefinition;
    private Key mDefinitionKey;
    private VALUE mValue;
    private final SectionType<VALUE> sectionType;

    public DirectoryEntry(SectionType<VALUE> sectionType) {
        super(8);
        this.sectionType = sectionType;
    }

    public SectionType<VALUE> getSectionType() {
        return this.sectionType;
    }

    public int getDefinitionIndexValue() {
        return getInteger(getBytesInternal(), 0);
    }

    public void setDefinitionIndexValue(int i) {
        if (i == getDefinitionIndexValue()) {
            return;
        }
        putInteger(getBytesInternal(), 0, i);
    }

    public int getValueOffset() {
        return getInteger(getBytesInternal(), 4);
    }

    public void setValueOffset(int i) {
        putInteger(getBytesInternal(), 4, i);
    }

    public DEFINITION getDefinition() {
        return this.mDefinition;
    }

    public void link(DEFINITION definition) {
        if (definition == null || this.mDefinition != null) {
            return;
        }
        Key definitionKey = getDefinitionKey();
        if (definitionKey != null) {
            if (definitionKey.equals(definition.getKey())) {
                this.mDefinition = definition;
                setDefinitionIndexValue(definition.getDefinitionIndex());
                return;
            }
            return;
        }
        if (getDefinitionIndexValue() == definition.getDefinitionIndex()) {
            this.mDefinition = definition;
        }
    }

    public void setDefinition(DEFINITION definition) {
        this.mDefinition = definition;
        setDefinitionKey(definition != null ? definition.getKey() : null);
    }

    public Key getDefinitionKey() {
        DEFINITION definition = getDefinition();
        if (definition != null) {
            this.mDefinitionKey = definition.getKey();
        }
        return this.mDefinitionKey;
    }

    public void setDefinitionKey(Key key) {
        this.mDefinitionKey = key;
    }

    public VALUE getValue() {
        return this.mValue;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public void setValue(Key key) {
        setValue((DirectoryEntry<DEFINITION, VALUE>) getOrCreateSectionItem(getSectionType(), key));
    }

    public void setValue(VALUE value) {
        this.mValue = value;
        setValueOffset(value != null ? value.getOffset() : 0);
        updateUsage();
    }

    public VALUE getUniqueValue() {
        refreshValue();
        VALUE value = getValue();
        return (value == null || !value.isSharedItem(this)) ? value : createNewCopy();
    }

    private VALUE createNewCopy() {
        VALUE value = (VALUE) createSectionItem(getSectionType());
        copyToIfPresent(value);
        setValue((DirectoryEntry<DEFINITION, VALUE>) value);
        return value;
    }

    private void copyToIfPresent(VALUE value) {
        VALUE value2 = getValue();
        if (value2 != null) {
            value.copyFrom(value2);
        }
    }

    public void set(DEFINITION definition, VALUE value) {
        setDefinition(definition);
        setValue((DirectoryEntry<DEFINITION, VALUE>) value);
    }

    public void set(DEFINITION definition, Key key) {
        setDefinition(definition);
        setValue(key);
    }

    public AnnotationsKey<?> getValueKey() {
        VALUE value = getValue();
        if (value != null) {
            return value.getKey();
        }
        return null;
    }

    @Override // com.reandroid.arsc.item.BlockItem, com.reandroid.arsc.base.Block
    public void onReadBytes(BlockReader blockReader) throws IOException {
        super.onReadBytes(blockReader);
        pullItem();
    }

    private void pullItem() {
        this.mValue = (VALUE) getSectionItem(getSectionType(), getValueOffset());
        updateUsage();
    }

    private void updateUsage() {
        VALUE value = getValue();
        if (value != null) {
            value.addUsageType(UsageMarker.USAGE_ANNOTATION);
            value.addUniqueUser(this);
        }
    }

    @Override // com.reandroid.arsc.base.BlockRefresh
    public void refresh() {
        DEFINITION definition = getDefinition();
        if (definition != null) {
            setDefinitionIndexValue(definition.getDefinitionIndex());
        }
        refreshValue();
    }

    /* JADX WARN: Multi-variable type inference failed */
    private void refreshValue() {
        AnnotationsList value = getValue();
        if (value != null) {
            value = (AnnotationsList) value.getReplace();
        }
        setValue((DirectoryEntry<DEFINITION, VALUE>) value);
    }

    public boolean equalsDefIndex(int i) {
        return getDefinitionIndexValue() == i;
    }

    public boolean equalsDefIndex(DefIndex defIndex) {
        DEFINITION definition;
        return (defIndex == null || (definition = getDefinition()) == null || definition != defIndex) ? false : true;
    }

    public boolean equalsValue(VALUE value) {
        return ObjectsUtil.equals(getValue(), value);
    }

    public boolean matchesDefinition(Key key) {
        return ObjectsUtil.equals(getDefinitionKey(), key);
    }

    public boolean matchesValue(Key key) {
        return ObjectsUtil.equals(getValueKey(), key);
    }

    public void editInternal() {
        VALUE uniqueValue = getUniqueValue();
        if (uniqueValue != null) {
            uniqueValue.editInternal(this);
        }
    }

    /* JADX WARN: Type inference failed for: r1v1, types: [com.reandroid.dex.common.DefIndex] */
    @Override // java.lang.Comparable
    public int compareTo(DirectoryEntry<?, ?> directoryEntry) {
        return compareDefIndex(getDefinition(), directoryEntry.getDefinition());
    }

    public void merge(DirectoryEntry<DEFINITION, VALUE> directoryEntry) {
        if (directoryEntry == this) {
            return;
        }
        setDefinitionKey(directoryEntry.getDefinitionKey());
        setValue(directoryEntry.getValueKey());
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj != null && getClass() == obj.getClass()) {
            DirectoryEntry directoryEntry = (DirectoryEntry) obj;
            if (ObjectsUtil.equals(getDefinitionKey(), directoryEntry.getDefinitionKey()) && ObjectsUtil.equals(getValue(), directoryEntry.getValue())) {
                return true;
            }
        }
        return false;
    }

    public int hashCode() {
        return ObjectsUtil.hash(getDefinitionKey(), getValue());
    }

    public String toString() {
        StringBuilder sb = new StringBuilder();
        DEFINITION definition = getDefinition();
        if (definition != null) {
            sb.append(definition.getKey());
        } else {
            sb.append(getDefinitionIndexValue());
        }
        sb.append(" (");
        VALUE value = getValue();
        if (value != null) {
            sb.append(value);
        } else {
            sb.append(getValueOffset());
        }
        sb.append(')');
        return sb.toString();
    }

    public static int compareDefIndex(DefIndex defIndex, DefIndex defIndex2) {
        if (defIndex == defIndex2) {
            return 0;
        }
        if (defIndex == null) {
            return 1;
        }
        if (defIndex2 == null) {
            return -1;
        }
        return CompareUtil.compare(defIndex.getDefinitionIndex(), defIndex2.getDefinitionIndex());
    }
}
