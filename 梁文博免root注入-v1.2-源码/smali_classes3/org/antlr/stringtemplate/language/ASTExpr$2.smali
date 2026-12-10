.class final Lorg/antlr/stringtemplate/language/ASTExpr$2;
.super Ljava/util/HashSet;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/antlr/stringtemplate/language/ASTExpr;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/util/HashSet;-><init>()V

    const-string v0, "anchor"

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/ASTExpr$2;->add(Ljava/lang/Object;)Z

    const-string v0, "format"

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/ASTExpr$2;->add(Ljava/lang/Object;)Z

    const-string v0, "null"

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/ASTExpr$2;->add(Ljava/lang/Object;)Z

    const-string v0, "separator"

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/ASTExpr$2;->add(Ljava/lang/Object;)Z

    const-string v0, "wrap"

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/ASTExpr$2;->add(Ljava/lang/Object;)Z

    return-void
.end method
