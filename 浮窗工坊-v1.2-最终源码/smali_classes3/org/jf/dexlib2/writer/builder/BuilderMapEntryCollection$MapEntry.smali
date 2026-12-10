.class Lorg/jf/dexlib2/writer/builder/BuilderMapEntryCollection$MapEntry;
.super Ljava/lang/Object;
.source "BuilderMapEntryCollection.java"

# interfaces
.implements Ljava/util/Map$Entry;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jf/dexlib2/writer/builder/BuilderMapEntryCollection;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MapEntry"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Map$Entry<",
        "TKey;",
        "Ljava/lang/Integer;",
        ">;"
    }
.end annotation


# instance fields
.field private key:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TKey;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lorg/jf/dexlib2/writer/builder/BuilderMapEntryCollection;


# direct methods
.method private constructor <init>(Lorg/jf/dexlib2/writer/builder/BuilderMapEntryCollection;)V
    .locals 0

    .line 48
    iput-object p1, p0, Lorg/jf/dexlib2/writer/builder/BuilderMapEntryCollection$MapEntry;->this$0:Lorg/jf/dexlib2/writer/builder/BuilderMapEntryCollection;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lorg/jf/dexlib2/writer/builder/BuilderMapEntryCollection;Lorg/jf/dexlib2/writer/builder/BuilderMapEntryCollection$1;)V
    .locals 0

    .line 48
    invoke-direct {p0, p1}, Lorg/jf/dexlib2/writer/builder/BuilderMapEntryCollection$MapEntry;-><init>(Lorg/jf/dexlib2/writer/builder/BuilderMapEntryCollection;)V

    return-void
.end method

.method static synthetic access$102(Lorg/jf/dexlib2/writer/builder/BuilderMapEntryCollection$MapEntry;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 48
    iput-object p1, p0, Lorg/jf/dexlib2/writer/builder/BuilderMapEntryCollection$MapEntry;->key:Ljava/lang/Object;

    return-object p1
.end method


# virtual methods
.method public getKey()Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TKey;"
        }
    .end annotation

    .line 52
    iget-object p0, p0, Lorg/jf/dexlib2/writer/builder/BuilderMapEntryCollection$MapEntry;->key:Ljava/lang/Object;

    return-object p0
.end method

.method public getValue()Ljava/lang/Integer;
    .locals 1

    .line 56
    iget-object v0, p0, Lorg/jf/dexlib2/writer/builder/BuilderMapEntryCollection$MapEntry;->this$0:Lorg/jf/dexlib2/writer/builder/BuilderMapEntryCollection;

    iget-object p0, p0, Lorg/jf/dexlib2/writer/builder/BuilderMapEntryCollection$MapEntry;->key:Ljava/lang/Object;

    invoke-virtual {v0, p0}, Lorg/jf/dexlib2/writer/builder/BuilderMapEntryCollection;->getValue(Ljava/lang/Object;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getValue()Ljava/lang/Object;
    .locals 0

    .line 48
    invoke-virtual {p0}, Lorg/jf/dexlib2/writer/builder/BuilderMapEntryCollection$MapEntry;->getValue()Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public setValue(Ljava/lang/Integer;)Ljava/lang/Integer;
    .locals 1

    .line 60
    iget-object v0, p0, Lorg/jf/dexlib2/writer/builder/BuilderMapEntryCollection$MapEntry;->this$0:Lorg/jf/dexlib2/writer/builder/BuilderMapEntryCollection;

    iget-object p0, p0, Lorg/jf/dexlib2/writer/builder/BuilderMapEntryCollection$MapEntry;->key:Ljava/lang/Object;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {v0, p0, p1}, Lorg/jf/dexlib2/writer/builder/BuilderMapEntryCollection;->setValue(Ljava/lang/Object;I)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic setValue(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 48
    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/builder/BuilderMapEntryCollection$MapEntry;->setValue(Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method
