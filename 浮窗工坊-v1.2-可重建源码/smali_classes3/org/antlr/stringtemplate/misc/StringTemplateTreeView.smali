.class public Lorg/antlr/stringtemplate/misc/StringTemplateTreeView;
.super Ljavax/swing/JFrame;
.source "StringTemplateTreeView.java"


# static fields
.field static final HEIGHT:I = 0x12c

.field static final WIDTH:I = 0xc8


# direct methods
.method public constructor <init>(Ljava/lang/String;Lorg/antlr/stringtemplate/StringTemplate;)V
    .locals 1

    .line 56
    invoke-direct {p0, p1}, Ljavax/swing/JFrame;-><init>(Ljava/lang/String;)V

    .line 58
    new-instance p1, Lorg/antlr/stringtemplate/misc/JTreeStringTemplatePanel;

    new-instance v0, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel;

    invoke-direct {v0, p2}, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel;-><init>(Lorg/antlr/stringtemplate/StringTemplate;)V

    const/4 p2, 0x0

    invoke-direct {p1, v0, p2}, Lorg/antlr/stringtemplate/misc/JTreeStringTemplatePanel;-><init>(Ljavax/swing/tree/TreeModel;Ljavax/swing/event/TreeSelectionListener;)V

    .line 60
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/misc/StringTemplateTreeView;->getContentPane()Ljava/awt/Container;

    move-result-object p2

    .line 61
    const-string v0, "Center"

    invoke-virtual {p2, p1, v0}, Ljava/awt/Container;->add(Ljava/awt/Component;Ljava/lang/Object;)V

    .line 62
    new-instance p1, Lorg/antlr/stringtemplate/misc/StringTemplateTreeView$1;

    invoke-direct {p1, p0}, Lorg/antlr/stringtemplate/misc/StringTemplateTreeView$1;-><init>(Lorg/antlr/stringtemplate/misc/StringTemplateTreeView;)V

    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/misc/StringTemplateTreeView;->addWindowListener(Ljava/awt/event/WindowListener;)V

    const/16 p1, 0xc8

    const/16 p2, 0x12c

    .line 70
    invoke-virtual {p0, p1, p2}, Lorg/antlr/stringtemplate/misc/StringTemplateTreeView;->setSize(II)V

    return-void
.end method

.method public static main([Ljava/lang/String;)V
    .locals 3

    .line 74
    new-instance p0, Lorg/antlr/stringtemplate/StringTemplateGroup;

    const-string v0, "dummy"

    invoke-direct {p0, v0}, Lorg/antlr/stringtemplate/StringTemplateGroup;-><init>(Ljava/lang/String;)V

    .line 75
    const-string v0, "bold"

    const-string v1, "<b>$attr$</b>"

    invoke-virtual {p0, v0, v1}, Lorg/antlr/stringtemplate/StringTemplateGroup;->defineTemplate(Ljava/lang/String;Ljava/lang/String;)Lorg/antlr/stringtemplate/StringTemplate;

    move-result-object v0

    .line 76
    const-string v1, "banner"

    const-string v2, "the banner"

    invoke-virtual {p0, v1, v2}, Lorg/antlr/stringtemplate/StringTemplateGroup;->defineTemplate(Ljava/lang/String;Ljava/lang/String;)Lorg/antlr/stringtemplate/StringTemplate;

    .line 77
    new-instance v1, Lorg/antlr/stringtemplate/StringTemplate;

    const-string v2, "<html>\n$banner(a=b)$<p><b>$name$:$email$</b>$if(member)$<i>$fontTag$member</font></i>$endif$"

    invoke-direct {v1, p0, v2}, Lorg/antlr/stringtemplate/StringTemplate;-><init>(Lorg/antlr/stringtemplate/StringTemplateGroup;Ljava/lang/String;)V

    .line 84
    const-string p0, "Terence"

    const-string v2, "name"

    invoke-virtual {v1, v2, p0}, Lorg/antlr/stringtemplate/StringTemplate;->setAttribute(Ljava/lang/String;Ljava/lang/Object;)V

    .line 85
    const-string p0, "Tom"

    invoke-virtual {v1, v2, p0}, Lorg/antlr/stringtemplate/StringTemplate;->setAttribute(Ljava/lang/String;Ljava/lang/Object;)V

    .line 86
    const-string p0, "email"

    const-string v2, "parrt@cs.usfca.edu"

    invoke-virtual {v1, p0, v2}, Lorg/antlr/stringtemplate/StringTemplate;->setAttribute(Ljava/lang/String;Ljava/lang/Object;)V

    .line 87
    const-string p0, "templateAttr"

    invoke-virtual {v1, p0, v0}, Lorg/antlr/stringtemplate/StringTemplate;->setAttribute(Ljava/lang/String;Ljava/lang/Object;)V

    .line 88
    new-instance p0, Lorg/antlr/stringtemplate/misc/StringTemplateTreeView;

    const-string v0, "StringTemplate JTree Example"

    invoke-direct {p0, v0, v1}, Lorg/antlr/stringtemplate/misc/StringTemplateTreeView;-><init>(Ljava/lang/String;Lorg/antlr/stringtemplate/StringTemplate;)V

    const/4 v0, 0x1

    .line 90
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/misc/StringTemplateTreeView;->setVisible(Z)V

    return-void
.end method
