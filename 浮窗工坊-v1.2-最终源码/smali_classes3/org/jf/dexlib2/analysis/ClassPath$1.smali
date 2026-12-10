.class Lorg/jf/dexlib2/analysis/ClassPath$1;
.super Ljava/util/HashMap;
.source "ClassPath.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jf/dexlib2/analysis/ClassPath;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/HashMap<",
        "Ljava/lang/String;",
        "Lorg/jf/dexlib2/analysis/TypeProto;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lorg/jf/dexlib2/analysis/ClassPath;


# direct methods
.method constructor <init>(Lorg/jf/dexlib2/analysis/ClassPath;)V
    .locals 0

    .line 134
    iput-object p1, p0, Lorg/jf/dexlib2/analysis/ClassPath$1;->this$0:Lorg/jf/dexlib2/analysis/ClassPath;

    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    return-void
.end method

.method private loadProto(Ljava/lang/String;)Lorg/jf/dexlib2/analysis/TypeProto;
    .locals 2

    const/4 v0, 0x0

    .line 146
    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x5b

    if-ne v0, v1, :cond_0

    .line 147
    new-instance v0, Lorg/jf/dexlib2/analysis/ArrayProto;

    iget-object p0, p0, Lorg/jf/dexlib2/analysis/ClassPath$1;->this$0:Lorg/jf/dexlib2/analysis/ClassPath;

    invoke-direct {v0, p0, p1}, Lorg/jf/dexlib2/analysis/ArrayProto;-><init>(Lorg/jf/dexlib2/analysis/ClassPath;Ljava/lang/String;)V

    return-object v0

    .line 149
    :cond_0
    new-instance v0, Lorg/jf/dexlib2/analysis/ClassProto;

    iget-object p0, p0, Lorg/jf/dexlib2/analysis/ClassPath$1;->this$0:Lorg/jf/dexlib2/analysis/ClassPath;

    invoke-direct {v0, p0, p1}, Lorg/jf/dexlib2/analysis/ClassProto;-><init>(Lorg/jf/dexlib2/analysis/ClassPath;Ljava/lang/String;)V

    return-object v0
.end method


# virtual methods
.method public bridge synthetic get(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 134
    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/analysis/ClassPath$1;->get(Ljava/lang/Object;)Lorg/jf/dexlib2/analysis/TypeProto;

    move-result-object p0

    return-object p0
.end method

.method public get(Ljava/lang/Object;)Lorg/jf/dexlib2/analysis/TypeProto;
    .locals 1

    .line 137
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 138
    invoke-super {p0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jf/dexlib2/analysis/TypeProto;

    if-nez v0, :cond_0

    .line 140
    invoke-direct {p0, p1}, Lorg/jf/dexlib2/analysis/ClassPath$1;->loadProto(Ljava/lang/String;)Lorg/jf/dexlib2/analysis/TypeProto;

    move-result-object v0

    .line 141
    invoke-super {p0, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-object v0
.end method
