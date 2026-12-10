.class public Lorg/antlr/stringtemplate/NoIndentWriter;
.super Lorg/antlr/stringtemplate/AutoIndentWriter;
.source "NoIndentWriter.java"


# direct methods
.method public constructor <init>(Ljava/io/Writer;)V
    .locals 0

    .line 36
    invoke-direct {p0, p1}, Lorg/antlr/stringtemplate/AutoIndentWriter;-><init>(Ljava/io/Writer;)V

    return-void
.end method


# virtual methods
.method public write(Ljava/lang/String;)I
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 40
    iget-object p0, p0, Lorg/antlr/stringtemplate/NoIndentWriter;->out:Ljava/io/Writer;

    invoke-virtual {p0, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 41
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p0

    return p0
.end method
