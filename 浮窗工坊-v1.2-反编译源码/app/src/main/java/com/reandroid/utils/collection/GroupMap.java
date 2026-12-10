package com.reandroid.utils.collection;

import java.util.Collection;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;
import java.util.function.Function;

/* loaded from: classes2.dex */
public class GroupMap<K, V> {
    private final int initialSize;
    private Map<K, Object> itemsMap;

    public GroupMap(int i) {
        HashMap hashMap;
        this.initialSize = i;
        if (i > 0) {
            hashMap = new HashMap(i);
        } else {
            hashMap = new HashMap();
        }
        this.itemsMap = hashMap;
    }

    public GroupMap() {
        this(0);
    }

    public void clear() {
        HashMap hashMap;
        Map<K, Object> map = this.itemsMap;
        if (map.size() == 0) {
            return;
        }
        map.clear();
        if (this.initialSize > 0) {
            hashMap = new HashMap(this.initialSize);
        } else {
            hashMap = new HashMap();
        }
        this.itemsMap = hashMap;
    }

    private void initializeEmpty(int i) {
        HashMap hashMap;
        if (this.itemsMap.size() != 0) {
            return;
        }
        int i2 = this.initialSize;
        if (i < i2) {
            i = i2;
        }
        if (i > 0) {
            hashMap = new HashMap(i);
        } else {
            hashMap = new HashMap();
        }
        this.itemsMap = hashMap;
    }

    public int size() {
        return this.itemsMap.size();
    }

    public boolean contains(K k) {
        return this.itemsMap.containsKey(k);
    }

    public Iterator<V> getAll(K k) {
        Object obj = this.itemsMap.get(k);
        if (obj == null) {
            return EmptyIterator.m187of();
        }
        if (obj instanceof Groups) {
            return (Iterator<V>) ((Groups) obj).iterator();
        }
        return SingleIterator.m208of(obj);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public V get(K k) {
        V v = (V) this.itemsMap.get(k);
        if (v == 0) {
            return null;
        }
        return v instanceof Groups ? (V) ((Groups) v).getFirst() : v;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public void putAll(Collection<? extends V> collection, Function<? super V, K> function) {
        if (collection.isEmpty()) {
            return;
        }
        initializeEmpty(collection.size());
        for (V v : collection) {
            put(function.apply(v), v);
        }
    }

    public void put(K k, V v) {
        Groups groups;
        if (k == null || v == null) {
            return;
        }
        Map<K, Object> map = this.itemsMap;
        Object obj = map.get(k);
        if (obj == null) {
            map.put(k, v);
            return;
        }
        if (obj instanceof Groups) {
            groups = (Groups) obj;
        } else {
            Groups groups2 = new Groups();
            groups2.add(obj);
            map.remove(k);
            groups = groups2;
        }
        groups.addIfAbsent(v);
    }

    public void updateKey(K k, K k2) {
        Map<K, Object> map;
        Object remove;
        if (k == null || k2 == null || k == k2 || (remove = (map = this.itemsMap).remove(k)) == null) {
            return;
        }
        map.put(k2, remove);
    }

    public String toString() {
        return "size = " + size();
    }

    static class Groups<T> extends ArrayCollection<T> {
        Groups() {
        }

        void addIfAbsent(T t) {
            if (containsExact(t)) {
                return;
            }
            add(t);
        }
    }
}
