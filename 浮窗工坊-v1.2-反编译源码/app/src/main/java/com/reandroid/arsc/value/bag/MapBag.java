package com.reandroid.arsc.value.bag;

import com.reandroid.arsc.array.ResValueMapArray;
import com.reandroid.arsc.chunk.PackageBlock;
import com.reandroid.arsc.chunk.TableBlock;
import com.reandroid.arsc.pool.TableStringPool;
import com.reandroid.arsc.value.Entry;
import com.reandroid.arsc.value.ResTableMapEntry;
import com.reandroid.arsc.value.ResValueMap;
import com.reandroid.arsc.value.bag.BagItem;
import java.util.AbstractMap;
import java.util.AbstractSet;
import java.util.ConcurrentModificationException;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.Map;
import java.util.Set;

/* loaded from: classes2.dex */
public abstract class MapBag<K, V extends BagItem> extends AbstractMap<K, V> implements Bag {
    protected final Entry entry;
    private int modCount = 0;

    protected abstract V createBagItem(ResValueMap resValueMap, boolean z);

    protected abstract K getKeyFor(ResValueMap resValueMap);

    protected abstract ResValueMap newKey(K k);

    /* JADX WARN: Multi-variable type inference failed */
    @Override // java.util.AbstractMap, java.util.Map
    public /* bridge */ /* synthetic */ Object put(Object obj, Object obj2) {
        return put((MapBag<K, V>) obj, obj2);
    }

    protected MapBag(Entry entry) {
        this.entry = entry;
    }

    protected ResTableMapEntry getTableEntry() {
        return (ResTableMapEntry) this.entry.getTableEntry();
    }

    /* JADX WARN: Multi-variable type inference failed */
    protected ResValueMapArray getMapArray() {
        return (ResValueMapArray) getTableEntry().getValue();
    }

    private void updateSize() {
        getTableEntry().setValuesCount(size());
        this.modCount++;
    }

    @Override // com.reandroid.arsc.value.bag.Bag
    public Entry getEntry() {
        return this.entry;
    }

    protected TableStringPool getStringPool() {
        PackageBlock packageBlock;
        TableBlock tableBlock;
        Entry entry = getEntry();
        if (entry == null || (packageBlock = entry.getPackageBlock()) == null || (tableBlock = packageBlock.getTableBlock()) == null) {
            return null;
        }
        return tableBlock.getTableStringPool();
    }

    private class MapEntry implements Map.Entry<K, V> {
        private final ResValueMap item;

        private MapEntry(ResValueMap resValueMap) {
            this.item = resValueMap;
        }

        @Override // java.util.Map.Entry
        public K getKey() {
            return (K) MapBag.this.getKeyFor(this.item);
        }

        @Override // java.util.Map.Entry
        public V getValue() {
            return (V) MapBag.this.createBagItem(this.item, false);
        }

        @Override // java.util.Map.Entry
        public V setValue(V v) {
            v.copyTo(this.item);
            return (V) getValue();
        }
    }

    private class EntrySet extends AbstractSet<Map.Entry<K, V>> {
        private EntrySet() {
        }

        @Override // java.util.AbstractCollection, java.util.Collection, java.lang.Iterable, java.util.Set
        public Iterator<Map.Entry<K, V>> iterator() {
            return (Iterator<Map.Entry<K, V>>) new Iterator<Map.Entry<K, V>>() { // from class: com.reandroid.arsc.value.bag.MapBag.EntrySet.1
                private final int expectedModCount;
                private final Iterator<ResValueMap> iterator;

                {
                    this.iterator = MapBag.this.getMapArray().iterator();
                    this.expectedModCount = MapBag.this.modCount;
                }

                private void checkValidity() {
                    if (this.expectedModCount != MapBag.this.modCount) {
                        throw new ConcurrentModificationException("Iterator is no longer valid because the size has changed.");
                    }
                }

                @Override // java.util.Iterator
                public boolean hasNext() {
                    checkValidity();
                    return this.iterator.hasNext();
                }

                @Override // java.util.Iterator
                public Map.Entry<K, V> next() {
                    checkValidity();
                    return new MapEntry(this.iterator.next());
                }
            };
        }

        @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
        public int size() {
            return MapBag.this.getMapArray().size();
        }
    }

    @Override // java.util.AbstractMap, java.util.Map
    public V remove(Object obj) {
        ResValueMapArray mapArray = getMapArray();
        Iterator<T> clonedIterator = mapArray.clonedIterator();
        while (clonedIterator.hasNext()) {
            ResValueMap resValueMap = (ResValueMap) clonedIterator.next();
            if (getKeyFor(resValueMap).equals(obj)) {
                if (!mapArray.remove((ResValueMapArray) resValueMap)) {
                    throw new IllegalStateException("Could not remove item");
                }
                updateSize();
                return createBagItem(resValueMap, true);
            }
        }
        return null;
    }

    @Override // java.util.AbstractMap, java.util.Map
    public void clear() {
        getMapArray().clear();
        updateSize();
    }

    @Override // java.util.AbstractMap, java.util.Map
    public Set<Map.Entry<K, V>> entrySet() {
        return new EntrySet();
    }

    public V put(K k, V v) {
        ResValueMap resValueMap;
        if (k == null) {
            throw new NullPointerException("key is null");
        }
        if (v == null) {
            throw new NullPointerException("value is null");
        }
        ResValueMapArray mapArray = getMapArray();
        Iterator<T> clonedIterator = mapArray.clonedIterator();
        while (true) {
            if (!clonedIterator.hasNext()) {
                resValueMap = null;
                break;
            }
            resValueMap = (ResValueMap) clonedIterator.next();
            if (getKeyFor(resValueMap).equals(k)) {
                break;
            }
        }
        if (resValueMap == null) {
            resValueMap = newKey(k);
            mapArray.add(resValueMap);
            updateSize();
        }
        v.copyTo(resValueMap);
        return createBagItem(resValueMap, false);
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // java.util.AbstractMap, java.util.Map
    public void putAll(Map<? extends K, ? extends V> map) {
        LinkedHashSet linkedHashSet = new LinkedHashSet(map.keySet());
        ResValueMapArray mapArray = getMapArray();
        Iterator<T> clonedIterator = mapArray.clonedIterator();
        while (clonedIterator.hasNext()) {
            ResValueMap resValueMap = (ResValueMap) clonedIterator.next();
            Object keyFor = getKeyFor(resValueMap);
            if (linkedHashSet.remove(keyFor)) {
                map.get(keyFor).copyTo(resValueMap);
            }
        }
        Iterator it = linkedHashSet.iterator();
        while (it.hasNext()) {
            Object next = it.next();
            if (next == null) {
                throw new NullPointerException("Key is null");
            }
            ResValueMap newKey = newKey(next);
            mapArray.add(newKey);
            map.get(next).copyTo(newKey);
        }
        updateSize();
    }
}
