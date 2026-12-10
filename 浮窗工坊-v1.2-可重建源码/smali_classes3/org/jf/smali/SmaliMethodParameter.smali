.class public Lorg/jf/smali/SmaliMethodParameter;
.super Lorg/jf/dexlib2/base/BaseMethodParameter;
.source "SmaliMethodParameter.java"

# interfaces
.implements Lorg/jf/smali/WithRegister;


# static fields
.field public static final COMPARATOR:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "Lorg/jf/smali/WithRegister;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public annotations:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "+",
            "Lorg/jf/dexlib2/iface/Annotation;",
            ">;"
        }
    .end annotation
.end field

.field public name:Ljava/lang/String;

.field public final register:I

.field public final type:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 72
    new-instance v0, Lorg/jf/smali/SmaliMethodParameter$1;

    invoke-direct {v0}, Lorg/jf/smali/SmaliMethodParameter$1;-><init>()V

    sput-object v0, Lorg/jf/smali/SmaliMethodParameter;->COMPARATOR:Ljava/util/Comparator;

    return-void
.end method

.method public constructor <init>(ILjava/lang/String;)V
    .locals 0

    .line 51
    invoke-direct {p0}, Lorg/jf/dexlib2/base/BaseMethodParameter;-><init>()V

    .line 52
    iput p1, p0, Lorg/jf/smali/SmaliMethodParameter;->register:I

    .line 53
    iput-object p2, p0, Lorg/jf/smali/SmaliMethodParameter;->type:Ljava/lang/String;

    .line 54
    invoke-static {}, Lorg/jf/util/collection/EmptySet;->of()Lorg/jf/util/collection/EmptySet;

    move-result-object p1

    iput-object p1, p0, Lorg/jf/smali/SmaliMethodParameter;->annotations:Ljava/util/Set;

    return-void
.end method


# virtual methods
.method public getAnnotations()Ljava/util/Set;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "+",
            "Lorg/jf/dexlib2/iface/Annotation;",
            ">;"
        }
    .end annotation

    .line 64
    iget-object p0, p0, Lorg/jf/smali/SmaliMethodParameter;->annotations:Ljava/util/Set;

    return-object p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    .line 67
    iget-object p0, p0, Lorg/jf/smali/SmaliMethodParameter;->name:Ljava/lang/String;

    return-object p0
.end method

.method public getRegister()I
    .locals 0

    .line 58
    iget p0, p0, Lorg/jf/smali/SmaliMethodParameter;->register:I

    return p0
.end method

.method public getSignature()Ljava/lang/String;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public getType()Ljava/lang/String;
    .locals 0

    .line 61
    iget-object p0, p0, Lorg/jf/smali/SmaliMethodParameter;->type:Ljava/lang/String;

    return-object p0
.end method
