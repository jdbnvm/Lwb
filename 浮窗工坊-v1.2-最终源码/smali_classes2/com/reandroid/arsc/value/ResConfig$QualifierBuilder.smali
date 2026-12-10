.class Lcom/reandroid/arsc/value/ResConfig$QualifierBuilder;
.super Ljava/lang/Object;
.source "ResConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/arsc/value/ResConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "QualifierBuilder"
.end annotation


# instance fields
.field private mBuilder:Ljava/lang/StringBuilder;

.field private final mConfig:Lcom/reandroid/arsc/value/ResConfig;

.field private mNumberingSystem:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/reandroid/arsc/value/ResConfig;)V
    .locals 0

    .line 1307
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1308
    iput-object p1, p0, Lcom/reandroid/arsc/value/ResConfig$QualifierBuilder;->mConfig:Lcom/reandroid/arsc/value/ResConfig;

    return-void
.end method

.method private appendDp(Ljava/lang/String;I)V
    .locals 1

    if-nez p2, :cond_0

    return-void

    .line 1433
    :cond_0
    iget-object p0, p0, Lcom/reandroid/arsc/value/ResConfig$QualifierBuilder;->mBuilder:Ljava/lang/StringBuilder;

    const/16 v0, 0x2d

    .line 1434
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    if-eqz p1, :cond_1

    .line 1436
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1438
    :cond_1
    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1439
    const-string p1, "dp"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-void
.end method

.method private appendFlag(Lcom/reandroid/arsc/value/ResConfig$Flag;)V
    .locals 1

    if-nez p1, :cond_0

    return-void

    .line 1427
    :cond_0
    iget-object p0, p0, Lcom/reandroid/arsc/value/ResConfig$QualifierBuilder;->mBuilder:Ljava/lang/StringBuilder;

    const/16 v0, 0x2d

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/arsc/value/ResConfig$Flag;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-void
.end method

.method private appendLanguageAndRegion()V
    .locals 7

    .line 1367
    iget-object v0, p0, Lcom/reandroid/arsc/value/ResConfig$QualifierBuilder;->mConfig:Lcom/reandroid/arsc/value/ResConfig;

    .line 1368
    invoke-virtual {v0}, Lcom/reandroid/arsc/value/ResConfig;->getLanguage()Ljava/lang/String;

    move-result-object v1

    .line 1369
    invoke-virtual {v0}, Lcom/reandroid/arsc/value/ResConfig;->getRegion()Ljava/lang/String;

    move-result-object v2

    .line 1370
    invoke-virtual {v0}, Lcom/reandroid/arsc/value/ResConfig;->getLocaleScript()Ljava/lang/String;

    move-result-object v3

    .line 1371
    invoke-virtual {v0}, Lcom/reandroid/arsc/value/ResConfig;->getLocaleVariant()Ljava/lang/String;

    move-result-object v0

    if-nez v1, :cond_0

    if-eqz v2, :cond_7

    .line 1375
    :cond_0
    iget-object p0, p0, Lcom/reandroid/arsc/value/ResConfig$QualifierBuilder;->mBuilder:Ljava/lang/StringBuilder;

    const/16 v4, 0x2d

    if-nez v3, :cond_1

    if-nez v0, :cond_1

    if-eqz v2, :cond_2

    .line 1377
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v6, 0x3

    if-ne v5, v6, :cond_2

    .line 1378
    :cond_1
    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/16 v4, 0x62

    .line 1379
    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/16 v4, 0x2b

    :cond_2
    if-eqz v1, :cond_3

    .line 1385
    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1386
    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_3
    if-eqz v2, :cond_5

    .line 1389
    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1390
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v5, 0x2

    if-ne v1, v5, :cond_4

    const/16 v1, 0x72

    .line 1391
    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1393
    :cond_4
    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_5
    if-eqz v3, :cond_6

    .line 1396
    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1397
    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_6
    if-eqz v0, :cond_7

    .line 1400
    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1401
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_7
    return-void
.end method

.method private appendLocaleNumberingSystem()V
    .locals 2

    .line 1405
    iget-object v0, p0, Lcom/reandroid/arsc/value/ResConfig$QualifierBuilder;->mNumberingSystem:Ljava/lang/String;

    if-nez v0, :cond_0

    return-void

    .line 1409
    :cond_0
    iget-object p0, p0, Lcom/reandroid/arsc/value/ResConfig$QualifierBuilder;->mBuilder:Ljava/lang/StringBuilder;

    .line 1410
    const-string v1, "-u+nu+"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1411
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-void
.end method

.method private appendPrefixedNumber(Ljava/lang/String;I)V
    .locals 1

    if-nez p2, :cond_0

    return-void

    .line 1445
    :cond_0
    iget-object p0, p0, Lcom/reandroid/arsc/value/ResConfig$QualifierBuilder;->mBuilder:Ljava/lang/StringBuilder;

    const/16 v0, 0x2d

    .line 1446
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1447
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1448
    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    return-void
.end method

.method private appendScreenWidthHeight()V
    .locals 3

    .line 1358
    iget-object v0, p0, Lcom/reandroid/arsc/value/ResConfig$QualifierBuilder;->mConfig:Lcom/reandroid/arsc/value/ResConfig;

    .line 1359
    invoke-virtual {v0}, Lcom/reandroid/arsc/value/ResConfig;->getScreenWidth()I

    move-result v1

    .line 1360
    invoke-virtual {v0}, Lcom/reandroid/arsc/value/ResConfig;->getScreenHeight()I

    move-result v0

    if-nez v1, :cond_0

    if-nez v0, :cond_0

    return-void

    .line 1364
    :cond_0
    iget-object p0, p0, Lcom/reandroid/arsc/value/ResConfig$QualifierBuilder;->mBuilder:Ljava/lang/StringBuilder;

    const/16 v2, 0x2d

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const/16 v1, 0x78

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    return-void
.end method

.method private appendUnknownBytes()V
    .locals 2

    .line 1414
    iget-object v0, p0, Lcom/reandroid/arsc/value/ResConfig$QualifierBuilder;->mConfig:Lcom/reandroid/arsc/value/ResConfig;

    invoke-virtual {v0}, Lcom/reandroid/arsc/value/ResConfig;->getUnknownHexBytes()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 1418
    :cond_0
    iget-object p0, p0, Lcom/reandroid/arsc/value/ResConfig$QualifierBuilder;->mBuilder:Ljava/lang/StringBuilder;

    const/16 v1, 0x2d

    .line 1419
    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1420
    const-string v1, "unknown_bytes"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1421
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-void
.end method


# virtual methods
.method public build()Ljava/lang/String;
    .locals 3

    .line 1311
    iget-object v0, p0, Lcom/reandroid/arsc/value/ResConfig$QualifierBuilder;->mConfig:Lcom/reandroid/arsc/value/ResConfig;

    .line 1312
    invoke-virtual {v0}, Lcom/reandroid/arsc/value/ResConfig;->isDefault()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1313
    const-string p0, ""

    return-object p0

    .line 1315
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v1, p0, Lcom/reandroid/arsc/value/ResConfig$QualifierBuilder;->mBuilder:Ljava/lang/StringBuilder;

    .line 1316
    const-string v1, "mcc"

    invoke-virtual {v0}, Lcom/reandroid/arsc/value/ResConfig;->getMcc()I

    move-result v2

    invoke-direct {p0, v1, v2}, Lcom/reandroid/arsc/value/ResConfig$QualifierBuilder;->appendPrefixedNumber(Ljava/lang/String;I)V

    .line 1317
    const-string v1, "mnc"

    invoke-virtual {v0}, Lcom/reandroid/arsc/value/ResConfig;->getMnc()I

    move-result v2

    invoke-direct {p0, v1, v2}, Lcom/reandroid/arsc/value/ResConfig$QualifierBuilder;->appendPrefixedNumber(Ljava/lang/String;I)V

    .line 1319
    invoke-direct {p0}, Lcom/reandroid/arsc/value/ResConfig$QualifierBuilder;->appendLanguageAndRegion()V

    .line 1321
    invoke-virtual {v0}, Lcom/reandroid/arsc/value/ResConfig;->getGender()Lcom/reandroid/arsc/value/ResConfig$Gender;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/reandroid/arsc/value/ResConfig$QualifierBuilder;->appendFlag(Lcom/reandroid/arsc/value/ResConfig$Flag;)V

    .line 1323
    invoke-virtual {v0}, Lcom/reandroid/arsc/value/ResConfig;->getScreenLayoutDir()Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutDir;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/reandroid/arsc/value/ResConfig$QualifierBuilder;->appendFlag(Lcom/reandroid/arsc/value/ResConfig$Flag;)V

    .line 1324
    const-string v1, "sw"

    invoke-virtual {v0}, Lcom/reandroid/arsc/value/ResConfig;->getSmallestScreenWidthDp()I

    move-result v2

    invoke-direct {p0, v1, v2}, Lcom/reandroid/arsc/value/ResConfig$QualifierBuilder;->appendDp(Ljava/lang/String;I)V

    .line 1325
    const-string v1, "w"

    invoke-virtual {v0}, Lcom/reandroid/arsc/value/ResConfig;->getScreenWidthDp()I

    move-result v2

    invoke-direct {p0, v1, v2}, Lcom/reandroid/arsc/value/ResConfig$QualifierBuilder;->appendDp(Ljava/lang/String;I)V

    .line 1326
    const-string v1, "h"

    invoke-virtual {v0}, Lcom/reandroid/arsc/value/ResConfig;->getScreenHeightDp()I

    move-result v2

    invoke-direct {p0, v1, v2}, Lcom/reandroid/arsc/value/ResConfig$QualifierBuilder;->appendDp(Ljava/lang/String;I)V

    .line 1328
    invoke-virtual {v0}, Lcom/reandroid/arsc/value/ResConfig;->getScreenLayoutSize()Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutSize;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/reandroid/arsc/value/ResConfig$QualifierBuilder;->appendFlag(Lcom/reandroid/arsc/value/ResConfig$Flag;)V

    .line 1329
    invoke-virtual {v0}, Lcom/reandroid/arsc/value/ResConfig;->getScreenLayoutLong()Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutLong;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/reandroid/arsc/value/ResConfig$QualifierBuilder;->appendFlag(Lcom/reandroid/arsc/value/ResConfig$Flag;)V

    .line 1330
    invoke-virtual {v0}, Lcom/reandroid/arsc/value/ResConfig;->getScreenLayoutRound()Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutRound;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/reandroid/arsc/value/ResConfig$QualifierBuilder;->appendFlag(Lcom/reandroid/arsc/value/ResConfig$Flag;)V

    .line 1332
    invoke-virtual {v0}, Lcom/reandroid/arsc/value/ResConfig;->getColorModeWide()Lcom/reandroid/arsc/value/ResConfig$ColorModeWide;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/reandroid/arsc/value/ResConfig$QualifierBuilder;->appendFlag(Lcom/reandroid/arsc/value/ResConfig$Flag;)V

    .line 1333
    invoke-virtual {v0}, Lcom/reandroid/arsc/value/ResConfig;->getColorModeHdr()Lcom/reandroid/arsc/value/ResConfig$ColorModeHdr;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/reandroid/arsc/value/ResConfig$QualifierBuilder;->appendFlag(Lcom/reandroid/arsc/value/ResConfig$Flag;)V

    .line 1335
    invoke-virtual {v0}, Lcom/reandroid/arsc/value/ResConfig;->getOrientation()Lcom/reandroid/arsc/value/ResConfig$Orientation;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/reandroid/arsc/value/ResConfig$QualifierBuilder;->appendFlag(Lcom/reandroid/arsc/value/ResConfig$Flag;)V

    .line 1336
    invoke-virtual {v0}, Lcom/reandroid/arsc/value/ResConfig;->getUiModeType()Lcom/reandroid/arsc/value/ResConfig$UiModeType;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/reandroid/arsc/value/ResConfig$QualifierBuilder;->appendFlag(Lcom/reandroid/arsc/value/ResConfig$Flag;)V

    .line 1337
    invoke-virtual {v0}, Lcom/reandroid/arsc/value/ResConfig;->getUiModeNight()Lcom/reandroid/arsc/value/ResConfig$UiModeNight;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/reandroid/arsc/value/ResConfig$QualifierBuilder;->appendFlag(Lcom/reandroid/arsc/value/ResConfig$Flag;)V

    .line 1339
    invoke-virtual {v0}, Lcom/reandroid/arsc/value/ResConfig;->getDensity()Lcom/reandroid/arsc/value/ResConfig$Density;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/reandroid/arsc/value/ResConfig$QualifierBuilder;->appendFlag(Lcom/reandroid/arsc/value/ResConfig$Flag;)V

    .line 1341
    invoke-virtual {v0}, Lcom/reandroid/arsc/value/ResConfig;->getTouchscreen()Lcom/reandroid/arsc/value/ResConfig$Touchscreen;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/reandroid/arsc/value/ResConfig$QualifierBuilder;->appendFlag(Lcom/reandroid/arsc/value/ResConfig$Flag;)V

    .line 1342
    invoke-virtual {v0}, Lcom/reandroid/arsc/value/ResConfig;->getInputFlagsKeysHidden()Lcom/reandroid/arsc/value/ResConfig$InputFlagsKeysHidden;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/reandroid/arsc/value/ResConfig$QualifierBuilder;->appendFlag(Lcom/reandroid/arsc/value/ResConfig$Flag;)V

    .line 1343
    invoke-virtual {v0}, Lcom/reandroid/arsc/value/ResConfig;->getKeyboard()Lcom/reandroid/arsc/value/ResConfig$Keyboard;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/reandroid/arsc/value/ResConfig$QualifierBuilder;->appendFlag(Lcom/reandroid/arsc/value/ResConfig$Flag;)V

    .line 1344
    invoke-virtual {v0}, Lcom/reandroid/arsc/value/ResConfig;->getInputFlagsNavHidden()Lcom/reandroid/arsc/value/ResConfig$InputFlagsNavHidden;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/reandroid/arsc/value/ResConfig$QualifierBuilder;->appendFlag(Lcom/reandroid/arsc/value/ResConfig$Flag;)V

    .line 1345
    invoke-virtual {v0}, Lcom/reandroid/arsc/value/ResConfig;->getNavigation()Lcom/reandroid/arsc/value/ResConfig$Navigation;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/reandroid/arsc/value/ResConfig$QualifierBuilder;->appendFlag(Lcom/reandroid/arsc/value/ResConfig$Flag;)V

    .line 1347
    invoke-direct {p0}, Lcom/reandroid/arsc/value/ResConfig$QualifierBuilder;->appendScreenWidthHeight()V

    .line 1350
    const-string v1, "v"

    invoke-virtual {v0}, Lcom/reandroid/arsc/value/ResConfig;->getSdkVersion()I

    move-result v0

    invoke-direct {p0, v1, v0}, Lcom/reandroid/arsc/value/ResConfig$QualifierBuilder;->appendPrefixedNumber(Ljava/lang/String;I)V

    .line 1353
    invoke-direct {p0}, Lcom/reandroid/arsc/value/ResConfig$QualifierBuilder;->appendUnknownBytes()V

    .line 1355
    iget-object p0, p0, Lcom/reandroid/arsc/value/ResConfig$QualifierBuilder;->mBuilder:Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
