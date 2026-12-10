package org.p017jf.dexlib2.writer.pool;

import java.util.Collection;
import java.util.Map;
import org.p017jf.dexlib2.writer.IndexSection;
import org.p017jf.util.ExceptionWithContext;

/* loaded from: classes3.dex */
public abstract class BaseIndexPool<Key> extends BasePool<Key, Integer> implements IndexSection<Key> {
    public BaseIndexPool(DexPool dexPool) {
        super(dexPool);
    }

    @Override // org.p017jf.dexlib2.writer.IndexSection
    public Collection<? extends Map.Entry<? extends Key, Integer>> getItems() {
        return this.internedItems.entrySet();
    }

    @Override // org.p017jf.dexlib2.writer.IndexSection
    public int getItemIndex(Key key) {
        Integer num = (Integer) this.internedItems.get(key);
        if (num == null) {
            throw new ExceptionWithContext("Item not found.: %s", getItemString(key));
        }
        return num.intValue();
    }

    protected String getItemString(Key key) {
        return key.toString();
    }
}
