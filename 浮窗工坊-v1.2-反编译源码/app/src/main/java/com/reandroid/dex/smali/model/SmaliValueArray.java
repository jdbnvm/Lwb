package com.reandroid.dex.smali.model;

import com.reandroid.dex.key.ArrayValueKey;
import com.reandroid.dex.key.Key;
import com.reandroid.dex.smali.SmaliParseException;
import com.reandroid.dex.smali.SmaliReader;
import com.reandroid.dex.smali.SmaliWriter;
import com.reandroid.dex.value.DexValueType;
import java.io.IOException;
import java.util.Iterator;

/* loaded from: classes2.dex */
public class SmaliValueArray extends SmaliValue implements Iterable<SmaliValue> {
    private final SmaliSet<SmaliValue> values;

    public SmaliValueArray() {
        SmaliSet<SmaliValue> smaliSet = new SmaliSet<>();
        this.values = smaliSet;
        smaliSet.setParent(this);
    }

    @Override // com.reandroid.dex.smali.model.SmaliValue, com.reandroid.dex.key.KeyItem
    public ArrayValueKey getKey() {
        int size = size();
        Key[] keyArr = new Key[size];
        for (int i = 0; i < size; i++) {
            keyArr[i] = get(i).getKey();
        }
        return ArrayValueKey.m136of(keyArr);
    }

    @Override // com.reandroid.dex.smali.model.SmaliValue, com.reandroid.dex.key.KeyReference
    public void setKey(Key key) {
        clear();
        Iterator<T> it = ((ArrayValueKey) key).iterator();
        while (it.hasNext()) {
            addValue((Key) it.next());
        }
    }

    public SmaliSet<SmaliValue> getValues() {
        return this.values;
    }

    public boolean contains(SmaliValue smaliValue) {
        return this.values.contains(smaliValue);
    }

    public SmaliValue remove(int i) {
        return this.values.remove(i);
    }

    public boolean remove(SmaliValue smaliValue) {
        return this.values.remove((SmaliSet<SmaliValue>) smaliValue);
    }

    public void clear() {
        this.values.clear();
    }

    public void addValue(Key key) {
        SmaliValue createForValue = SmaliValueFactory.createForValue(key);
        add(createForValue);
        createForValue.setKey(key);
    }

    public boolean add(SmaliValue smaliValue) {
        return this.values.add(smaliValue);
    }

    public SmaliValue get(int i) {
        return this.values.get(i);
    }

    public int size() {
        return this.values.size();
    }

    public boolean isEmpty() {
        return this.values.isEmpty();
    }

    @Override // java.lang.Iterable
    public Iterator<SmaliValue> iterator() {
        return this.values.iterator();
    }

    @Override // com.reandroid.dex.smali.model.SmaliValue
    public DexValueType<?> getValueType() {
        return DexValueType.ARRAY;
    }

    @Override // com.reandroid.dex.smali.model.Smali, com.reandroid.dex.smali.SmaliFormat
    public void append(SmaliWriter smaliWriter) throws IOException {
        smaliWriter.append('{');
        Iterator<SmaliValue> it = iterator();
        boolean z = false;
        while (it.hasNext()) {
            SmaliValue next = it.next();
            if (z) {
                smaliWriter.append(',');
            } else {
                smaliWriter.indentPlus();
            }
            smaliWriter.newLine();
            next.append(smaliWriter);
            z = true;
        }
        if (z) {
            smaliWriter.indentMinus();
            smaliWriter.newLine();
        }
        smaliWriter.append('}');
    }

    @Override // com.reandroid.dex.smali.model.SmaliValue, com.reandroid.dex.smali.SmaliParser
    public void parse(SmaliReader smaliReader) throws IOException {
        smaliReader.skipWhitespaces();
        SmaliParseException.expect(smaliReader, '{');
        smaliReader.skipWhitespaces();
        while (true) {
            SmaliValue createNext = createNext(smaliReader);
            if (createNext != null) {
                add(createNext);
                createNext.parse(smaliReader);
                smaliReader.skipWhitespacesOrComment();
                if (smaliReader.get() == 44) {
                    smaliReader.skip(1);
                }
            } else {
                smaliReader.skipWhitespaces();
                SmaliParseException.expect(smaliReader, '}');
                return;
            }
        }
    }

    private SmaliValue createNext(SmaliReader smaliReader) throws IOException {
        smaliReader.skipWhitespacesOrComment();
        if (smaliReader.get() == 125) {
            return null;
        }
        return SmaliValueFactory.create(smaliReader);
    }
}
