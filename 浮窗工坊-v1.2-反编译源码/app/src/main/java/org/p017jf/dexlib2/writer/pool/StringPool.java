package org.p017jf.dexlib2.writer.pool;

import org.p017jf.dexlib2.iface.reference.StringReference;
import org.p017jf.dexlib2.writer.StringSection;
import org.p017jf.util.ExceptionWithContext;

/* loaded from: classes3.dex */
public class StringPool extends StringTypeBasePool implements StringSection<CharSequence, StringReference> {
    public StringPool(DexPool dexPool) {
        super(dexPool);
    }

    public void intern(CharSequence charSequence) {
        this.internedItems.put(charSequence.toString(), 0);
    }

    public void internNullable(CharSequence charSequence) {
        if (charSequence != null) {
            intern(charSequence);
        }
    }

    @Override // org.p017jf.dexlib2.writer.StringSection
    public int getItemIndex(StringReference stringReference) {
        Integer num = (Integer) this.internedItems.get(stringReference.toString());
        if (num == null) {
            throw new ExceptionWithContext("Item not found.: %s", stringReference.toString());
        }
        return num.intValue();
    }

    @Override // org.p017jf.dexlib2.writer.StringSection
    public boolean hasJumboIndexes() {
        return this.internedItems.size() > 65536;
    }
}
