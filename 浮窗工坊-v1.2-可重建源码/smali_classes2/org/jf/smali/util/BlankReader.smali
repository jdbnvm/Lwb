.class public Lorg/jf/smali/util/BlankReader;
.super Ljava/io/Reader;
.source "BlankReader.java"


# static fields
.field public static final INSTANCE:Lorg/jf/smali/util/BlankReader;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 39
    new-instance v0, Lorg/jf/smali/util/BlankReader;

    invoke-direct {v0}, Lorg/jf/smali/util/BlankReader;-><init>()V

    sput-object v0, Lorg/jf/smali/util/BlankReader;->INSTANCE:Lorg/jf/smali/util/BlankReader;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 38
    invoke-direct {p0}, Ljava/io/Reader;-><init>()V

    return-void
.end method


# virtual methods
.method public close()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    return-void
.end method

.method public read([CII)I
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 p0, -0x1

    return p0
.end method
