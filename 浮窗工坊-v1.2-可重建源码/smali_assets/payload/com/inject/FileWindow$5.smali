.class Lcom/inject/FileWindow$5;
.super Ljava/lang/Object;
.source "FileWindow.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/inject/FileWindow;->build()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/inject/FileWindow;

.field final synthetic val$idx:I


# direct methods
.method constructor <init>(Lcom/inject/FileWindow;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 181
    iput-object p1, p0, Lcom/inject/FileWindow$5;->this$0:Lcom/inject/FileWindow;

    iput p2, p0, Lcom/inject/FileWindow$5;->val$idx:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 184
    iget-object p1, p0, Lcom/inject/FileWindow$5;->this$0:Lcom/inject/FileWindow;

    iget v0, p0, Lcom/inject/FileWindow$5;->val$idx:I

    invoke-static {p1, v0}, Lcom/inject/FileWindow;->access$502(Lcom/inject/FileWindow;I)I

    .line 185
    iget-object p1, p0, Lcom/inject/FileWindow$5;->this$0:Lcom/inject/FileWindow;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/inject/FileWindow;->access$602(Lcom/inject/FileWindow;Ljava/io/File;)Ljava/io/File;

    .line 186
    iget-object p1, p0, Lcom/inject/FileWindow$5;->this$0:Lcom/inject/FileWindow;

    invoke-static {p1}, Lcom/inject/FileWindow;->access$700(Lcom/inject/FileWindow;)V

    .line 187
    return-void
.end method
