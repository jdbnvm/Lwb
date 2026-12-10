.class public interface abstract annotation Lcom/reandroid/jcommand/annotations/OtherOption;
.super Ljava/lang/Object;
.source "OtherOption.java"

# interfaces
.implements Ljava/lang/annotation/Annotation;


# annotations
.annotation system Ldalvik/annotation/AnnotationDefault;
    value = .subannotation Lcom/reandroid/jcommand/annotations/OtherOption;
        alternates = {}
    .end subannotation
.end annotation

.annotation runtime Ljava/lang/annotation/Retention;
    value = .enum Ljava/lang/annotation/RetentionPolicy;->RUNTIME:Ljava/lang/annotation/RetentionPolicy;
.end annotation

.annotation runtime Ljava/lang/annotation/Target;
    value = {
        .enum Ljava/lang/annotation/ElementType;->METHOD:Ljava/lang/annotation/ElementType;
    }
.end annotation


# virtual methods
.method public abstract alternates()[Ljava/lang/String;
.end method

.method public abstract description()Ljava/lang/String;
.end method

.method public abstract names()[Ljava/lang/String;
.end method
