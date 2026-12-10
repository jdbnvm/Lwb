.class public final Lorg/antlr/stringtemplate/StringTemplate$Aggregate;
.super Ljava/lang/Object;
.source "StringTemplate.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/antlr/stringtemplate/StringTemplate;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Aggregate"
.end annotation


# instance fields
.field protected properties:Ljava/util/HashMap;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 97
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 98
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lorg/antlr/stringtemplate/StringTemplate$Aggregate;->properties:Ljava/util/HashMap;

    return-void
.end method


# virtual methods
.method public get(Ljava/lang/String;)Ljava/lang/Object;
    .locals 0

    .line 106
    iget-object p0, p0, Lorg/antlr/stringtemplate/StringTemplate$Aggregate;->properties:Ljava/util/HashMap;

    invoke-virtual {p0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method protected put(Ljava/lang/String;Ljava/lang/Object;)V
    .locals 0

    .line 103
    iget-object p0, p0, Lorg/antlr/stringtemplate/StringTemplate$Aggregate;->properties:Ljava/util/HashMap;

    invoke-virtual {p0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 109
    iget-object p0, p0, Lorg/antlr/stringtemplate/StringTemplate$Aggregate;->properties:Ljava/util/HashMap;

    invoke-virtual {p0}, Ljava/util/HashMap;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
