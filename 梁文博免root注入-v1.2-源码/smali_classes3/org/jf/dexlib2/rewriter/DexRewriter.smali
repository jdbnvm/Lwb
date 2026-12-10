.class public Lorg/jf/dexlib2/rewriter/DexRewriter;
.super Ljava/lang/Object;

# interfaces
.implements Lorg/jf/dexlib2/rewriter/Rewriters;


# instance fields
.field private final annotationElementRewriter:Lorg/jf/dexlib2/rewriter/Rewriter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/jf/dexlib2/rewriter/Rewriter<",
            "Lorg/jf/dexlib2/iface/AnnotationElement;",
            ">;"
        }
    .end annotation
.end field

.field private final annotationRewriter:Lorg/jf/dexlib2/rewriter/Rewriter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/jf/dexlib2/rewriter/Rewriter<",
            "Lorg/jf/dexlib2/iface/Annotation;",
            ">;"
        }
    .end annotation
.end field

.field private final classDefRewriter:Lorg/jf/dexlib2/rewriter/Rewriter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/jf/dexlib2/rewriter/Rewriter<",
            "Lorg/jf/dexlib2/iface/ClassDef;",
            ">;"
        }
    .end annotation
.end field

.field private final debugItemRewriter:Lorg/jf/dexlib2/rewriter/Rewriter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/jf/dexlib2/rewriter/Rewriter<",
            "Lorg/jf/dexlib2/iface/debug/DebugItem;",
            ">;"
        }
    .end annotation
.end field

.field private final dexFileRewriter:Lorg/jf/dexlib2/rewriter/Rewriter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/jf/dexlib2/rewriter/Rewriter<",
            "Lorg/jf/dexlib2/iface/DexFile;",
            ">;"
        }
    .end annotation
.end field

.field private final encodedValueRewriter:Lorg/jf/dexlib2/rewriter/Rewriter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/jf/dexlib2/rewriter/Rewriter<",
            "Lorg/jf/dexlib2/iface/value/EncodedValue;",
            ">;"
        }
    .end annotation
.end field

.field private final exceptionHandlerRewriter:Lorg/jf/dexlib2/rewriter/Rewriter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/jf/dexlib2/rewriter/Rewriter<",
            "Lorg/jf/dexlib2/iface/ExceptionHandler;",
            ">;"
        }
    .end annotation
.end field

.field private final fieldReferenceRewriter:Lorg/jf/dexlib2/rewriter/Rewriter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/jf/dexlib2/rewriter/Rewriter<",
            "Lorg/jf/dexlib2/iface/reference/FieldReference;",
            ">;"
        }
    .end annotation
.end field

.field private final fieldRewriter:Lorg/jf/dexlib2/rewriter/Rewriter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/jf/dexlib2/rewriter/Rewriter<",
            "Lorg/jf/dexlib2/iface/Field;",
            ">;"
        }
    .end annotation
.end field

.field private final instructionRewriter:Lorg/jf/dexlib2/rewriter/Rewriter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/jf/dexlib2/rewriter/Rewriter<",
            "Lorg/jf/dexlib2/iface/instruction/Instruction;",
            ">;"
        }
    .end annotation
.end field

.field private final methodImplementationRewriter:Lorg/jf/dexlib2/rewriter/Rewriter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/jf/dexlib2/rewriter/Rewriter<",
            "Lorg/jf/dexlib2/iface/MethodImplementation;",
            ">;"
        }
    .end annotation
.end field

.field private final methodParameterRewriter:Lorg/jf/dexlib2/rewriter/Rewriter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/jf/dexlib2/rewriter/Rewriter<",
            "Lorg/jf/dexlib2/iface/MethodParameter;",
            ">;"
        }
    .end annotation
.end field

.field private final methodReferenceRewriter:Lorg/jf/dexlib2/rewriter/Rewriter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/jf/dexlib2/rewriter/Rewriter<",
            "Lorg/jf/dexlib2/iface/reference/MethodReference;",
            ">;"
        }
    .end annotation
.end field

.field private final methodRewriter:Lorg/jf/dexlib2/rewriter/Rewriter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/jf/dexlib2/rewriter/Rewriter<",
            "Lorg/jf/dexlib2/iface/Method;",
            ">;"
        }
    .end annotation
.end field

.field private final tryBlockRewriter:Lorg/jf/dexlib2/rewriter/Rewriter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/jf/dexlib2/rewriter/Rewriter<",
            "Lorg/jf/dexlib2/iface/TryBlock<",
            "+",
            "Lorg/jf/dexlib2/iface/ExceptionHandler;",
            ">;>;"
        }
    .end annotation
.end field

.field private final typeRewriter:Lorg/jf/dexlib2/rewriter/Rewriter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/jf/dexlib2/rewriter/Rewriter<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lorg/jf/dexlib2/rewriter/RewriterModule;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1, p0}, Lorg/jf/dexlib2/rewriter/RewriterModule;->getDexFileRewriter(Lorg/jf/dexlib2/rewriter/Rewriters;)Lorg/jf/dexlib2/rewriter/Rewriter;

    move-result-object v0

    iput-object v0, p0, Lorg/jf/dexlib2/rewriter/DexRewriter;->dexFileRewriter:Lorg/jf/dexlib2/rewriter/Rewriter;

    invoke-virtual {p1, p0}, Lorg/jf/dexlib2/rewriter/RewriterModule;->getClassDefRewriter(Lorg/jf/dexlib2/rewriter/Rewriters;)Lorg/jf/dexlib2/rewriter/Rewriter;

    move-result-object v0

    iput-object v0, p0, Lorg/jf/dexlib2/rewriter/DexRewriter;->classDefRewriter:Lorg/jf/dexlib2/rewriter/Rewriter;

    invoke-virtual {p1, p0}, Lorg/jf/dexlib2/rewriter/RewriterModule;->getFieldRewriter(Lorg/jf/dexlib2/rewriter/Rewriters;)Lorg/jf/dexlib2/rewriter/Rewriter;

    move-result-object v0

    iput-object v0, p0, Lorg/jf/dexlib2/rewriter/DexRewriter;->fieldRewriter:Lorg/jf/dexlib2/rewriter/Rewriter;

    invoke-virtual {p1, p0}, Lorg/jf/dexlib2/rewriter/RewriterModule;->getMethodRewriter(Lorg/jf/dexlib2/rewriter/Rewriters;)Lorg/jf/dexlib2/rewriter/Rewriter;

    move-result-object v0

    iput-object v0, p0, Lorg/jf/dexlib2/rewriter/DexRewriter;->methodRewriter:Lorg/jf/dexlib2/rewriter/Rewriter;

    invoke-virtual {p1, p0}, Lorg/jf/dexlib2/rewriter/RewriterModule;->getMethodParameterRewriter(Lorg/jf/dexlib2/rewriter/Rewriters;)Lorg/jf/dexlib2/rewriter/Rewriter;

    move-result-object v0

    iput-object v0, p0, Lorg/jf/dexlib2/rewriter/DexRewriter;->methodParameterRewriter:Lorg/jf/dexlib2/rewriter/Rewriter;

    invoke-virtual {p1, p0}, Lorg/jf/dexlib2/rewriter/RewriterModule;->getMethodImplementationRewriter(Lorg/jf/dexlib2/rewriter/Rewriters;)Lorg/jf/dexlib2/rewriter/Rewriter;

    move-result-object v0

    iput-object v0, p0, Lorg/jf/dexlib2/rewriter/DexRewriter;->methodImplementationRewriter:Lorg/jf/dexlib2/rewriter/Rewriter;

    invoke-virtual {p1, p0}, Lorg/jf/dexlib2/rewriter/RewriterModule;->getInstructionRewriter(Lorg/jf/dexlib2/rewriter/Rewriters;)Lorg/jf/dexlib2/rewriter/Rewriter;

    move-result-object v0

    iput-object v0, p0, Lorg/jf/dexlib2/rewriter/DexRewriter;->instructionRewriter:Lorg/jf/dexlib2/rewriter/Rewriter;

    invoke-virtual {p1, p0}, Lorg/jf/dexlib2/rewriter/RewriterModule;->getTryBlockRewriter(Lorg/jf/dexlib2/rewriter/Rewriters;)Lorg/jf/dexlib2/rewriter/Rewriter;

    move-result-object v0

    iput-object v0, p0, Lorg/jf/dexlib2/rewriter/DexRewriter;->tryBlockRewriter:Lorg/jf/dexlib2/rewriter/Rewriter;

    invoke-virtual {p1, p0}, Lorg/jf/dexlib2/rewriter/RewriterModule;->getExceptionHandlerRewriter(Lorg/jf/dexlib2/rewriter/Rewriters;)Lorg/jf/dexlib2/rewriter/Rewriter;

    move-result-object v0

    iput-object v0, p0, Lorg/jf/dexlib2/rewriter/DexRewriter;->exceptionHandlerRewriter:Lorg/jf/dexlib2/rewriter/Rewriter;

    invoke-virtual {p1, p0}, Lorg/jf/dexlib2/rewriter/RewriterModule;->getDebugItemRewriter(Lorg/jf/dexlib2/rewriter/Rewriters;)Lorg/jf/dexlib2/rewriter/Rewriter;

    move-result-object v0

    iput-object v0, p0, Lorg/jf/dexlib2/rewriter/DexRewriter;->debugItemRewriter:Lorg/jf/dexlib2/rewriter/Rewriter;

    invoke-virtual {p1, p0}, Lorg/jf/dexlib2/rewriter/RewriterModule;->getTypeRewriter(Lorg/jf/dexlib2/rewriter/Rewriters;)Lorg/jf/dexlib2/rewriter/Rewriter;

    move-result-object v0

    iput-object v0, p0, Lorg/jf/dexlib2/rewriter/DexRewriter;->typeRewriter:Lorg/jf/dexlib2/rewriter/Rewriter;

    invoke-virtual {p1, p0}, Lorg/jf/dexlib2/rewriter/RewriterModule;->getFieldReferenceRewriter(Lorg/jf/dexlib2/rewriter/Rewriters;)Lorg/jf/dexlib2/rewriter/Rewriter;

    move-result-object v0

    iput-object v0, p0, Lorg/jf/dexlib2/rewriter/DexRewriter;->fieldReferenceRewriter:Lorg/jf/dexlib2/rewriter/Rewriter;

    invoke-virtual {p1, p0}, Lorg/jf/dexlib2/rewriter/RewriterModule;->getMethodReferenceRewriter(Lorg/jf/dexlib2/rewriter/Rewriters;)Lorg/jf/dexlib2/rewriter/Rewriter;

    move-result-object v0

    iput-object v0, p0, Lorg/jf/dexlib2/rewriter/DexRewriter;->methodReferenceRewriter:Lorg/jf/dexlib2/rewriter/Rewriter;

    invoke-virtual {p1, p0}, Lorg/jf/dexlib2/rewriter/RewriterModule;->getAnnotationRewriter(Lorg/jf/dexlib2/rewriter/Rewriters;)Lorg/jf/dexlib2/rewriter/Rewriter;

    move-result-object v0

    iput-object v0, p0, Lorg/jf/dexlib2/rewriter/DexRewriter;->annotationRewriter:Lorg/jf/dexlib2/rewriter/Rewriter;

    invoke-virtual {p1, p0}, Lorg/jf/dexlib2/rewriter/RewriterModule;->getAnnotationElementRewriter(Lorg/jf/dexlib2/rewriter/Rewriters;)Lorg/jf/dexlib2/rewriter/Rewriter;

    move-result-object v0

    iput-object v0, p0, Lorg/jf/dexlib2/rewriter/DexRewriter;->annotationElementRewriter:Lorg/jf/dexlib2/rewriter/Rewriter;

    invoke-virtual {p1, p0}, Lorg/jf/dexlib2/rewriter/RewriterModule;->getEncodedValueRewriter(Lorg/jf/dexlib2/rewriter/Rewriters;)Lorg/jf/dexlib2/rewriter/Rewriter;

    move-result-object p1

    iput-object p1, p0, Lorg/jf/dexlib2/rewriter/DexRewriter;->encodedValueRewriter:Lorg/jf/dexlib2/rewriter/Rewriter;

    return-void
.end method


# virtual methods
.method public getAnnotationElementRewriter()Lorg/jf/dexlib2/rewriter/Rewriter;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/jf/dexlib2/rewriter/Rewriter<",
            "Lorg/jf/dexlib2/iface/AnnotationElement;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lorg/jf/dexlib2/rewriter/DexRewriter;->annotationElementRewriter:Lorg/jf/dexlib2/rewriter/Rewriter;

    return-object p0
.end method

.method public getAnnotationRewriter()Lorg/jf/dexlib2/rewriter/Rewriter;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/jf/dexlib2/rewriter/Rewriter<",
            "Lorg/jf/dexlib2/iface/Annotation;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lorg/jf/dexlib2/rewriter/DexRewriter;->annotationRewriter:Lorg/jf/dexlib2/rewriter/Rewriter;

    return-object p0
.end method

.method public getClassDefRewriter()Lorg/jf/dexlib2/rewriter/Rewriter;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/jf/dexlib2/rewriter/Rewriter<",
            "Lorg/jf/dexlib2/iface/ClassDef;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lorg/jf/dexlib2/rewriter/DexRewriter;->classDefRewriter:Lorg/jf/dexlib2/rewriter/Rewriter;

    return-object p0
.end method

.method public getDebugItemRewriter()Lorg/jf/dexlib2/rewriter/Rewriter;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/jf/dexlib2/rewriter/Rewriter<",
            "Lorg/jf/dexlib2/iface/debug/DebugItem;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lorg/jf/dexlib2/rewriter/DexRewriter;->debugItemRewriter:Lorg/jf/dexlib2/rewriter/Rewriter;

    return-object p0
.end method

.method public getDexFileRewriter()Lorg/jf/dexlib2/rewriter/Rewriter;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/jf/dexlib2/rewriter/Rewriter<",
            "Lorg/jf/dexlib2/iface/DexFile;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lorg/jf/dexlib2/rewriter/DexRewriter;->dexFileRewriter:Lorg/jf/dexlib2/rewriter/Rewriter;

    return-object p0
.end method

.method public getEncodedValueRewriter()Lorg/jf/dexlib2/rewriter/Rewriter;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/jf/dexlib2/rewriter/Rewriter<",
            "Lorg/jf/dexlib2/iface/value/EncodedValue;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lorg/jf/dexlib2/rewriter/DexRewriter;->encodedValueRewriter:Lorg/jf/dexlib2/rewriter/Rewriter;

    return-object p0
.end method

.method public getExceptionHandlerRewriter()Lorg/jf/dexlib2/rewriter/Rewriter;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/jf/dexlib2/rewriter/Rewriter<",
            "Lorg/jf/dexlib2/iface/ExceptionHandler;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lorg/jf/dexlib2/rewriter/DexRewriter;->exceptionHandlerRewriter:Lorg/jf/dexlib2/rewriter/Rewriter;

    return-object p0
.end method

.method public getFieldReferenceRewriter()Lorg/jf/dexlib2/rewriter/Rewriter;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/jf/dexlib2/rewriter/Rewriter<",
            "Lorg/jf/dexlib2/iface/reference/FieldReference;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lorg/jf/dexlib2/rewriter/DexRewriter;->fieldReferenceRewriter:Lorg/jf/dexlib2/rewriter/Rewriter;

    return-object p0
.end method

.method public getFieldRewriter()Lorg/jf/dexlib2/rewriter/Rewriter;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/jf/dexlib2/rewriter/Rewriter<",
            "Lorg/jf/dexlib2/iface/Field;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lorg/jf/dexlib2/rewriter/DexRewriter;->fieldRewriter:Lorg/jf/dexlib2/rewriter/Rewriter;

    return-object p0
.end method

.method public getInstructionRewriter()Lorg/jf/dexlib2/rewriter/Rewriter;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/jf/dexlib2/rewriter/Rewriter<",
            "Lorg/jf/dexlib2/iface/instruction/Instruction;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lorg/jf/dexlib2/rewriter/DexRewriter;->instructionRewriter:Lorg/jf/dexlib2/rewriter/Rewriter;

    return-object p0
.end method

.method public getMethodImplementationRewriter()Lorg/jf/dexlib2/rewriter/Rewriter;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/jf/dexlib2/rewriter/Rewriter<",
            "Lorg/jf/dexlib2/iface/MethodImplementation;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lorg/jf/dexlib2/rewriter/DexRewriter;->methodImplementationRewriter:Lorg/jf/dexlib2/rewriter/Rewriter;

    return-object p0
.end method

.method public getMethodParameterRewriter()Lorg/jf/dexlib2/rewriter/Rewriter;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/jf/dexlib2/rewriter/Rewriter<",
            "Lorg/jf/dexlib2/iface/MethodParameter;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lorg/jf/dexlib2/rewriter/DexRewriter;->methodParameterRewriter:Lorg/jf/dexlib2/rewriter/Rewriter;

    return-object p0
.end method

.method public getMethodReferenceRewriter()Lorg/jf/dexlib2/rewriter/Rewriter;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/jf/dexlib2/rewriter/Rewriter<",
            "Lorg/jf/dexlib2/iface/reference/MethodReference;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lorg/jf/dexlib2/rewriter/DexRewriter;->methodReferenceRewriter:Lorg/jf/dexlib2/rewriter/Rewriter;

    return-object p0
.end method

.method public getMethodRewriter()Lorg/jf/dexlib2/rewriter/Rewriter;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/jf/dexlib2/rewriter/Rewriter<",
            "Lorg/jf/dexlib2/iface/Method;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lorg/jf/dexlib2/rewriter/DexRewriter;->methodRewriter:Lorg/jf/dexlib2/rewriter/Rewriter;

    return-object p0
.end method

.method public getTryBlockRewriter()Lorg/jf/dexlib2/rewriter/Rewriter;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/jf/dexlib2/rewriter/Rewriter<",
            "Lorg/jf/dexlib2/iface/TryBlock<",
            "+",
            "Lorg/jf/dexlib2/iface/ExceptionHandler;",
            ">;>;"
        }
    .end annotation

    iget-object p0, p0, Lorg/jf/dexlib2/rewriter/DexRewriter;->tryBlockRewriter:Lorg/jf/dexlib2/rewriter/Rewriter;

    return-object p0
.end method

.method public getTypeRewriter()Lorg/jf/dexlib2/rewriter/Rewriter;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/jf/dexlib2/rewriter/Rewriter<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lorg/jf/dexlib2/rewriter/DexRewriter;->typeRewriter:Lorg/jf/dexlib2/rewriter/Rewriter;

    return-object p0
.end method
