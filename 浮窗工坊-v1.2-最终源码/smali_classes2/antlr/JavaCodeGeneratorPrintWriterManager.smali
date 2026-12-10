.class public interface abstract Lantlr/JavaCodeGeneratorPrintWriterManager;
.super Ljava/lang/Object;
.source "JavaCodeGeneratorPrintWriterManager.java"


# virtual methods
.method public abstract endMapping()V
.end method

.method public abstract finishOutput()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract getSourceMaps()Ljava/util/Map;
.end method

.method public abstract setupOutput(Lantlr/Tool;Lantlr/Grammar;)Ljava/io/PrintWriter;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract setupOutput(Lantlr/Tool;Ljava/lang/String;)Ljava/io/PrintWriter;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract startMapping(I)V
.end method

.method public abstract startSingleSourceLineMapping(I)V
.end method
