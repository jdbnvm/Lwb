.class public abstract Lcom/reandroid/dex/dalvik/DalvikEnclosing;
.super Lcom/reandroid/dex/dalvik/DalvikAnnotation;
.source "DalvikEnclosing.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T::",
        "Lcom/reandroid/dex/key/Key;",
        ">",
        "Lcom/reandroid/dex/dalvik/DalvikAnnotation;"
    }
.end annotation


# direct methods
.method public constructor <init>(Lcom/reandroid/dex/program/AnnotatedProgram;Lcom/reandroid/dex/key/TypeKey;)V
    .locals 0

    .line 27
    invoke-direct {p0, p1, p2}, Lcom/reandroid/dex/dalvik/DalvikAnnotation;-><init>(Lcom/reandroid/dex/program/AnnotatedProgram;Lcom/reandroid/dex/key/TypeKey;)V

    return-void
.end method

.method public static of(Lcom/reandroid/dex/program/AnnotatedProgram;)Lcom/reandroid/dex/dalvik/DalvikEnclosing;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/program/AnnotatedProgram;",
            ")",
            "Lcom/reandroid/dex/dalvik/DalvikEnclosing<",
            "*>;"
        }
    .end annotation

    .line 55
    invoke-static {p0}, Lcom/reandroid/dex/dalvik/DalvikEnclosingClass;->of(Lcom/reandroid/dex/program/AnnotatedProgram;)Lcom/reandroid/dex/dalvik/DalvikEnclosingClass;

    move-result-object v0

    if-nez v0, :cond_0

    .line 57
    invoke-static {p0}, Lcom/reandroid/dex/dalvik/DalvikEnclosingMethod;->of(Lcom/reandroid/dex/program/AnnotatedProgram;)Lcom/reandroid/dex/dalvik/DalvikEnclosingMethod;

    move-result-object p0

    return-object p0

    :cond_0
    return-object v0
.end method


# virtual methods
.method public getEnclosing()Lcom/reandroid/dex/key/Key;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 31
    sget-object v0, Lcom/reandroid/dex/key/Key;->DALVIK_value:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/dalvik/DalvikEnclosing;->readValue(Ljava/lang/String;)Lcom/reandroid/dex/key/Key;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 32
    instance-of v0, p0, Lcom/reandroid/dex/key/NullValueKey;

    if-nez v0, :cond_0

    .line 35
    invoke-static {p0}, Lcom/reandroid/utils/ObjectsUtil;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/Key;

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getEnclosingClass()Lcom/reandroid/dex/key/TypeKey;
    .locals 0

    .line 42
    invoke-virtual {p0}, Lcom/reandroid/dex/dalvik/DalvikEnclosing;->getEnclosing()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 44
    invoke-interface {p0}, Lcom/reandroid/dex/key/Key;->getDeclaring()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public setEnclosing(Lcom/reandroid/dex/key/Key;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    if-nez p1, :cond_0

    .line 38
    sget-object p1, Lcom/reandroid/dex/key/NullValueKey;->INSTANCE:Lcom/reandroid/dex/key/NullValueKey;

    .line 39
    :cond_0
    sget-object v0, Lcom/reandroid/dex/key/Key;->DALVIK_value:Ljava/lang/String;

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/dex/dalvik/DalvikEnclosing;->writeValue(Ljava/lang/String;Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 51
    invoke-virtual {p0}, Lcom/reandroid/dex/dalvik/DalvikEnclosing;->getEnclosing()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
