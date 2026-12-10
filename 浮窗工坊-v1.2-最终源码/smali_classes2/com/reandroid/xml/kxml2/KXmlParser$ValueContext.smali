.class final enum Lcom/reandroid/xml/kxml2/KXmlParser$ValueContext;
.super Ljava/lang/Enum;
.source "KXmlParser.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/xml/kxml2/KXmlParser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4018
    name = "ValueContext"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/reandroid/xml/kxml2/KXmlParser$ValueContext;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/reandroid/xml/kxml2/KXmlParser$ValueContext;

.field public static final enum ATTRIBUTE:Lcom/reandroid/xml/kxml2/KXmlParser$ValueContext;

.field public static final enum ENTITY_DECLARATION:Lcom/reandroid/xml/kxml2/KXmlParser$ValueContext;

.field public static final enum TEXT:Lcom/reandroid/xml/kxml2/KXmlParser$ValueContext;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 1301
    new-instance v0, Lcom/reandroid/xml/kxml2/KXmlParser$ValueContext;

    const-string v1, "ATTRIBUTE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/reandroid/xml/kxml2/KXmlParser$ValueContext;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/reandroid/xml/kxml2/KXmlParser$ValueContext;->ATTRIBUTE:Lcom/reandroid/xml/kxml2/KXmlParser$ValueContext;

    .line 1302
    new-instance v1, Lcom/reandroid/xml/kxml2/KXmlParser$ValueContext;

    const-string v2, "TEXT"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Lcom/reandroid/xml/kxml2/KXmlParser$ValueContext;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/reandroid/xml/kxml2/KXmlParser$ValueContext;->TEXT:Lcom/reandroid/xml/kxml2/KXmlParser$ValueContext;

    .line 1303
    new-instance v2, Lcom/reandroid/xml/kxml2/KXmlParser$ValueContext;

    const-string v3, "ENTITY_DECLARATION"

    const/4 v4, 0x2

    invoke-direct {v2, v3, v4}, Lcom/reandroid/xml/kxml2/KXmlParser$ValueContext;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lcom/reandroid/xml/kxml2/KXmlParser$ValueContext;->ENTITY_DECLARATION:Lcom/reandroid/xml/kxml2/KXmlParser$ValueContext;

    .line 1300
    filled-new-array {v0, v1, v2}, [Lcom/reandroid/xml/kxml2/KXmlParser$ValueContext;

    move-result-object v0

    sput-object v0, Lcom/reandroid/xml/kxml2/KXmlParser$ValueContext;->$VALUES:[Lcom/reandroid/xml/kxml2/KXmlParser$ValueContext;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1300
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/reandroid/xml/kxml2/KXmlParser$ValueContext;
    .locals 1

    .line 1300
    const-class v0, Lcom/reandroid/xml/kxml2/KXmlParser$ValueContext;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/reandroid/xml/kxml2/KXmlParser$ValueContext;

    return-object p0
.end method

.method public static values()[Lcom/reandroid/xml/kxml2/KXmlParser$ValueContext;
    .locals 1

    .line 1300
    sget-object v0, Lcom/reandroid/xml/kxml2/KXmlParser$ValueContext;->$VALUES:[Lcom/reandroid/xml/kxml2/KXmlParser$ValueContext;

    invoke-virtual {v0}, [Lcom/reandroid/xml/kxml2/KXmlParser$ValueContext;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/reandroid/xml/kxml2/KXmlParser$ValueContext;

    return-object v0
.end method
