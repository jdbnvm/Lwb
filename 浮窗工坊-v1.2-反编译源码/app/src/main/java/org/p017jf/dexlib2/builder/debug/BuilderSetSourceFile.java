package org.p017jf.dexlib2.builder.debug;

import org.p017jf.dexlib2.builder.BuilderDebugItem;
import org.p017jf.dexlib2.iface.debug.SetSourceFile;
import org.p017jf.dexlib2.iface.reference.StringReference;

/* loaded from: classes3.dex */
public class BuilderSetSourceFile extends BuilderDebugItem implements SetSourceFile {
    private final StringReference sourceFile;

    @Override // org.p017jf.dexlib2.iface.debug.DebugItem
    public int getDebugItemType() {
        return 9;
    }

    public BuilderSetSourceFile(StringReference stringReference) {
        this.sourceFile = stringReference;
    }

    @Override // org.p017jf.dexlib2.iface.debug.SetSourceFile
    public String getSourceFile() {
        StringReference stringReference = this.sourceFile;
        if (stringReference == null) {
            return null;
        }
        return stringReference.getString();
    }

    @Override // org.p017jf.dexlib2.iface.debug.SetSourceFile
    public StringReference getSourceFileReference() {
        return this.sourceFile;
    }
}
