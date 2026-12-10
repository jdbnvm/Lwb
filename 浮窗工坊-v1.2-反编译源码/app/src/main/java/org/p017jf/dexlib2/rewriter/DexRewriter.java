package org.p017jf.dexlib2.rewriter;

import org.p017jf.dexlib2.iface.Annotation;
import org.p017jf.dexlib2.iface.AnnotationElement;
import org.p017jf.dexlib2.iface.ClassDef;
import org.p017jf.dexlib2.iface.DexFile;
import org.p017jf.dexlib2.iface.ExceptionHandler;
import org.p017jf.dexlib2.iface.Field;
import org.p017jf.dexlib2.iface.Method;
import org.p017jf.dexlib2.iface.MethodImplementation;
import org.p017jf.dexlib2.iface.MethodParameter;
import org.p017jf.dexlib2.iface.TryBlock;
import org.p017jf.dexlib2.iface.debug.DebugItem;
import org.p017jf.dexlib2.iface.instruction.Instruction;
import org.p017jf.dexlib2.iface.reference.FieldReference;
import org.p017jf.dexlib2.iface.reference.MethodReference;
import org.p017jf.dexlib2.iface.value.EncodedValue;

/* loaded from: classes3.dex */
public class DexRewriter implements Rewriters {
    private final Rewriter<AnnotationElement> annotationElementRewriter;
    private final Rewriter<Annotation> annotationRewriter;
    private final Rewriter<ClassDef> classDefRewriter;
    private final Rewriter<DebugItem> debugItemRewriter;
    private final Rewriter<DexFile> dexFileRewriter;
    private final Rewriter<EncodedValue> encodedValueRewriter;
    private final Rewriter<ExceptionHandler> exceptionHandlerRewriter;
    private final Rewriter<FieldReference> fieldReferenceRewriter;
    private final Rewriter<Field> fieldRewriter;
    private final Rewriter<Instruction> instructionRewriter;
    private final Rewriter<MethodImplementation> methodImplementationRewriter;
    private final Rewriter<MethodParameter> methodParameterRewriter;
    private final Rewriter<MethodReference> methodReferenceRewriter;
    private final Rewriter<Method> methodRewriter;
    private final Rewriter<TryBlock<? extends ExceptionHandler>> tryBlockRewriter;
    private final Rewriter<String> typeRewriter;

    public DexRewriter(RewriterModule rewriterModule) {
        this.dexFileRewriter = rewriterModule.getDexFileRewriter(this);
        this.classDefRewriter = rewriterModule.getClassDefRewriter(this);
        this.fieldRewriter = rewriterModule.getFieldRewriter(this);
        this.methodRewriter = rewriterModule.getMethodRewriter(this);
        this.methodParameterRewriter = rewriterModule.getMethodParameterRewriter(this);
        this.methodImplementationRewriter = rewriterModule.getMethodImplementationRewriter(this);
        this.instructionRewriter = rewriterModule.getInstructionRewriter(this);
        this.tryBlockRewriter = rewriterModule.getTryBlockRewriter(this);
        this.exceptionHandlerRewriter = rewriterModule.getExceptionHandlerRewriter(this);
        this.debugItemRewriter = rewriterModule.getDebugItemRewriter(this);
        this.typeRewriter = rewriterModule.getTypeRewriter(this);
        this.fieldReferenceRewriter = rewriterModule.getFieldReferenceRewriter(this);
        this.methodReferenceRewriter = rewriterModule.getMethodReferenceRewriter(this);
        this.annotationRewriter = rewriterModule.getAnnotationRewriter(this);
        this.annotationElementRewriter = rewriterModule.getAnnotationElementRewriter(this);
        this.encodedValueRewriter = rewriterModule.getEncodedValueRewriter(this);
    }

    @Override // org.p017jf.dexlib2.rewriter.Rewriters
    public Rewriter<DexFile> getDexFileRewriter() {
        return this.dexFileRewriter;
    }

    @Override // org.p017jf.dexlib2.rewriter.Rewriters
    public Rewriter<ClassDef> getClassDefRewriter() {
        return this.classDefRewriter;
    }

    @Override // org.p017jf.dexlib2.rewriter.Rewriters
    public Rewriter<Field> getFieldRewriter() {
        return this.fieldRewriter;
    }

    @Override // org.p017jf.dexlib2.rewriter.Rewriters
    public Rewriter<Method> getMethodRewriter() {
        return this.methodRewriter;
    }

    @Override // org.p017jf.dexlib2.rewriter.Rewriters
    public Rewriter<MethodParameter> getMethodParameterRewriter() {
        return this.methodParameterRewriter;
    }

    @Override // org.p017jf.dexlib2.rewriter.Rewriters
    public Rewriter<MethodImplementation> getMethodImplementationRewriter() {
        return this.methodImplementationRewriter;
    }

    @Override // org.p017jf.dexlib2.rewriter.Rewriters
    public Rewriter<Instruction> getInstructionRewriter() {
        return this.instructionRewriter;
    }

    @Override // org.p017jf.dexlib2.rewriter.Rewriters
    public Rewriter<TryBlock<? extends ExceptionHandler>> getTryBlockRewriter() {
        return this.tryBlockRewriter;
    }

    @Override // org.p017jf.dexlib2.rewriter.Rewriters
    public Rewriter<ExceptionHandler> getExceptionHandlerRewriter() {
        return this.exceptionHandlerRewriter;
    }

    @Override // org.p017jf.dexlib2.rewriter.Rewriters
    public Rewriter<DebugItem> getDebugItemRewriter() {
        return this.debugItemRewriter;
    }

    @Override // org.p017jf.dexlib2.rewriter.Rewriters
    public Rewriter<String> getTypeRewriter() {
        return this.typeRewriter;
    }

    @Override // org.p017jf.dexlib2.rewriter.Rewriters
    public Rewriter<FieldReference> getFieldReferenceRewriter() {
        return this.fieldReferenceRewriter;
    }

    @Override // org.p017jf.dexlib2.rewriter.Rewriters
    public Rewriter<MethodReference> getMethodReferenceRewriter() {
        return this.methodReferenceRewriter;
    }

    @Override // org.p017jf.dexlib2.rewriter.Rewriters
    public Rewriter<Annotation> getAnnotationRewriter() {
        return this.annotationRewriter;
    }

    @Override // org.p017jf.dexlib2.rewriter.Rewriters
    public Rewriter<AnnotationElement> getAnnotationElementRewriter() {
        return this.annotationElementRewriter;
    }

    @Override // org.p017jf.dexlib2.rewriter.Rewriters
    public Rewriter<EncodedValue> getEncodedValueRewriter() {
        return this.encodedValueRewriter;
    }
}
