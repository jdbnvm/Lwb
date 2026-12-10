package com.reandroid.dex.ins;

import com.reandroid.dex.base.Ule128Item;
import com.reandroid.dex.base.UsageMarker;
import com.reandroid.dex.key.TypeKey;
import com.reandroid.dex.p012id.TypeId;
import com.reandroid.dex.reference.Ule128IdItemReference;
import com.reandroid.dex.sections.SectionType;
import com.reandroid.dex.smali.SmaliDirective;
import com.reandroid.dex.smali.model.SmaliCodeCatch;
import com.reandroid.dex.smali.model.SmaliCodeExceptionHandler;

/* loaded from: classes2.dex */
public class CatchTypedHandler extends ExceptionHandler {
    private final Ule128IdItemReference<TypeId> typeId;

    @Override // com.reandroid.dex.ins.ExceptionHandler
    public boolean isCatchAll() {
        return false;
    }

    public CatchTypedHandler() {
        super(1);
        Ule128IdItemReference<TypeId> ule128IdItemReference = new Ule128IdItemReference<>(SectionType.TYPE_ID, UsageMarker.USAGE_INSTRUCTION);
        this.typeId = ule128IdItemReference;
        addChild(0, ule128IdItemReference);
    }

    CatchTypedHandler(Ule128IdItemReference<TypeId> ule128IdItemReference) {
        this.typeId = ule128IdItemReference;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public CatchTypedHandler newCompact(TryItem tryItem) {
        Compact compact = new Compact(this);
        compact.setIndex(getIndex());
        compact.setParent(tryItem);
        return compact;
    }

    @Override // com.reandroid.dex.ins.ExceptionHandler
    public boolean traps(TypeKey typeKey) {
        return typeKey != null && typeKey.equals(getKey());
    }

    @Override // com.reandroid.dex.ins.ExceptionHandler
    public TypeId getTypeId() {
        return getTypeUle128().getItem();
    }

    @Override // com.reandroid.dex.ins.ExceptionHandler
    public TypeKey getKey() {
        return (TypeKey) getTypeUle128().getKey();
    }

    @Override // com.reandroid.dex.ins.ExceptionHandler
    public void setKey(TypeKey typeKey) {
        getTypeUle128().setKey(typeKey);
    }

    Ule128IdItemReference<TypeId> getTypeUle128() {
        return this.typeId;
    }

    @Override // com.reandroid.dex.ins.ExceptionHandler, com.reandroid.dex.smali.SmaliRegion
    public SmaliDirective getSmaliDirective() {
        return SmaliDirective.CATCH;
    }

    @Override // com.reandroid.dex.ins.ExceptionHandler
    public void onRemove() {
        super.onRemove();
        this.typeId.setItem((Ule128IdItemReference<TypeId>) null);
    }

    @Override // com.reandroid.dex.ins.ExceptionHandler
    public void merge(ExceptionHandler exceptionHandler) {
        super.merge(exceptionHandler);
        this.typeId.setKey(((CatchTypedHandler) exceptionHandler).typeId.getKey());
    }

    @Override // com.reandroid.dex.ins.ExceptionHandler
    public void fromSmali(SmaliCodeExceptionHandler smaliCodeExceptionHandler) {
        this.typeId.setKey(((SmaliCodeCatch) smaliCodeExceptionHandler).getType());
        super.fromSmali(smaliCodeExceptionHandler);
    }

    static class Compact extends CatchTypedHandler {
        private final CatchTypedHandler catchTypedHandler;

        @Override // com.reandroid.dex.ins.CatchTypedHandler, com.reandroid.dex.ins.ExceptionHandler
        public void merge(ExceptionHandler exceptionHandler) {
        }

        Compact(CatchTypedHandler catchTypedHandler) {
            super(null);
            this.catchTypedHandler = catchTypedHandler;
        }

        @Override // com.reandroid.dex.ins.ExceptionHandler
        public boolean isRemoved() {
            return super.isRemoved() || this.catchTypedHandler.isRemoved();
        }

        @Override // com.reandroid.dex.ins.CatchTypedHandler
        Ule128IdItemReference<TypeId> getTypeUle128() {
            return this.catchTypedHandler.getTypeUle128();
        }

        @Override // com.reandroid.dex.ins.ExceptionHandler
        Ule128Item getCatchAddressUle128() {
            return this.catchTypedHandler.getCatchAddressUle128();
        }
    }
}
