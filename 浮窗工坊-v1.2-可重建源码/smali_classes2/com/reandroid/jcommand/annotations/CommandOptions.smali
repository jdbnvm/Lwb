.class public interface abstract annotation Lcom/reandroid/jcommand/annotations/CommandOptions;
.super Ljava/lang/Object;
.source "CommandOptions.java"

# interfaces
.implements Ljava/lang/annotation/Annotation;


# annotations
.annotation system Ldalvik/annotation/AnnotationDefault;
    value = .subannotation Lcom/reandroid/jcommand/annotations/CommandOptions;
        alternates = {}
        examples = {}
        notes = {}
        usage = ""
    .end subannotation
.end annotation

.annotation runtime Ljava/lang/annotation/Retention;
    value = .enum Ljava/lang/annotation/RetentionPolicy;->RUNTIME:Ljava/lang/annotation/RetentionPolicy;
.end annotation

.annotation runtime Ljava/lang/annotation/Target;
    value = {
        .enum Ljava/lang/annotation/ElementType;->TYPE:Ljava/lang/annotation/ElementType;
    }
.end annotation


# virtual methods
.method public abstract alternates()[Ljava/lang/String;
.end method

.method public abstract description()Ljava/lang/String;
.end method

.method public abstract examples()[Ljava/lang/String;
.end method

.method public abstract name()Ljava/lang/String;
.end method

.method public abstract notes()[Ljava/lang/String;
.end method

.method public abstract usage()Ljava/lang/String;
.end method
