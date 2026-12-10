package org.p017jf.dexlib2.immutable.debug;

import org.p017jf.dexlib2.base.reference.BaseStringReference;
import org.p017jf.dexlib2.iface.debug.SetSourceFile;
import org.p017jf.dexlib2.iface.reference.StringReference;

/* loaded from: classes3.dex */
public class ImmutableSetSourceFile extends ImmutableDebugItem implements SetSourceFile {
    protected final String sourceFile;

    @Override // org.p017jf.dexlib2.iface.debug.DebugItem
    public int getDebugItemType() {
        return 9;
    }

    public ImmutableSetSourceFile(int i, String str) {
        super(i);
        this.sourceFile = str;
    }

    /* renamed from: of */
    public static ImmutableSetSourceFile m285of(SetSourceFile setSourceFile) {
        if (setSourceFile instanceof ImmutableSetSourceFile) {
            return (ImmutableSetSourceFile) setSourceFile;
        }
        return new ImmutableSetSourceFile(setSourceFile.getCodeAddress(), setSourceFile.getSourceFile());
    }

    @Override // org.p017jf.dexlib2.iface.debug.SetSourceFile
    public String getSourceFile() {
        return this.sourceFile;
    }

    @Override // org.p017jf.dexlib2.iface.debug.SetSourceFile
    public StringReference getSourceFileReference() {
        if (this.sourceFile == null) {
            return null;
        }
        return new BaseStringReference() { // from class: org.jf.dexlib2.immutable.debug.ImmutableSetSourceFile.1
            @Override // org.p017jf.dexlib2.iface.reference.StringReference
            public String getString() {
                return ImmutableSetSourceFile.this.sourceFile;
            }
        };
    }
}
