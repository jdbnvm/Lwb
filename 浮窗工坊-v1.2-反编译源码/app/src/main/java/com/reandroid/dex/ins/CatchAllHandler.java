package com.reandroid.dex.ins;

import com.reandroid.dex.base.Ule128Item;
import com.reandroid.dex.key.TypeKey;
import com.reandroid.dex.p012id.TypeId;
import com.reandroid.dex.smali.SmaliDirective;

/* loaded from: classes2.dex */
public class CatchAllHandler extends ExceptionHandler {
    @Override // com.reandroid.dex.ins.ExceptionHandler
    TypeId getTypeId() {
        return null;
    }

    @Override // com.reandroid.dex.ins.ExceptionHandler
    public boolean isCatchAll() {
        return true;
    }

    @Override // com.reandroid.dex.ins.ExceptionHandler
    public boolean traps(TypeKey typeKey) {
        return true;
    }

    public CatchAllHandler() {
        super(0);
    }

    CatchAllHandler(boolean z) {
    }

    CatchAllHandler newCompact(TryItem tryItem) {
        Compact compact = new Compact(this);
        compact.setIndex(getIndex());
        compact.setParent(tryItem);
        return compact;
    }

    @Override // com.reandroid.dex.ins.ExceptionHandler, com.reandroid.dex.smali.SmaliRegion
    public SmaliDirective getSmaliDirective() {
        return SmaliDirective.CATCH_ALL;
    }

    static class Compact extends CatchAllHandler {
        private final CatchAllHandler catchAllHandler;

        Compact(CatchAllHandler catchAllHandler) {
            super(true);
            this.catchAllHandler = catchAllHandler;
        }

        @Override // com.reandroid.dex.ins.ExceptionHandler
        public boolean isRemoved() {
            return super.isRemoved() || this.catchAllHandler.isRemoved();
        }

        @Override // com.reandroid.dex.ins.ExceptionHandler
        Ule128Item getCatchAddressUle128() {
            return this.catchAllHandler.getCatchAddressUle128();
        }
    }
}
