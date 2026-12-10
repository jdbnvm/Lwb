package org.p017jf.dexlib2.dexbacked;

/* loaded from: classes3.dex */
public class DexBackedCatchAllExceptionHandler extends DexBackedExceptionHandler {
    private final int handlerCodeAddress;

    @Override // org.p017jf.dexlib2.iface.ExceptionHandler
    public String getExceptionType() {
        return null;
    }

    public DexBackedCatchAllExceptionHandler(DexReader<?> dexReader) {
        this.handlerCodeAddress = dexReader.readSmallUleb128();
    }

    @Override // org.p017jf.dexlib2.iface.ExceptionHandler
    public int getHandlerCodeAddress() {
        return this.handlerCodeAddress;
    }
}
