package org.p017jf.dexlib2.writer.pool;

import org.p017jf.dexlib2.iface.reference.TypeReference;
import org.p017jf.dexlib2.writer.TypeSection;

/* loaded from: classes3.dex */
public class TypePool extends StringTypeBasePool implements TypeSection<CharSequence, CharSequence, TypeReference> {
    @Override // org.p017jf.dexlib2.writer.TypeSection
    public CharSequence getString(CharSequence charSequence) {
        return charSequence;
    }

    public TypePool(DexPool dexPool) {
        super(dexPool);
    }

    public void intern(CharSequence charSequence) {
        String obj = charSequence.toString();
        if (((Integer) this.internedItems.put(obj, 0)) == null) {
            ((StringPool) this.dexPool.stringSection).intern(obj);
        }
    }

    public void internNullable(CharSequence charSequence) {
        if (charSequence != null) {
            intern(charSequence);
        }
    }

    @Override // org.p017jf.dexlib2.writer.TypeSection
    public int getItemIndex(TypeReference typeReference) {
        return getItemIndex((CharSequence) typeReference.getType());
    }
}
