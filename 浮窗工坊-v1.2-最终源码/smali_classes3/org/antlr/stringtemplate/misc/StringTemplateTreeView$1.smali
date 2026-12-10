.class Lorg/antlr/stringtemplate/misc/StringTemplateTreeView$1;
.super Ljava/awt/event/WindowAdapter;
.source "StringTemplateTreeView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/antlr/stringtemplate/misc/StringTemplateTreeView;-><init>(Ljava/lang/String;Lorg/antlr/stringtemplate/StringTemplate;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic this$0:Lorg/antlr/stringtemplate/misc/StringTemplateTreeView;


# direct methods
.method constructor <init>(Lorg/antlr/stringtemplate/misc/StringTemplateTreeView;)V
    .locals 0

    .line 62
    iput-object p1, p0, Lorg/antlr/stringtemplate/misc/StringTemplateTreeView$1;->this$0:Lorg/antlr/stringtemplate/misc/StringTemplateTreeView;

    invoke-direct {p0}, Ljava/awt/event/WindowAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public windowClosing(Ljava/awt/event/WindowEvent;)V
    .locals 0

    .line 64
    invoke-virtual {p1}, Ljava/awt/event/WindowEvent;->getSource()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/awt/Frame;

    const/4 p1, 0x0

    .line 65
    invoke-virtual {p0, p1}, Ljava/awt/Frame;->setVisible(Z)V

    .line 66
    invoke-virtual {p0}, Ljava/awt/Frame;->dispose()V

    return-void
.end method
