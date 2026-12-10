package org.p017jf.dexlib2.builder;

import org.p017jf.dexlib2.base.BaseExceptionHandler;
import org.p017jf.dexlib2.iface.reference.TypeReference;

/* loaded from: classes3.dex */
public abstract class BuilderExceptionHandler extends BaseExceptionHandler {
    protected final Label handler;

    private BuilderExceptionHandler(Label label) {
        this.handler = label;
    }

    public Label getHandler() {
        return this.handler;
    }

    static BuilderExceptionHandler newExceptionHandler(final TypeReference typeReference, Label label) {
        if (typeReference == null) {
            return newExceptionHandler(label);
        }
        return new BuilderExceptionHandler(label) { // from class: org.jf.dexlib2.builder.BuilderExceptionHandler.1
            @Override // org.p017jf.dexlib2.iface.ExceptionHandler
            public String getExceptionType() {
                return typeReference.getType();
            }

            @Override // org.p017jf.dexlib2.iface.ExceptionHandler
            public int getHandlerCodeAddress() {
                return this.handler.getCodeAddress();
            }

            @Override // org.p017jf.dexlib2.base.BaseExceptionHandler, org.p017jf.dexlib2.iface.ExceptionHandler
            public TypeReference getExceptionTypeReference() {
                return typeReference;
            }
        };
    }

    static BuilderExceptionHandler newExceptionHandler(Label label) {
        return new BuilderExceptionHandler(label) { // from class: org.jf.dexlib2.builder.BuilderExceptionHandler.2
            @Override // org.p017jf.dexlib2.iface.ExceptionHandler
            public String getExceptionType() {
                return null;
            }

            @Override // org.p017jf.dexlib2.iface.ExceptionHandler
            public int getHandlerCodeAddress() {
                return this.handler.getCodeAddress();
            }
        };
    }

    static BuilderExceptionHandler newExceptionHandler(final String str, Label label) {
        if (str == null) {
            return newExceptionHandler(label);
        }
        return new BuilderExceptionHandler(label) { // from class: org.jf.dexlib2.builder.BuilderExceptionHandler.3
            @Override // org.p017jf.dexlib2.iface.ExceptionHandler
            public String getExceptionType() {
                return str;
            }

            @Override // org.p017jf.dexlib2.iface.ExceptionHandler
            public int getHandlerCodeAddress() {
                return this.handler.getCodeAddress();
            }
        };
    }
}
