.class Lorg/antlr/stringtemplate/StringTemplateGroupInterface$TemplateDefinition;
.super Ljava/lang/Object;
.source "StringTemplateGroupInterface.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/antlr/stringtemplate/StringTemplateGroupInterface;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "TemplateDefinition"
.end annotation


# instance fields
.field public formalArgs:Ljava/util/LinkedHashMap;

.field public name:Ljava/lang/String;

.field public optional:Z


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/util/LinkedHashMap;Z)V
    .locals 0

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    iput-object p1, p0, Lorg/antlr/stringtemplate/StringTemplateGroupInterface$TemplateDefinition;->name:Ljava/lang/String;

    .line 53
    iput-object p2, p0, Lorg/antlr/stringtemplate/StringTemplateGroupInterface$TemplateDefinition;->formalArgs:Ljava/util/LinkedHashMap;

    .line 54
    iput-boolean p3, p0, Lorg/antlr/stringtemplate/StringTemplateGroupInterface$TemplateDefinition;->optional:Z

    return-void
.end method
