package com.reandroid.arsc.model;

import androidx.core.internal.view.SupportMenu;
import androidx.savedstate.serialization.ClassDiscriminatorModeKt;
import com.reandroid.arsc.base.Block;
import com.reandroid.arsc.chunk.PackageBlock;
import com.reandroid.arsc.chunk.TableBlock;
import com.reandroid.arsc.container.SpecTypePair;
import com.reandroid.arsc.item.SpecString;
import com.reandroid.arsc.value.Entry;
import com.reandroid.arsc.value.ResConfig;
import com.reandroid.arsc.value.ResValue;
import com.reandroid.arsc.value.ValueType;
import com.reandroid.arsc.value.attribute.AttributeBag;
import com.reandroid.utils.HexUtil;
import com.reandroid.utils.collection.CollectionUtil;
import com.reandroid.utils.collection.ComputeIterator;
import com.reandroid.utils.collection.EmptyIterator;
import com.reandroid.utils.collection.FilterIterator;
import com.reandroid.utils.collection.IterableIterator;
import com.reandroid.utils.collection.SingleIterator;
import java.io.IOException;
import java.util.HashSet;
import java.util.Iterator;
import java.util.Locale;
import java.util.Set;
import java.util.function.Function;
import java.util.function.Predicate;
import org.xmlpull.p020v1.XmlSerializer;

/* loaded from: classes2.dex */
public class ResourceEntry implements Iterable<Entry> {
    private final PackageBlock packageBlock;
    private final int resourceId;

    public ResourceEntry(PackageBlock packageBlock, int i) {
        this.resourceId = i;
        this.packageBlock = packageBlock;
    }

    public Iterator<String> getStringValues() {
        return getStringValues(iterator());
    }

    Iterator<String> getStringValues(Iterator<Entry> it) {
        return new IterableIterator<Entry, String>(it) { // from class: com.reandroid.arsc.model.ResourceEntry.1
            @Override // com.reandroid.utils.collection.IterableIterator
            public Iterator<String> iterator(Entry entry) {
                return ResourceEntry.this.getStringValues(entry);
            }
        };
    }

    Iterator<String> getStringValues(Entry entry) {
        ResValue resValue = entry.getResValue();
        if (resValue == null) {
            return EmptyIterator.m187of();
        }
        ValueType valueType = resValue.getValueType();
        if (valueType == ValueType.STRING) {
            return SingleIterator.m208of(resValue.getValueAsString());
        }
        if (!valueType.isReference()) {
            return EmptyIterator.m187of();
        }
        TableBlock tableBlock = getPackageBlock().getTableBlock();
        if (tableBlock == null) {
            return EmptyIterator.m187of();
        }
        return getStringValues(tableBlock.resolveReference(resValue.getData()).iterator());
    }

    public ResourceEntry previous() {
        int resourceId = getResourceId();
        int i = 65535 & resourceId;
        if (i == 0) {
            return null;
        }
        return new ResourceEntry(getPackageBlock(), (resourceId & SupportMenu.CATEGORY_MASK) | (i - 1));
    }

    public ResourceEntry next() {
        SpecTypePair specTypePair;
        int resourceId = getResourceId();
        int i = resourceId & 65535;
        if (i == 65535 || (specTypePair = getPackageBlock().getSpecTypePair((resourceId >> 16) & 255)) == null) {
            return null;
        }
        return specTypePair.getResource(i + 1);
    }

    public ResourceEntry getLast() {
        SpecTypePair specTypePair = getPackageBlock().getSpecTypePair((getResourceId() >> 16) & 255);
        if (specTypePair != null) {
            return specTypePair.getResource(specTypePair.getHighestEntryId());
        }
        return null;
    }

    public ResourceEntry resolveReference() {
        HashSet hashSet = new HashSet();
        hashSet.add(0);
        hashSet.add(Integer.valueOf(getResourceId()));
        ResourceEntry resolveReference = resolveReference(hashSet);
        return resolveReference != null ? resolveReference : this;
    }

    private ResourceEntry resolveReference(Set<Integer> set) {
        ResValue resValue;
        ValueType valueType;
        ResourceEntry resolveReference;
        Entry entry = get();
        if (entry == null || (resValue = entry.getResValue()) == null || (valueType = resValue.getValueType()) == null || !valueType.isReference()) {
            return this;
        }
        int data = resValue.getData();
        if (data == 0 || set.contains(Integer.valueOf(data))) {
            return null;
        }
        set.add(Integer.valueOf(data));
        ResourceEntry resourceEntry = getResourceEntry(data);
        return (resourceEntry == null || (resolveReference = resourceEntry.resolveReference(set)) == null) ? resourceEntry : resolveReference;
    }

    private ResourceEntry getResourceEntry(int i) {
        PackageBlock packageBlock = getPackageBlock();
        TableBlock tableBlock = packageBlock.getTableBlock();
        if (tableBlock == null) {
            return null;
        }
        return tableBlock.getResource(packageBlock, i);
    }

    public Entry getOrCreate(String str) {
        return getOrCreate(ResConfig.parse(str));
    }

    public Entry getOrCreate(ResConfig resConfig) {
        int resourceId = getResourceId();
        Entry orCreateEntry = getPackageBlock().getOrCreateEntry((byte) ((resourceId >> 16) & 255), (short) (resourceId & 65535), resConfig);
        String name = getName();
        if (name != null && orCreateEntry.getName() == null) {
            orCreateEntry.setName(name, true);
        }
        return orCreateEntry;
    }

    public Entry get(String str) {
        return get(ResConfig.parse(str));
    }

    public Entry get(ResConfig resConfig) {
        int resourceId = getResourceId();
        return getPackageBlock().getEntry(resConfig, (resourceId >> 16) & 255, resourceId & 65535);
    }

    public int getConfigsCount() {
        return CollectionUtil.count(iterator(true));
    }

    public Entry forLocale(Locale locale) {
        ResConfig resConfig;
        if (locale == null) {
            resConfig = ResConfig.getDefault();
        } else {
            ResConfig resConfig2 = new ResConfig();
            resConfig2.setLanguage(locale.getLanguage());
            resConfig2.setRegion(locale.getCountry());
            resConfig = resConfig2;
        }
        return getMatchingOrAny(resConfig);
    }

    public Entry getEqualsOrMoreSpecific(ResConfig resConfig) {
        return findMatching(resConfig, false);
    }

    public Entry getMatchingOrAny(ResConfig resConfig) {
        boolean z = resConfig.getRegion() == null;
        Entry findMatching = findMatching(resConfig, z);
        if (!z && findMatching == null) {
            ResConfig resConfig2 = new ResConfig();
            resConfig2.copyFrom(resConfig);
            resConfig2.setRegion((String) null);
            resConfig2.setLocaleScript((String) null);
            resConfig2.setLocaleVariant((String) null);
            findMatching = findMatching(resConfig2, true);
        }
        return findMatching == null ? any() : findMatching;
    }

    private Entry findMatching(ResConfig resConfig, boolean z) {
        Iterator<Entry> it = iterator();
        Entry entry = null;
        Entry entry2 = null;
        while (it.hasNext()) {
            Entry next = it.next();
            ResConfig resConfig2 = next.getResConfig();
            if (resConfig.equals(resConfig2)) {
                return next;
            }
            if (entry == null) {
                if (resConfig2.isEqualOrMoreSpecificThan(resConfig)) {
                    entry = next;
                } else if (z && entry2 == null && resConfig2.isDefault()) {
                    entry2 = next;
                }
            }
        }
        return entry == null ? entry2 : entry;
    }

    public Entry get() {
        Iterator<Entry> it = iterator();
        Entry entry = null;
        while (it.hasNext()) {
            Entry next = it.next();
            if (next.isDefault()) {
                return next;
            }
            if (entry == null) {
                entry = next;
            }
        }
        return entry;
    }

    public Entry any() {
        Iterator<Entry> it = iterator(true);
        if (it.hasNext()) {
            return it.next();
        }
        return null;
    }

    public boolean isEmpty() {
        return CollectionUtil.isEmpty(iterator(true));
    }

    public boolean isDefined() {
        return iterator(true).hasNext();
    }

    public boolean isDeclared() {
        return getName() != null;
    }

    public PackageBlock getPackageBlock() {
        return this.packageBlock;
    }

    public boolean isContext(Block block) {
        if (block == null) {
            return false;
        }
        if (block instanceof TableBlock) {
            PackageBlock packageBlock = getPackageBlock();
            return packageBlock != null && block == packageBlock.getTableBlock();
        }
        if (block instanceof PackageBlock) {
            return isContext((PackageBlock) block);
        }
        return isContext((PackageBlock) block.getParentInstance(PackageBlock.class));
    }

    public boolean isContext(PackageBlock packageBlock) {
        PackageBlock packageBlock2;
        if (packageBlock == null || (packageBlock2 = getPackageBlock()) == null) {
            return false;
        }
        return packageBlock2 == packageBlock || packageBlock2.getTableBlock() == packageBlock.getTableBlock();
    }

    public int getResourceId() {
        return this.resourceId;
    }

    public String getPackageName() {
        return getPackageBlock().getName();
    }

    public String getType() {
        return getPackageBlock().typeNameOf((getResourceId() >> 16) & 255);
    }

    public void setName(String str) {
        Iterator<Entry> it = iterator();
        SpecString specString = null;
        boolean z = false;
        while (it.hasNext()) {
            Entry next = it.next();
            if (specString != null) {
                next.setSpecReference(specString);
            } else {
                specString = next.setName(str);
                z = true;
            }
        }
        if (z) {
            return;
        }
        Iterator<Entry> it2 = iterator(false);
        if (it2.hasNext()) {
            it2.next().setName(str, true);
        }
    }

    public String getName() {
        Iterator<Entry> it = iterator(false);
        while (it.hasNext()) {
            String name = it.next().getName();
            if (name != null) {
                return name;
            }
        }
        return null;
    }

    @Override // java.lang.Iterable
    public Iterator<Entry> iterator() {
        return iterator(true);
    }

    public Iterator<Entry> iterator(boolean z) {
        return getPackageBlock().getEntries(getResourceId(), z);
    }

    public Iterator<Entry> iterator(Predicate<? super Entry> predicate) {
        return new FilterIterator(getPackageBlock().getEntries(getResourceId()), predicate);
    }

    public Iterator<ResConfig> getConfigs() {
        return new ComputeIterator(iterator(false), new Function() { // from class: com.reandroid.arsc.model.ResourceEntry$$ExternalSyntheticLambda0
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return ((Entry) obj).getResConfig();
            }
        });
    }

    public String getHexId() {
        return HexUtil.toHex8(getResourceId());
    }

    public ResourceName toResourceName() {
        String name = getName();
        if (name == null) {
            return null;
        }
        return new ResourceName(getPackageName(), getType(), name);
    }

    public String buildReference() {
        return buildReference(getPackageBlock(), null);
    }

    public String buildReference(PackageBlock packageBlock) {
        return buildReference(packageBlock, null);
    }

    public String buildReference(PackageBlock packageBlock, ValueType valueType) {
        String packageName;
        StringBuilder sb = new StringBuilder();
        if (valueType != null) {
            if (valueType == ValueType.REFERENCE) {
                sb.append('@');
            } else {
                sb.append('?');
            }
        }
        PackageBlock packageBlock2 = getPackageBlock();
        if (packageBlock != packageBlock2 && !packageBlock2.isEmpty() && (packageName = getPackageName()) != null) {
            sb.append(packageName);
            sb.append(':');
        }
        sb.append(getType());
        sb.append('/');
        sb.append(getName());
        return sb.toString();
    }

    public String decodeAttributeData(int i) {
        AttributeBag create;
        Entry entry = get();
        if (entry == null || (create = AttributeBag.create(entry.getResValueMapArray())) == null) {
            return null;
        }
        return create.decodeAttributeValue(i);
    }

    public boolean serializePublicXml(XmlSerializer xmlSerializer) throws IOException {
        String name = getName();
        if (name == null) {
            return false;
        }
        xmlSerializer.text("\n  ");
        xmlSerializer.startTag(null, PackageBlock.TAG_public);
        xmlSerializer.attribute(null, "id", getHexId());
        xmlSerializer.attribute(null, ClassDiscriminatorModeKt.CLASS_DISCRIMINATOR_KEY, getType());
        xmlSerializer.attribute(null, "name", name);
        xmlSerializer.endTag(null, PackageBlock.TAG_public);
        return true;
    }

    public int hashCode() {
        return getResourceId();
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        return (obj instanceof ResourceEntry) && getResourceId() == ((ResourceEntry) obj).getResourceId();
    }

    public String toString() {
        String packageName = getPackageName();
        return packageName == null ? getHexId() + " @" + getType() + "/" + getName() : getHexId() + " @" + packageName + ":" + getType() + "/" + getName();
    }
}
