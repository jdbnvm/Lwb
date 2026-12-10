package com.reandroid.dex.refactor;

import com.reandroid.dex.key.Key;
import com.reandroid.dex.key.KeyPair;
import com.reandroid.dex.model.DexClassRepository;
import com.reandroid.dex.smali.SmaliDirective;
import com.reandroid.dex.smali.SmaliFormat;
import com.reandroid.dex.smali.SmaliParseException;
import com.reandroid.dex.smali.SmaliParser;
import com.reandroid.dex.smali.SmaliReader;
import com.reandroid.dex.smali.SmaliWriter;
import com.reandroid.utils.CompareUtil;
import com.reandroid.utils.ObjectsUtil;
import com.reandroid.utils.collection.ArrayCollection;
import com.reandroid.utils.collection.CollectionUtil;
import java.io.File;
import java.io.IOException;
import java.util.Collection;
import java.util.Comparator;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.Set;

/* loaded from: classes2.dex */
public abstract class Rename<T extends Key> implements SmaliFormat, SmaliParser {
    private final Map<KeyPair<?, ?>, KeyPair<T, T>> keyPairMap = new HashMap();
    private final Map<KeyPair<?, ?>, KeyPair<T, T>> flippedKeyMap = new HashMap();
    private final Set<KeyPair<?, ?>> lockedKeys = new HashSet();
    private final Set<KeyPair<?, ?>> lockedFlippedKeys = new HashSet();

    public abstract void add(DexClassRepository dexClassRepository, KeyPair<T, T> keyPair);

    public abstract int apply(DexClassRepository dexClassRepository);

    public abstract SmaliDirective getSmaliDirective();

    protected void onChanged() {
    }

    public void add(DexClassRepository dexClassRepository, T t, T t2) {
        add(dexClassRepository, new KeyPair<>(t, t2));
    }

    public void add(T t, T t2) {
        add(new KeyPair<>(t, t2));
    }

    public void add(KeyPair<T, T> keyPair) {
        addToSet(keyPair);
    }

    public void addAll(Collection<KeyPair<T, T>> collection) {
        addAll(collection.iterator());
    }

    public void addAll(Iterator<KeyPair<T, T>> it) {
        while (it.hasNext()) {
            add(it.next());
        }
    }

    public void addAll(DexClassRepository dexClassRepository, Collection<KeyPair<T, T>> collection) {
        if (collection != null) {
            addAll(dexClassRepository, collection.iterator());
        }
    }

    public void addAll(DexClassRepository dexClassRepository, Iterator<KeyPair<T, T>> it) {
        while (it.hasNext()) {
            add(dexClassRepository, it.next());
        }
    }

    /* JADX WARN: Code restructure failed: missing block: B:17:0x0047, code lost:
    
        if (r4.flippedKeyMap.get(r2) != null) goto L27;
     */
    /* JADX WARN: Removed duplicated region for block: B:19:0x0054  */
    /* JADX WARN: Removed duplicated region for block: B:23:0x0058  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private void addToSet(KeyPair<T, T> keyPair) {
        if (keyPair == null || !keyPair.isValid()) {
            return;
        }
        boolean z = true;
        boolean z2 = this.lockedKeys.contains(keyPair) || this.lockedFlippedKeys.contains(keyPair);
        KeyPair<T, T> flip = keyPair.flip();
        if (this.lockedFlippedKeys.contains(flip) || this.lockedKeys.contains(flip)) {
            if (z2) {
                return;
            } else {
                z2 = true;
            }
        }
        if (!z2) {
            KeyPair<T, T> keyPair2 = this.keyPairMap.get(keyPair);
            if (keyPair2 != null) {
                if (keyPair.equalsBoth(keyPair2)) {
                    return;
                }
            }
            if (!z) {
                lockKey(keyPair, flip);
            } else {
                this.keyPairMap.put(keyPair, keyPair);
                this.flippedKeyMap.put(flip, keyPair);
            }
            onChanged();
        }
        z = z2;
        if (!z) {
        }
        onChanged();
    }

    private void lockKey(KeyPair<T, T> keyPair, KeyPair<T, T> keyPair2) {
        this.lockedKeys.add(keyPair);
        this.lockedFlippedKeys.add(keyPair2);
        KeyPair<T, T> remove = this.keyPairMap.remove(keyPair);
        if (remove == null) {
            remove = this.keyPairMap.remove(keyPair2);
        }
        KeyPair<T, T> remove2 = this.flippedKeyMap.remove(keyPair2);
        if (remove2 == null) {
            remove2 = this.flippedKeyMap.remove(keyPair);
        }
        if (remove != null && !remove.equalsBoth(keyPair)) {
            lockKey(remove, remove.flip());
        }
        if (remove2 == null || remove2.equalsBoth(keyPair)) {
            return;
        }
        lockKey(remove2, remove2.flip());
    }

    public boolean isLocked(KeyPair<?, ?> keyPair) {
        if (keyPair == null) {
            return false;
        }
        KeyPair<?, ?> flip = keyPair.flip();
        return this.lockedKeys.contains(keyPair) || this.lockedFlippedKeys.contains(keyPair) || this.lockedKeys.contains(flip) || this.lockedFlippedKeys.contains(flip);
    }

    public void lock(KeyPair<T, T> keyPair) {
        if (keyPair == null || !keyPair.isValid()) {
            return;
        }
        lockKey(keyPair, keyPair.flip());
    }

    public void lockAll(Iterable<? extends KeyPair<T, T>> iterable) {
        if (iterable != null) {
            Iterator<? extends KeyPair<T, T>> it = iterable.iterator();
            while (it.hasNext()) {
                lock(it.next());
            }
        }
    }

    public void unlock(KeyPair<T, T> keyPair) {
        if (keyPair != null) {
            KeyPair<T, T> flip = keyPair.flip();
            this.lockedKeys.remove(keyPair);
            this.lockedFlippedKeys.remove(flip);
            add(keyPair);
        }
    }

    public void close() {
        this.keyPairMap.clear();
        this.flippedKeyMap.clear();
        this.lockedKeys.clear();
        this.lockedFlippedKeys.clear();
    }

    public boolean isEmpty() {
        return size() == 0 && lockedSize() == 0;
    }

    public int size() {
        return this.keyPairMap.size();
    }

    public int lockedSize() {
        return this.lockedKeys.size();
    }

    /* JADX WARN: Type inference failed for: r1v0, types: [com.reandroid.dex.key.Key] */
    /* JADX WARN: Type inference failed for: r1v2, types: [com.reandroid.dex.key.Key] */
    public boolean contains(KeyPair<?, ?> keyPair) {
        if (keyPair != null) {
            return contains((Key) keyPair.getFirst()) || contains((Key) keyPair.getSecond()) || isLocked(keyPair);
        }
        return false;
    }

    public boolean contains(Key key) {
        return find(key) != null;
    }

    public KeyPair<T, T> get(Key key) {
        return this.keyPairMap.get(new KeyPair(key, null));
    }

    public KeyPair<T, T> getFlipped(Key key) {
        return this.flippedKeyMap.get(new KeyPair(key, null));
    }

    public KeyPair<T, T> find(Key key) {
        KeyPair<T, T> keyPair = get(key);
        return keyPair == null ? getFlipped(key) : keyPair;
    }

    public KeyPair<T, T> removeKey(Key key) {
        return remove(find(key));
    }

    public KeyPair<T, T> remove(KeyPair<T, T> keyPair) {
        if (keyPair == null) {
            return null;
        }
        KeyPair<T, T> flip = keyPair.flip();
        KeyPair<T, T> remove = this.keyPairMap.remove(keyPair);
        KeyPair<T, T> remove2 = this.keyPairMap.remove(flip);
        if (remove == null) {
            remove = remove2;
        }
        KeyPair<T, T> remove3 = this.flippedKeyMap.remove(flip);
        if (remove == null) {
            remove = remove3;
        }
        KeyPair<T, T> remove4 = this.flippedKeyMap.remove(keyPair);
        if (remove == null) {
            remove = remove4;
        }
        this.lockedKeys.remove(keyPair);
        this.lockedKeys.remove(flip);
        this.lockedFlippedKeys.remove(keyPair);
        this.lockedFlippedKeys.remove(flip);
        return remove;
    }

    public T getReplace(Key key) {
        KeyPair<T, T> keyPair = get(key);
        if (keyPair != null) {
            return keyPair.getSecond();
        }
        return null;
    }

    public <E extends Key> E replaceInKey(E e) {
        T replace = getReplace(e);
        if (replace != null) {
            return e.getClass() == replace.getClass() ? (E) ObjectsUtil.cast(replace) : e;
        }
        Iterator<? extends Key> contents = e.contents();
        while (contents.hasNext()) {
            Key next = contents.next();
            T replace2 = getReplace(next);
            if (replace2 != null) {
                e = (E) replaceKey(e, next, replace2);
            }
        }
        return (E) ObjectsUtil.cast(e);
    }

    public Key replaceKey(Key key, Key key2, Key key3) {
        return key.replaceKey(key2, key3);
    }

    public List<KeyPair<T, T>> toList() {
        return toList(CompareUtil.getComparableComparator());
    }

    public List<KeyPair<T, T>> toList(Comparator<KeyPair<? super T, ? super T>> comparator) {
        ArrayCollection arrayCollection = new ArrayCollection(getKeyPairSet());
        if (comparator != null) {
            arrayCollection.sort(comparator);
        }
        return arrayCollection;
    }

    public List<KeyPair<T, T>> listLocked() {
        return (List) ObjectsUtil.cast(new ArrayCollection(this.lockedKeys));
    }

    public void validate(DexClassRepository dexClassRepository) {
        for (KeyPair<T, T> keyPair : toList()) {
            if (containsDeclaration(dexClassRepository, keyPair.getSecond())) {
                lock(keyPair);
            }
        }
    }

    protected boolean containsDeclaration(DexClassRepository dexClassRepository, T t) {
        return dexClassRepository.getDexDeclaration(t) != null;
    }

    public int apply(Rename<?> rename) {
        int i = 0;
        if (!isEmpty() && !rename.isEmpty()) {
            for (KeyPair<?, ?> keyPair : rename.toList()) {
                KeyPair<?, ?> apply = apply(keyPair);
                if (apply != keyPair) {
                    rename.replace(keyPair, apply);
                    i++;
                }
            }
        }
        return i;
    }

    /* JADX WARN: Type inference failed for: r0v0, types: [com.reandroid.dex.key.Key] */
    /* JADX WARN: Type inference failed for: r2v0, types: [com.reandroid.dex.key.Key] */
    public KeyPair<?, ?> apply(KeyPair<?, ?> keyPair) {
        ?? first = keyPair.getFirst();
        Key renameKey = renameKey(first);
        ?? second = keyPair.getSecond();
        Key renameKey2 = renameKey(second);
        return (first == renameKey && second == renameKey2) ? keyPair : new KeyPair<>(renameKey, renameKey2);
    }

    private void replace(KeyPair<?, ?> keyPair, KeyPair<?, ?> keyPair2) {
        if (this.keyPairMap.remove(keyPair) != null) {
            this.flippedKeyMap.remove(keyPair.flip());
            add((KeyPair) ObjectsUtil.cast(keyPair2));
        }
    }

    protected Key renameKey(Key key) {
        Iterator uniqueOf = CollectionUtil.uniqueOf(key.contents());
        while (uniqueOf.hasNext()) {
            Key key2 = (Key) uniqueOf.next();
            T replace = getReplace(key2);
            if (replace != null) {
                key = replaceKey(key, key2, replace);
            }
        }
        return key;
    }

    public KeyPair<T, T> mergeRename(KeyPair<T, T> keyPair) {
        KeyPair<T, T> keyPair2 = get(keyPair.getSecond());
        return (keyPair2 == null || keyPair2.equalsBoth(keyPair)) ? keyPair : new KeyPair<>(keyPair.getFirst(), keyPair2.getSecond());
    }

    public Set<KeyPair<T, T>> getKeyPairSet() {
        return (Set) ObjectsUtil.cast(this.keyPairMap.keySet());
    }

    @Override // com.reandroid.dex.smali.SmaliFormat
    public void append(SmaliWriter smaliWriter) throws IOException {
        SmaliDirective smaliDirective = getSmaliDirective();
        smaliDirective.append(smaliWriter);
        smaliWriter.appendComment("size = " + size());
        int lockedSize = lockedSize();
        if (lockedSize != 0) {
            smaliWriter.appendComment("locked = " + lockedSize, false);
        }
        smaliWriter.indentPlus();
        for (KeyPair<T, T> keyPair : toList()) {
            smaliWriter.newLine();
            keyPair.append(smaliWriter);
        }
        for (KeyPair<T, T> keyPair2 : listLocked()) {
            smaliWriter.newLine();
            smaliWriter.appendComment(keyPair2.toString());
        }
        smaliWriter.indentMinus();
        smaliDirective.appendEnd(smaliWriter);
        smaliWriter.newLine();
    }

    @Override // com.reandroid.dex.smali.SmaliParser
    public void parse(SmaliReader smaliReader) throws IOException {
        parse(null, smaliReader);
    }

    public void parse(DexClassRepository dexClassRepository, SmaliReader smaliReader) throws IOException {
        smaliReader.skipWhitespacesOrComment();
        if (smaliReader.finished()) {
            return;
        }
        SmaliDirective smaliDirective = getSmaliDirective();
        if (smaliDirective.isEnd(smaliReader)) {
            smaliDirective.skipEnd(smaliReader);
            return;
        }
        SmaliParseException.expect(smaliReader, smaliDirective);
        smaliReader.skipWhitespacesOrComment();
        while (!smaliDirective.isEnd(smaliReader)) {
            KeyPair<T, T> read = KeyPair.read(smaliDirective, smaliReader);
            if (dexClassRepository == null) {
                add(read);
            } else {
                add(dexClassRepository, read);
            }
            smaliReader.skipWhitespacesOrComment();
        }
        SmaliParseException.expect(smaliReader, smaliDirective, true);
    }

    public void writeSmali(File file) throws IOException {
        SmaliWriter smaliWriter = new SmaliWriter();
        smaliWriter.setWriter(file);
        append(smaliWriter);
        smaliWriter.close();
    }

    public String toSmaliString() {
        return SmaliWriter.toStringSafe(this);
    }

    public Rename<T> flip() {
        Rename<T> createRename = RenameFactory.DEFAULT_FACTORY.createRename(getSmaliDirective());
        Iterator<KeyPair<T, T>> it = getKeyPairSet().iterator();
        while (it.hasNext()) {
            createRename.add(it.next().flip());
        }
        return createRename;
    }

    public String toString() {
        return size() + "/" + lockedSize();
    }

    public static Rename<?> read(SmaliReader smaliReader) throws IOException {
        return read(null, null, smaliReader);
    }

    public static Rename<?> read(RenameFactory renameFactory, DexClassRepository dexClassRepository, SmaliReader smaliReader) throws IOException {
        if (renameFactory == null) {
            renameFactory = RenameFactory.DEFAULT_FACTORY;
        }
        smaliReader.skipWhitespacesOrComment();
        SmaliDirective parse = SmaliDirective.parse(smaliReader, false);
        if (parse == null) {
            throw new SmaliParseException("Expecting rename directives (.class, .field, .method ...)", smaliReader);
        }
        if (parse.isEnd(smaliReader)) {
            throw new SmaliParseException("Unexpected end", smaliReader);
        }
        Rename<?> createRename = renameFactory.createRename(parse);
        if (createRename == null) {
            throw new SmaliParseException("Unknown rename directive", smaliReader);
        }
        createRename.parse(dexClassRepository, smaliReader);
        return createRename;
    }
}
