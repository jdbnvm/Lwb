.class Lcom/reandroid/dex/smali/model/SmaliAnnotationSet$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/reandroid/dex/program/AnnotatedProgram;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;->asAnnotatedProgram()Lcom/reandroid/dex/program/AnnotatedProgram;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;

.field final synthetic val$smaliAnnotationSet:Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;


# direct methods
.method constructor <init>(Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;)V
    .locals 0

    iput-object p1, p0, Lcom/reandroid/dex/smali/model/SmaliAnnotationSet$1;->this$0:Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;

    iput-object p2, p0, Lcom/reandroid/dex/smali/model/SmaliAnnotationSet$1;->val$smaliAnnotationSet:Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public clearAnnotations()V
    .locals 0

    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliAnnotationSet$1;->val$smaliAnnotationSet:Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;->clear()V

    return-void
.end method

.method public getAnnotation()Lcom/reandroid/dex/key/AnnotationSetKey;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliAnnotationSet$1;->val$smaliAnnotationSet:Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;->getKey()Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object p0

    return-object p0
.end method

.method public hasAnnotation(Lcom/reandroid/dex/key/TypeKey;)Z
    .locals 0

    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliAnnotationSet$1;->val$smaliAnnotationSet:Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;->hasAnnotation(Lcom/reandroid/dex/key/TypeKey;)Z

    move-result p0

    return p0
.end method

.method public setAnnotation(Lcom/reandroid/dex/key/AnnotationSetKey;)V
    .locals 0

    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliAnnotationSet$1;->val$smaliAnnotationSet:Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;->setKey(Lcom/reandroid/dex/key/Key;)V

    return-void
.end method
