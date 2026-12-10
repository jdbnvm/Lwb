.class public Lorg/jf/baksmali/CommentProvider$CommentMap;
.super Lorg/jf/baksmali/CommentProvider;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jf/baksmali/CommentProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "CommentMap"
.end annotation


# instance fields
.field private final map:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Lorg/jf/baksmali/CommentProvider;-><init>()V

    iput-object p1, p0, Lorg/jf/baksmali/CommentProvider$CommentMap;->map:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public getComment(I)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lorg/jf/baksmali/CommentProvider$CommentMap;->map:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method
