package org.p017jf.dexlib2.iface;

import java.util.List;
import java.util.Set;
import org.p017jf.dexlib2.Opcodes;
import org.p017jf.dexlib2.extra.DexMarker;

/* loaded from: classes3.dex */
public interface DexFile {
    Set<? extends ClassDef> getClasses();

    List<DexMarker> getMarkers();

    Opcodes getOpcodes();
}
