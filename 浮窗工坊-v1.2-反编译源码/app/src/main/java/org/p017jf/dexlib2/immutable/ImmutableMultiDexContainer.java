package org.p017jf.dexlib2.immutable;

import java.util.Collection;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import org.p017jf.dexlib2.iface.MultiDexContainer;
import org.p017jf.util.collection.ListUtil;

/* loaded from: classes3.dex */
public class ImmutableMultiDexContainer implements MultiDexContainer<ImmutableDexFile> {
    private final Map<String, ImmutableDexEntry> entries;

    public ImmutableMultiDexContainer(Map<String, ImmutableDexFile> map) {
        HashMap hashMap = new HashMap();
        for (Map.Entry<String, ImmutableDexFile> entry : map.entrySet()) {
            ImmutableDexEntry immutableDexEntry = new ImmutableDexEntry(entry.getKey(), entry.getValue());
            hashMap.put(immutableDexEntry.getEntryName(), immutableDexEntry);
        }
        this.entries = hashMap;
    }

    @Override // org.p017jf.dexlib2.iface.MultiDexContainer
    public List<String> getDexEntryNames() {
        return ListUtil.copyOf((Collection) this.entries.keySet());
    }

    @Override // org.p017jf.dexlib2.iface.MultiDexContainer
    /* renamed from: getEntry, reason: avoid collision after fix types in other method */
    public MultiDexContainer.DexEntry<ImmutableDexFile> getEntry2(String str) {
        return this.entries.get(str);
    }

    public class ImmutableDexEntry implements MultiDexContainer.DexEntry<ImmutableDexFile> {
        private final ImmutableDexFile dexFile;
        private final String entryName;

        protected ImmutableDexEntry(String str, ImmutableDexFile immutableDexFile) {
            this.entryName = str;
            this.dexFile = immutableDexFile;
        }

        @Override // org.jf.dexlib2.iface.MultiDexContainer.DexEntry
        public String getEntryName() {
            return this.entryName;
        }

        @Override // org.jf.dexlib2.iface.MultiDexContainer.DexEntry
        public ImmutableDexFile getDexFile() {
            return this.dexFile;
        }

        @Override // org.jf.dexlib2.iface.MultiDexContainer.DexEntry
        public MultiDexContainer<? extends ImmutableDexFile> getContainer() {
            return ImmutableMultiDexContainer.this;
        }
    }
}
