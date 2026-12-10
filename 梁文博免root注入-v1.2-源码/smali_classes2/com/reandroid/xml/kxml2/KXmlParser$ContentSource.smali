.class Lcom/reandroid/xml/kxml2/KXmlParser$ContentSource;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/xml/kxml2/KXmlParser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "ContentSource"
.end annotation


# instance fields
.field private final buffer:[C

.field private final limit:I

.field private final next:Lcom/reandroid/xml/kxml2/KXmlParser$ContentSource;

.field private final position:I


# direct methods
.method constructor <init>(Lcom/reandroid/xml/kxml2/KXmlParser$ContentSource;[CII)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/reandroid/xml/kxml2/KXmlParser$ContentSource;->next:Lcom/reandroid/xml/kxml2/KXmlParser$ContentSource;

    iput-object p2, p0, Lcom/reandroid/xml/kxml2/KXmlParser$ContentSource;->buffer:[C

    iput p3, p0, Lcom/reandroid/xml/kxml2/KXmlParser$ContentSource;->position:I

    iput p4, p0, Lcom/reandroid/xml/kxml2/KXmlParser$ContentSource;->limit:I

    return-void
.end method

.method static synthetic access$000(Lcom/reandroid/xml/kxml2/KXmlParser$ContentSource;)[C
    .locals 0

    iget-object p0, p0, Lcom/reandroid/xml/kxml2/KXmlParser$ContentSource;->buffer:[C

    return-object p0
.end method

.method static synthetic access$100(Lcom/reandroid/xml/kxml2/KXmlParser$ContentSource;)I
    .locals 0

    iget p0, p0, Lcom/reandroid/xml/kxml2/KXmlParser$ContentSource;->position:I

    return p0
.end method

.method static synthetic access$200(Lcom/reandroid/xml/kxml2/KXmlParser$ContentSource;)I
    .locals 0

    iget p0, p0, Lcom/reandroid/xml/kxml2/KXmlParser$ContentSource;->limit:I

    return p0
.end method

.method static synthetic access$300(Lcom/reandroid/xml/kxml2/KXmlParser$ContentSource;)Lcom/reandroid/xml/kxml2/KXmlParser$ContentSource;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/xml/kxml2/KXmlParser$ContentSource;->next:Lcom/reandroid/xml/kxml2/KXmlParser$ContentSource;

    return-object p0
.end method
