.class Lcom/inject/FileWindow$RowIcon;
.super Landroid/view/View;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/inject/FileWindow;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "RowIcon"
.end annotation


# instance fields
.field kind:I

.field final synthetic this$0:Lcom/inject/FileWindow;


# direct methods
.method constructor <init>(Lcom/inject/FileWindow;Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    iput-object p1, p0, Lcom/inject/FileWindow$RowIcon;->this$0:Lcom/inject/FileWindow;

    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x1

    iput p1, p0, Lcom/inject/FileWindow$RowIcon;->kind:I

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 23

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual {v0}, Lcom/inject/FileWindow$RowIcon;->getWidth()I

    move-result v2

    invoke-virtual {v0}, Lcom/inject/FileWindow$RowIcon;->getHeight()I

    move-result v3

    iget-object v4, v0, Lcom/inject/FileWindow$RowIcon;->this$0:Lcom/inject/FileWindow;

    const/16 v5, 0xc

    invoke-static {v4, v5}, Lcom/inject/FileWindow;->access$1500(Lcom/inject/FileWindow;I)I

    move-result v4

    int-to-float v4, v4

    new-instance v5, Landroid/graphics/Paint;

    const/4 v7, 0x1

    invoke-direct {v5, v7}, Landroid/graphics/Paint;-><init>(I)V

    iget-object v6, v0, Lcom/inject/FileWindow$RowIcon;->this$0:Lcom/inject/FileWindow;

    iget v8, v0, Lcom/inject/FileWindow$RowIcon;->kind:I

    invoke-static {v6, v8}, Lcom/inject/FileWindow;->access$1600(Lcom/inject/FileWindow;I)I

    move-result v6

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setColor(I)V

    new-instance v6, Landroid/graphics/RectF;

    int-to-float v2, v2

    int-to-float v3, v3

    const/4 v8, 0x0

    invoke-direct {v6, v8, v8, v2, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-virtual {v1, v6, v4, v4, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    new-instance v6, Landroid/graphics/Paint;

    invoke-direct {v6, v7}, Landroid/graphics/Paint;-><init>(I)V

    const/4 v4, -0x1

    invoke-virtual {v6, v4}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v5, 0x40000000    # 2.0f

    div-float v8, v2, v5

    div-float v9, v3, v5

    const/high16 v3, 0x42300000    # 44.0f

    div-float v10, v2, v3

    iget v2, v0, Lcom/inject/FileWindow$RowIcon;->kind:I

    const/4 v3, 0x0

    const/high16 v11, 0x40400000    # 3.0f

    const/high16 v12, 0x40800000    # 4.0f

    const/high16 v13, 0x41200000    # 10.0f

    const/high16 v14, 0x3f800000    # 1.0f

    const/high16 v15, 0x40e00000    # 7.0f

    const/high16 v16, 0x41100000    # 9.0f

    const/high16 v17, 0x40200000    # 2.5f

    const/high16 v18, 0x41300000    # 11.0f

    const/high16 v19, 0x40a00000    # 5.0f

    const/high16 v20, 0x41000000    # 8.0f

    packed-switch v2, :pswitch_data_0

    :pswitch_0
    const/high16 v21, 0x40000000    # 2.0f

    const/high16 v2, 0x41700000    # 15.0f

    mul-float v2, v2, v10

    const/high16 v3, 0x41a00000    # 20.0f

    mul-float v3, v3, v10

    div-float v4, v2, v21

    sub-float/2addr v8, v4

    div-float v4, v3, v21

    sub-float/2addr v9, v4

    new-instance v4, Landroid/graphics/RectF;

    add-float/2addr v2, v8

    add-float/2addr v3, v9

    invoke-direct {v4, v8, v9, v2, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    mul-float v3, v10, v17

    invoke-virtual {v1, v4, v3, v3, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    new-instance v3, Landroid/graphics/Paint;

    invoke-direct {v3, v7}, Landroid/graphics/Paint;-><init>(I)V

    iget-object v4, v0, Lcom/inject/FileWindow$RowIcon;->this$0:Lcom/inject/FileWindow;

    iget v5, v0, Lcom/inject/FileWindow$RowIcon;->kind:I

    invoke-static {v4, v5}, Lcom/inject/FileWindow;->access$1600(Lcom/inject/FileWindow;I)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    new-instance v4, Landroid/graphics/Path;

    invoke-direct {v4}, Landroid/graphics/Path;-><init>()V

    const/high16 v5, 0x40c00000    # 6.0f

    mul-float v10, v10, v5

    sub-float v5, v2, v10

    invoke-virtual {v4, v5, v9}, Landroid/graphics/Path;->moveTo(FF)V

    add-float/2addr v9, v10

    invoke-virtual {v4, v2, v9}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-virtual {v4, v5, v9}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-virtual {v4}, Landroid/graphics/Path;->close()V

    invoke-virtual {v1, v4, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto/16 :goto_4

    :pswitch_1
    new-instance v2, Landroid/graphics/RectF;

    mul-float v20, v20, v10

    sub-float v3, v8, v20

    mul-float v13, v13, v10

    sub-float v4, v9, v13

    add-float v11, v8, v20

    add-float/2addr v13, v9

    invoke-direct {v2, v3, v4, v11, v13}, Landroid/graphics/RectF;-><init>(FFFF)V

    mul-float v5, v5, v10

    invoke-virtual {v1, v2, v5, v5, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v7}, Landroid/graphics/Paint;-><init>(I)V

    iget-object v3, v0, Lcom/inject/FileWindow$RowIcon;->this$0:Lcom/inject/FileWindow;

    iget v4, v0, Lcom/inject/FileWindow$RowIcon;->kind:I

    invoke-static {v3, v4}, Lcom/inject/FileWindow;->access$1600(Lcom/inject/FileWindow;I)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    const v3, 0x3fcccccd    # 1.6f

    mul-float v3, v3, v10

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    new-instance v3, Landroid/graphics/Path;

    invoke-direct {v3}, Landroid/graphics/Path;-><init>()V

    mul-float v12, v12, v10

    sub-float v4, v8, v12

    sub-float v5, v9, v12

    invoke-virtual {v3, v4, v5}, Landroid/graphics/Path;->moveTo(FF)V

    mul-float v10, v10, v15

    sub-float v6, v8, v10

    invoke-virtual {v3, v6, v9}, Landroid/graphics/Path;->lineTo(FF)V

    add-float v6, v9, v12

    invoke-virtual {v3, v4, v6}, Landroid/graphics/Path;->lineTo(FF)V

    new-instance v4, Landroid/graphics/Path;

    invoke-direct {v4}, Landroid/graphics/Path;-><init>()V

    add-float/2addr v12, v8

    invoke-virtual {v4, v12, v5}, Landroid/graphics/Path;->moveTo(FF)V

    add-float/2addr v8, v10

    invoke-virtual {v4, v8, v9}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-virtual {v4, v12, v6}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-virtual {v1, v3, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    invoke-virtual {v1, v4, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto/16 :goto_4

    :pswitch_2
    new-instance v2, Landroid/graphics/RectF;

    mul-float v16, v16, v10

    sub-float v3, v8, v16

    mul-float v18, v18, v10

    sub-float v4, v9, v18

    add-float v5, v8, v16

    mul-float v19, v19, v10

    sub-float v11, v9, v19

    invoke-direct {v2, v3, v4, v5, v11}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-virtual {v1, v2, v6}, Landroid/graphics/Canvas;->drawOval(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    mul-float v20, v20, v10

    move v2, v3

    sub-float v3, v9, v20

    add-float v20, v9, v20

    move v4, v5

    move/from16 v5, v20

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    new-instance v3, Landroid/graphics/RectF;

    add-float v5, v9, v19

    add-float v11, v9, v18

    invoke-direct {v3, v2, v5, v4, v11}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-virtual {v1, v3, v6}, Landroid/graphics/Canvas;->drawOval(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v7}, Landroid/graphics/Paint;-><init>(I)V

    iget-object v3, v0, Lcom/inject/FileWindow$RowIcon;->this$0:Lcom/inject/FileWindow;

    iget v4, v0, Lcom/inject/FileWindow$RowIcon;->kind:I

    invoke-static {v3, v4}, Lcom/inject/FileWindow;->access$1600(Lcom/inject/FileWindow;I)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    new-instance v3, Landroid/graphics/RectF;

    sub-float v4, v8, v19

    mul-float v15, v15, v10

    add-float/2addr v15, v9

    add-float v8, v8, v19

    const/high16 v5, 0x41180000    # 9.5f

    mul-float v10, v10, v5

    add-float/2addr v9, v10

    invoke-direct {v3, v4, v15, v8, v9}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-virtual {v1, v3, v2}, Landroid/graphics/Canvas;->drawOval(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    goto/16 :goto_4

    :pswitch_3
    new-instance v2, Landroid/graphics/RectF;

    mul-float v18, v18, v10

    sub-float v3, v8, v18

    mul-float v20, v20, v10

    sub-float v4, v9, v20

    add-float v5, v8, v18

    add-float v12, v9, v20

    invoke-direct {v2, v3, v4, v5, v12}, Landroid/graphics/RectF;-><init>(FFFF)V

    mul-float v3, v10, v17

    invoke-virtual {v1, v2, v3, v3, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v7}, Landroid/graphics/Paint;-><init>(I)V

    iget-object v3, v0, Lcom/inject/FileWindow$RowIcon;->this$0:Lcom/inject/FileWindow;

    iget v4, v0, Lcom/inject/FileWindow$RowIcon;->kind:I

    invoke-static {v3, v4}, Lcom/inject/FileWindow;->access$1600(Lcom/inject/FileWindow;I)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    new-instance v3, Landroid/graphics/Path;

    invoke-direct {v3}, Landroid/graphics/Path;-><init>()V

    mul-float v11, v11, v10

    sub-float v4, v8, v11

    mul-float v10, v10, v19

    sub-float v5, v9, v10

    invoke-virtual {v3, v4, v5}, Landroid/graphics/Path;->moveTo(FF)V

    add-float/2addr v8, v10

    invoke-virtual {v3, v8, v9}, Landroid/graphics/Path;->lineTo(FF)V

    add-float/2addr v9, v10

    invoke-virtual {v3, v4, v9}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-virtual {v3}, Landroid/graphics/Path;->close()V

    invoke-virtual {v1, v3, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto/16 :goto_4

    :pswitch_4
    new-instance v2, Landroid/graphics/RectF;

    mul-float v15, v15, v10

    sub-float v3, v8, v15

    mul-float v14, v14, v10

    add-float v4, v9, v14

    add-float v5, v8, v14

    mul-float v20, v20, v10

    add-float v7, v9, v20

    invoke-direct {v2, v3, v4, v5, v7}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-virtual {v1, v2, v6}, Landroid/graphics/Canvas;->drawOval(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    sub-float v2, v8, v14

    sub-float v3, v9, v20

    const/high16 v4, 0x3fc00000    # 1.5f

    mul-float v4, v4, v10

    add-float/2addr v4, v8

    mul-float v19, v19, v10

    add-float v5, v9, v19

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    new-instance v2, Landroid/graphics/Path;

    invoke-direct {v2}, Landroid/graphics/Path;-><init>()V

    invoke-virtual {v2, v4, v3}, Landroid/graphics/Path;->moveTo(FF)V

    mul-float v10, v10, v16

    add-float/2addr v8, v10

    sub-float v3, v9, v19

    invoke-virtual {v2, v8, v3}, Landroid/graphics/Path;->lineTo(FF)V

    sub-float/2addr v9, v14

    invoke-virtual {v2, v4, v9}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-virtual {v2}, Landroid/graphics/Path;->close()V

    invoke-virtual {v1, v2, v6}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto/16 :goto_4

    :pswitch_5
    new-instance v2, Landroid/graphics/RectF;

    mul-float v16, v16, v10

    sub-float v4, v8, v16

    mul-float v13, v13, v10

    sub-float v5, v9, v13

    add-float v11, v8, v16

    add-float/2addr v13, v9

    invoke-direct {v2, v4, v5, v11, v13}, Landroid/graphics/RectF;-><init>(FFFF)V

    mul-float v4, v10, v17

    invoke-virtual {v1, v2, v4, v4, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    new-instance v6, Landroid/graphics/Paint;

    invoke-direct {v6, v7}, Landroid/graphics/Paint;-><init>(I)V

    iget-object v2, v0, Lcom/inject/FileWindow$RowIcon;->this$0:Lcom/inject/FileWindow;

    iget v4, v0, Lcom/inject/FileWindow$RowIcon;->kind:I

    invoke-static {v2, v4}, Lcom/inject/FileWindow;->access$1600(Lcom/inject/FileWindow;I)I

    move-result v2

    invoke-virtual {v6, v2}, Landroid/graphics/Paint;->setColor(I)V

    const/4 v7, 0x0

    :goto_0
    const/4 v2, 0x4

    if-ge v7, v2, :cond_0

    const v2, 0x3f99999a    # 1.2f

    mul-float v2, v2, v10

    move v3, v2

    sub-float v2, v8, v3

    mul-float v4, v10, v20

    sub-float v4, v9, v4

    mul-int/lit8 v5, v7, 0x4

    int-to-float v5, v5

    mul-float v5, v5, v10

    add-float/2addr v4, v5

    add-float/2addr v3, v8

    mul-float v11, v10, v19

    sub-float v11, v9, v11

    add-float/2addr v5, v11

    move/from16 v22, v4

    move v4, v3

    move/from16 v3, v22

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    :cond_0
    goto/16 :goto_4

    :pswitch_6
    new-instance v2, Landroid/graphics/RectF;

    mul-float v15, v15, v10

    sub-float v11, v8, v15

    const/high16 v21, 0x40000000    # 2.0f

    sub-float v5, v9, v15

    add-float v12, v8, v15

    add-float/2addr v15, v9

    invoke-direct {v2, v11, v5, v12, v15}, Landroid/graphics/RectF;-><init>(FFFF)V

    mul-float v3, v10, v21

    invoke-virtual {v1, v2, v3, v3, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    const/4 v13, -0x1

    :goto_1
    if-gt v13, v7, :cond_1

    mul-int/lit8 v2, v13, 0x4

    int-to-float v2, v2

    mul-float v16, v2, v10

    add-float v2, v8, v16

    mul-float v17, v10, v14

    move v3, v2

    sub-float v2, v3, v17

    mul-float v19, v10, v18

    move v4, v3

    sub-float v3, v9, v19

    add-float v4, v4, v17

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    move/from16 v20, v5

    add-float v5, v9, v19

    move-object/from16 v1, p1

    move v3, v15

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    sub-float v2, v8, v19

    add-float v16, v9, v16

    sub-float v3, v16, v17

    add-float v5, v16, v17

    move v4, v11

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    add-float v4, v8, v19

    move v2, v12

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    add-int/lit8 v13, v13, 0x1

    move/from16 v5, v20

    goto :goto_1

    :cond_1
    goto/16 :goto_4

    :pswitch_7
    const/high16 v21, 0x40000000    # 2.0f

    new-instance v2, Landroid/graphics/RectF;

    mul-float v20, v20, v10

    sub-float v4, v8, v20

    mul-float v13, v13, v10

    sub-float v5, v9, v13

    add-float v12, v8, v20

    add-float/2addr v13, v9

    invoke-direct {v2, v4, v5, v12, v13}, Landroid/graphics/RectF;-><init>(FFFF)V

    mul-float v5, v10, v21

    invoke-virtual {v1, v2, v5, v5, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    new-instance v6, Landroid/graphics/Paint;

    invoke-direct {v6, v7}, Landroid/graphics/Paint;-><init>(I)V

    iget-object v2, v0, Lcom/inject/FileWindow$RowIcon;->this$0:Lcom/inject/FileWindow;

    iget v4, v0, Lcom/inject/FileWindow$RowIcon;->kind:I

    invoke-static {v2, v4}, Lcom/inject/FileWindow;->access$1600(Lcom/inject/FileWindow;I)I

    move-result v2

    invoke-virtual {v6, v2}, Landroid/graphics/Paint;->setColor(I)V

    const/4 v7, 0x0

    :goto_2
    const/4 v2, 0x3

    if-ge v7, v2, :cond_2

    mul-float v2, v10, v19

    move v3, v2

    sub-float v2, v8, v3

    sub-float v4, v9, v3

    mul-int/lit8 v5, v7, 0x4

    int-to-float v5, v5

    mul-float v5, v5, v10

    add-float/2addr v4, v5

    add-float/2addr v3, v8

    mul-float v12, v10, v11

    sub-float v12, v9, v12

    add-float/2addr v5, v12

    move/from16 v22, v4

    move v4, v3

    move/from16 v3, v22

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    :cond_2
    goto/16 :goto_4

    :pswitch_8
    new-instance v2, Landroid/graphics/RectF;

    mul-float v18, v18, v10

    sub-float v3, v8, v18

    mul-float v16, v16, v10

    sub-float v4, v9, v16

    add-float v5, v8, v18

    add-float v11, v9, v16

    invoke-direct {v2, v3, v4, v5, v11}, Landroid/graphics/RectF;-><init>(FFFF)V

    mul-float v3, v10, v17

    invoke-virtual {v1, v2, v3, v3, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v7}, Landroid/graphics/Paint;-><init>(I)V

    iget-object v3, v0, Lcom/inject/FileWindow$RowIcon;->this$0:Lcom/inject/FileWindow;

    iget v4, v0, Lcom/inject/FileWindow$RowIcon;->kind:I

    invoke-static {v3, v4}, Lcom/inject/FileWindow;->access$1600(Lcom/inject/FileWindow;I)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    mul-float v19, v19, v10

    sub-float v3, v8, v19

    mul-float v12, v12, v10

    sub-float v4, v9, v12

    const v5, 0x40266666    # 2.6f

    mul-float v5, v5, v10

    invoke-virtual {v1, v3, v4, v5, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    new-instance v3, Landroid/graphics/Path;

    invoke-direct {v3}, Landroid/graphics/Path;-><init>()V

    mul-float v20, v20, v10

    add-float v4, v8, v20

    mul-float v15, v15, v10

    add-float/2addr v15, v9

    invoke-virtual {v3, v4, v15}, Landroid/graphics/Path;->moveTo(FF)V

    mul-float v10, v10, v14

    sub-float/2addr v9, v10

    invoke-virtual {v3, v8, v9}, Landroid/graphics/Path;->lineTo(FF)V

    sub-float v8, v8, v20

    invoke-virtual {v3, v8, v15}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-virtual {v3}, Landroid/graphics/Path;->close()V

    invoke-virtual {v1, v3, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto :goto_4

    :pswitch_9
    const/high16 v21, 0x40000000    # 2.0f

    new-instance v2, Landroid/graphics/RectF;

    mul-float v13, v13, v10

    sub-float v3, v8, v13

    mul-float v20, v20, v10

    sub-float v5, v9, v20

    add-float/2addr v13, v8

    mul-float v16, v16, v10

    add-float v11, v9, v16

    invoke-direct {v2, v3, v5, v13, v11}, Landroid/graphics/RectF;-><init>(FFFF)V

    mul-float v3, v10, v17

    invoke-virtual {v1, v2, v3, v3, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v7}, Landroid/graphics/Paint;-><init>(I)V

    iget-object v3, v0, Lcom/inject/FileWindow$RowIcon;->this$0:Lcom/inject/FileWindow;

    iget v5, v0, Lcom/inject/FileWindow$RowIcon;->kind:I

    invoke-static {v3, v5}, Lcom/inject/FileWindow;->access$1600(Lcom/inject/FileWindow;I)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    nop

    :goto_3
    if-gt v4, v7, :cond_3

    mul-int/lit8 v3, v4, 0x5

    int-to-float v3, v3

    mul-float v3, v3, v10

    add-float/2addr v3, v8

    mul-float v5, v10, v21

    sub-float v5, v9, v5

    const v6, 0x3fe66666    # 1.8f

    mul-float v6, v6, v10

    invoke-virtual {v1, v3, v5, v6, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    :cond_3
    goto :goto_4

    :pswitch_a
    const/high16 v21, 0x40000000    # 2.0f

    const/high16 v2, 0x41c00000    # 24.0f

    mul-float v2, v2, v10

    const/high16 v3, 0x41800000    # 16.0f

    mul-float v3, v3, v10

    div-float v4, v2, v21

    sub-float/2addr v8, v4

    div-float v4, v3, v21

    sub-float/2addr v9, v4

    mul-float v5, v10, v21

    add-float/2addr v9, v5

    new-instance v4, Landroid/graphics/RectF;

    mul-float v12, v12, v10

    sub-float v7, v9, v12

    mul-float v18, v18, v10

    add-float v12, v8, v18

    mul-float v14, v14, v10

    add-float/2addr v14, v9

    invoke-direct {v4, v8, v7, v12, v14}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-virtual {v1, v4, v5, v5, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    new-instance v4, Landroid/graphics/RectF;

    add-float/2addr v2, v8

    add-float/2addr v3, v9

    invoke-direct {v4, v8, v9, v2, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    mul-float v10, v10, v11

    invoke-virtual {v1, v4, v10, v10, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    nop

    :goto_4
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_a
        :pswitch_0
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method
