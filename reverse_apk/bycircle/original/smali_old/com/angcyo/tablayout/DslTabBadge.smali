.class public Lcom/angcyo/tablayout/DslTabBadge;
.super Lcom/angcyo/tablayout/DslBadgeDrawable;
.source "DslTabBadge.kt"

.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u00000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0005\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0008\u0016\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002J\u001a\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u00102\u0008\u0010\u0011\u001a\u0004\u0018\u00010\u0012H\u0016J\u000e\u0010\u0013\u001a\u00020\u000e2\u0006\u0010\u0014\u001a\u00020\u0004R\u0011\u0010\u0003\u001a\u00020\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006R\u001c\u0010\u0007\u001a\u0004\u0018\u00010\u0008X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\t\u0010\n\"\u0004\u0008\u000b\u0010\u000c\u00a8\u0006\u0015"
  }
  d2 = {
    "Lcom/angcyo/tablayout/DslTabBadge;",
    "Lcom/angcyo/tablayout/DslBadgeDrawable;",
    "()V",
    "defaultBadgeConfig",
    "Lcom/angcyo/tablayout/TabBadgeConfig;",
    "getDefaultBadgeConfig",
    "()Lcom/angcyo/tablayout/TabBadgeConfig;",
    "xmlBadgeText",
    "",
    "getXmlBadgeText",
    "()Ljava/lang/String;",
    "setXmlBadgeText",
    "(Ljava/lang/String;)V",
    "initAttribute",
    "",
    "context",
    "Landroid/content/Context;",
    "attributeSet",
    "Landroid/util/AttributeSet;",
    "updateBadgeConfig",
    "badgeConfig",
    "TabLayout_release"
  }
  k = 1
  mv = {
    1,
    9,
    0
  }
  xi = 48
.end annotation

.field private final defaultBadgeConfig:Lcom/angcyo/tablayout/TabBadgeConfig;

.field private xmlBadgeText:Ljava/lang/String;

.method public constructor <init>()V
  .registers 26
  .line 16
    invoke-direct/range { p0 .. p0 }, Lcom/angcyo/tablayout/DslBadgeDrawable;-><init>()V
  .line 19
    new-instance v15, Lcom/angcyo/tablayout/TabBadgeConfig;
    move-object v0, v15
    const v22, 2097151
    const/16 v23, 0
    const/4 v1, 0
    const/4 v2, 0
    const/4 v3, 0
    const/4 v4, 0
    const/4 v5, 0
    const/4 v6, 0
    const/4 v7, 0
    const/4 v8, 0
    const/4 v9, 0
    const/4 v10, 0
    const/4 v11, 0
    const/4 v12, 0
    const/4 v13, 0
    const/4 v14, 0
    const/16 v16, 0
    move-object/from16 v24, v15
    move/from16 v15, v16
    const/16 v17, 0
    const/16 v18, 0
    const/16 v19, 0
    const/16 v20, 0
    const/16 v21, 0
    invoke-direct/range { v0 .. v23 }, Lcom/angcyo/tablayout/TabBadgeConfig;-><init>(Ljava/lang/String;IIIIIFIIIIIIIIIIIZIIILkotlin/jvm/internal/DefaultConstructorMarker;)V
    move-object/from16 v0, p0
    move-object/from16 v1, v24
    iput-object v1, v0, Lcom/angcyo/tablayout/DslTabBadge;->defaultBadgeConfig:Lcom/angcyo/tablayout/TabBadgeConfig;
    return-void
.end method

.method public final getDefaultBadgeConfig()Lcom/angcyo/tablayout/TabBadgeConfig;
  .registers 2
  .line 19
    iget-object v0, p0, Lcom/angcyo/tablayout/DslTabBadge;->defaultBadgeConfig:Lcom/angcyo/tablayout/TabBadgeConfig;
    return-object v0
.end method

.method public final getXmlBadgeText()Ljava/lang/String;
  .registers 2
  .line 22
    iget-object v0, p0, Lcom/angcyo/tablayout/DslTabBadge;->xmlBadgeText:Ljava/lang/String;
    return-object v0
.end method

.method public initAttribute(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 7
    const-string v0, "context"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 26
    sget-object v0, Lcom/angcyo/tablayout/R$styleable;->DslTabLayout:[I
    invoke-virtual { p1, p2, v0 }, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;
    move-result-object v0
    const-string v1, "obtainStyledAttributes(...)"
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 29
    sget v1, Lcom/angcyo/tablayout/R$styleable;->DslTabLayout_tab_badge_solid_color:I
  .line 30
    iget-object v2, p0, Lcom/angcyo/tablayout/DslTabBadge;->defaultBadgeConfig:Lcom/angcyo/tablayout/TabBadgeConfig;
    invoke-virtual { v2 }, Lcom/angcyo/tablayout/TabBadgeConfig;->getBadgeSolidColor()I
    move-result v2
  .line 28
    invoke-virtual { v0, v1, v2 }, Landroid/content/res/TypedArray;->getColor(II)I
    move-result v1
  .line 27
    invoke-virtual { p0, v1 }, Lcom/angcyo/tablayout/DslTabBadge;->setGradientSolidColor(I)V
  .line 32
    iget-object v1, p0, Lcom/angcyo/tablayout/DslTabBadge;->defaultBadgeConfig:Lcom/angcyo/tablayout/TabBadgeConfig;
    invoke-virtual { p0 }, Lcom/angcyo/tablayout/DslTabBadge;->getGradientSolidColor()I
    move-result v2
    invoke-virtual { v1, v2 }, Lcom/angcyo/tablayout/TabBadgeConfig;->setBadgeSolidColor(I)V
  .line 36
    sget v1, Lcom/angcyo/tablayout/R$styleable;->DslTabLayout_tab_badge_text_color:I
  .line 37
    iget-object v2, p0, Lcom/angcyo/tablayout/DslTabBadge;->defaultBadgeConfig:Lcom/angcyo/tablayout/TabBadgeConfig;
    invoke-virtual { v2 }, Lcom/angcyo/tablayout/TabBadgeConfig;->getBadgeTextColor()I
    move-result v2
  .line 35
    invoke-virtual { v0, v1, v2 }, Landroid/content/res/TypedArray;->getColor(II)I
    move-result v1
  .line 34
    invoke-virtual { p0, v1 }, Lcom/angcyo/tablayout/DslTabBadge;->setBadgeTextColor(I)V
  .line 39
    iget-object v1, p0, Lcom/angcyo/tablayout/DslTabBadge;->defaultBadgeConfig:Lcom/angcyo/tablayout/TabBadgeConfig;
    invoke-virtual { p0 }, Lcom/angcyo/tablayout/DslTabBadge;->getBadgeTextColor()I
    move-result v2
    invoke-virtual { v1, v2 }, Lcom/angcyo/tablayout/TabBadgeConfig;->setBadgeTextColor(I)V
  .line 43
    sget v1, Lcom/angcyo/tablayout/R$styleable;->DslTabLayout_tab_badge_stroke_color:I
  .line 44
    iget-object v2, p0, Lcom/angcyo/tablayout/DslTabBadge;->defaultBadgeConfig:Lcom/angcyo/tablayout/TabBadgeConfig;
    invoke-virtual { v2 }, Lcom/angcyo/tablayout/TabBadgeConfig;->getBadgeStrokeColor()I
    move-result v2
  .line 42
    invoke-virtual { v0, v1, v2 }, Landroid/content/res/TypedArray;->getColor(II)I
    move-result v1
  .line 41
    invoke-virtual { p0, v1 }, Lcom/angcyo/tablayout/DslTabBadge;->setGradientStrokeColor(I)V
  .line 46
    iget-object v1, p0, Lcom/angcyo/tablayout/DslTabBadge;->defaultBadgeConfig:Lcom/angcyo/tablayout/TabBadgeConfig;
    invoke-virtual { p0 }, Lcom/angcyo/tablayout/DslTabBadge;->getGradientStrokeColor()I
    move-result v2
    invoke-virtual { v1, v2 }, Lcom/angcyo/tablayout/TabBadgeConfig;->setBadgeStrokeColor(I)V
  .line 50
    sget v1, Lcom/angcyo/tablayout/R$styleable;->DslTabLayout_tab_badge_stroke_width:I
  .line 51
    iget-object v2, p0, Lcom/angcyo/tablayout/DslTabBadge;->defaultBadgeConfig:Lcom/angcyo/tablayout/TabBadgeConfig;
    invoke-virtual { v2 }, Lcom/angcyo/tablayout/TabBadgeConfig;->getBadgeStrokeWidth()I
    move-result v2
  .line 49
    invoke-virtual { v0, v1, v2 }, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I
    move-result v1
  .line 48
    invoke-virtual { p0, v1 }, Lcom/angcyo/tablayout/DslTabBadge;->setGradientStrokeWidth(I)V
  .line 53
    iget-object v1, p0, Lcom/angcyo/tablayout/DslTabBadge;->defaultBadgeConfig:Lcom/angcyo/tablayout/TabBadgeConfig;
    invoke-virtual { p0 }, Lcom/angcyo/tablayout/DslTabBadge;->getGradientStrokeWidth()I
    move-result v2
    invoke-virtual { v1, v2 }, Lcom/angcyo/tablayout/TabBadgeConfig;->setBadgeStrokeWidth(I)V
  .line 56
    sget v1, Lcom/angcyo/tablayout/R$styleable;->DslTabLayout_tab_badge_gravity:I
  .line 57
    iget-object v2, p0, Lcom/angcyo/tablayout/DslTabBadge;->defaultBadgeConfig:Lcom/angcyo/tablayout/TabBadgeConfig;
    invoke-virtual { v2 }, Lcom/angcyo/tablayout/TabBadgeConfig;->getBadgeGravity()I
    move-result v2
  .line 55
    invoke-virtual { v0, v1, v2 }, Landroid/content/res/TypedArray;->getInt(II)I
    move-result v1
    invoke-virtual { p0, v1 }, Lcom/angcyo/tablayout/DslTabBadge;->setBadgeGravity(I)V
  .line 59
    iget-object v1, p0, Lcom/angcyo/tablayout/DslTabBadge;->defaultBadgeConfig:Lcom/angcyo/tablayout/TabBadgeConfig;
    invoke-virtual { p0 }, Lcom/angcyo/tablayout/DslTabBadge;->getBadgeGravity()I
    move-result v2
    invoke-virtual { v1, v2 }, Lcom/angcyo/tablayout/TabBadgeConfig;->setBadgeGravity(I)V
  .line 62
    sget v1, Lcom/angcyo/tablayout/R$styleable;->DslTabLayout_tab_badge_offset_x:I
  .line 63
    iget-object v2, p0, Lcom/angcyo/tablayout/DslTabBadge;->defaultBadgeConfig:Lcom/angcyo/tablayout/TabBadgeConfig;
    invoke-virtual { v2 }, Lcom/angcyo/tablayout/TabBadgeConfig;->getBadgeOffsetX()I
    move-result v2
  .line 61
    invoke-virtual { v0, v1, v2 }, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I
    move-result v1
    invoke-virtual { p0, v1 }, Lcom/angcyo/tablayout/DslTabBadge;->setBadgeOffsetX(I)V
  .line 65
    iget-object v1, p0, Lcom/angcyo/tablayout/DslTabBadge;->defaultBadgeConfig:Lcom/angcyo/tablayout/TabBadgeConfig;
    invoke-virtual { p0 }, Lcom/angcyo/tablayout/DslTabBadge;->getBadgeOffsetX()I
    move-result v2
    invoke-virtual { v1, v2 }, Lcom/angcyo/tablayout/TabBadgeConfig;->setBadgeOffsetX(I)V
  .line 67
    sget v1, Lcom/angcyo/tablayout/R$styleable;->DslTabLayout_tab_badge_offset_y:I
  .line 68
    iget-object v2, p0, Lcom/angcyo/tablayout/DslTabBadge;->defaultBadgeConfig:Lcom/angcyo/tablayout/TabBadgeConfig;
    invoke-virtual { v2 }, Lcom/angcyo/tablayout/TabBadgeConfig;->getBadgeOffsetY()I
    move-result v2
  .line 66
    invoke-virtual { v0, v1, v2 }, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I
    move-result v1
    invoke-virtual { p0, v1 }, Lcom/angcyo/tablayout/DslTabBadge;->setBadgeOffsetY(I)V
  .line 70
    iget-object v1, p0, Lcom/angcyo/tablayout/DslTabBadge;->defaultBadgeConfig:Lcom/angcyo/tablayout/TabBadgeConfig;
    invoke-virtual { p0 }, Lcom/angcyo/tablayout/DslTabBadge;->getBadgeOffsetY()I
    move-result v2
    invoke-virtual { v1, v2 }, Lcom/angcyo/tablayout/TabBadgeConfig;->setBadgeOffsetY(I)V
  .line 73
    sget v1, Lcom/angcyo/tablayout/R$styleable;->DslTabLayout_tab_badge_circle_offset_x:I
  .line 74
    iget-object v2, p0, Lcom/angcyo/tablayout/DslTabBadge;->defaultBadgeConfig:Lcom/angcyo/tablayout/TabBadgeConfig;
    invoke-virtual { v2 }, Lcom/angcyo/tablayout/TabBadgeConfig;->getBadgeOffsetX()I
    move-result v2
  .line 72
    invoke-virtual { v0, v1, v2 }, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I
    move-result v1
    invoke-virtual { p0, v1 }, Lcom/angcyo/tablayout/DslTabBadge;->setBadgeCircleOffsetX(I)V
  .line 76
    iget-object v1, p0, Lcom/angcyo/tablayout/DslTabBadge;->defaultBadgeConfig:Lcom/angcyo/tablayout/TabBadgeConfig;
    invoke-virtual { p0 }, Lcom/angcyo/tablayout/DslTabBadge;->getBadgeCircleOffsetX()I
    move-result v2
    invoke-virtual { v1, v2 }, Lcom/angcyo/tablayout/TabBadgeConfig;->setBadgeCircleOffsetX(I)V
  .line 78
    sget v1, Lcom/angcyo/tablayout/R$styleable;->DslTabLayout_tab_badge_circle_offset_y:I
  .line 79
    iget-object v2, p0, Lcom/angcyo/tablayout/DslTabBadge;->defaultBadgeConfig:Lcom/angcyo/tablayout/TabBadgeConfig;
    invoke-virtual { v2 }, Lcom/angcyo/tablayout/TabBadgeConfig;->getBadgeOffsetY()I
    move-result v2
  .line 77
    invoke-virtual { v0, v1, v2 }, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I
    move-result v1
    invoke-virtual { p0, v1 }, Lcom/angcyo/tablayout/DslTabBadge;->setBadgeCircleOffsetY(I)V
  .line 81
    iget-object v1, p0, Lcom/angcyo/tablayout/DslTabBadge;->defaultBadgeConfig:Lcom/angcyo/tablayout/TabBadgeConfig;
    invoke-virtual { p0 }, Lcom/angcyo/tablayout/DslTabBadge;->getBadgeCircleOffsetY()I
    move-result v2
    invoke-virtual { v1, v2 }, Lcom/angcyo/tablayout/TabBadgeConfig;->setBadgeCircleOffsetY(I)V
  .line 84
    sget v1, Lcom/angcyo/tablayout/R$styleable;->DslTabLayout_tab_badge_circle_radius:I
  .line 85
    iget-object v2, p0, Lcom/angcyo/tablayout/DslTabBadge;->defaultBadgeConfig:Lcom/angcyo/tablayout/TabBadgeConfig;
    invoke-virtual { v2 }, Lcom/angcyo/tablayout/TabBadgeConfig;->getBadgeCircleRadius()I
    move-result v2
  .line 83
    invoke-virtual { v0, v1, v2 }, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I
    move-result v1
    invoke-virtual { p0, v1 }, Lcom/angcyo/tablayout/DslTabBadge;->setBadgeCircleRadius(I)V
  .line 87
    iget-object v1, p0, Lcom/angcyo/tablayout/DslTabBadge;->defaultBadgeConfig:Lcom/angcyo/tablayout/TabBadgeConfig;
    invoke-virtual { p0 }, Lcom/angcyo/tablayout/DslTabBadge;->getBadgeCircleRadius()I
    move-result v2
    invoke-virtual { v1, v2 }, Lcom/angcyo/tablayout/TabBadgeConfig;->setBadgeCircleRadius(I)V
  .line 90
    sget v1, Lcom/angcyo/tablayout/R$styleable;->DslTabLayout_tab_badge_radius:I
  .line 91
    iget-object v2, p0, Lcom/angcyo/tablayout/DslTabBadge;->defaultBadgeConfig:Lcom/angcyo/tablayout/TabBadgeConfig;
    invoke-virtual { v2 }, Lcom/angcyo/tablayout/TabBadgeConfig;->getBadgeRadius()I
    move-result v2
  .line 89
    invoke-virtual { v0, v1, v2 }, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I
    move-result v1
    int-to-float v2, v1
  .line 93
    invoke-virtual { p0, v2 }, Lcom/angcyo/tablayout/DslTabBadge;->cornerRadius(F)V
  .line 94
    iget-object v2, p0, Lcom/angcyo/tablayout/DslTabBadge;->defaultBadgeConfig:Lcom/angcyo/tablayout/TabBadgeConfig;
    invoke-virtual { v2, v1 }, Lcom/angcyo/tablayout/TabBadgeConfig;->setBadgeRadius(I)V
  .line 97
    sget v1, Lcom/angcyo/tablayout/R$styleable;->DslTabLayout_tab_badge_padding_left:I
  .line 98
    iget-object v2, p0, Lcom/angcyo/tablayout/DslTabBadge;->defaultBadgeConfig:Lcom/angcyo/tablayout/TabBadgeConfig;
    invoke-virtual { v2 }, Lcom/angcyo/tablayout/TabBadgeConfig;->getBadgePaddingLeft()I
    move-result v2
  .line 96
    invoke-virtual { v0, v1, v2 }, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I
    move-result v1
    invoke-virtual { p0, v1 }, Lcom/angcyo/tablayout/DslTabBadge;->setBadgePaddingLeft(I)V
  .line 100
    iget-object v1, p0, Lcom/angcyo/tablayout/DslTabBadge;->defaultBadgeConfig:Lcom/angcyo/tablayout/TabBadgeConfig;
    invoke-virtual { p0 }, Lcom/angcyo/tablayout/DslTabBadge;->getBadgePaddingLeft()I
    move-result v2
    invoke-virtual { v1, v2 }, Lcom/angcyo/tablayout/TabBadgeConfig;->setBadgePaddingLeft(I)V
  .line 103
    sget v1, Lcom/angcyo/tablayout/R$styleable;->DslTabLayout_tab_badge_padding_right:I
  .line 104
    iget-object v2, p0, Lcom/angcyo/tablayout/DslTabBadge;->defaultBadgeConfig:Lcom/angcyo/tablayout/TabBadgeConfig;
    invoke-virtual { v2 }, Lcom/angcyo/tablayout/TabBadgeConfig;->getBadgePaddingRight()I
    move-result v2
  .line 102
    invoke-virtual { v0, v1, v2 }, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I
    move-result v1
    invoke-virtual { p0, v1 }, Lcom/angcyo/tablayout/DslTabBadge;->setBadgePaddingRight(I)V
  .line 106
    iget-object v1, p0, Lcom/angcyo/tablayout/DslTabBadge;->defaultBadgeConfig:Lcom/angcyo/tablayout/TabBadgeConfig;
    invoke-virtual { p0 }, Lcom/angcyo/tablayout/DslTabBadge;->getBadgePaddingRight()I
    move-result v2
    invoke-virtual { v1, v2 }, Lcom/angcyo/tablayout/TabBadgeConfig;->setBadgePaddingRight(I)V
  .line 109
    sget v1, Lcom/angcyo/tablayout/R$styleable;->DslTabLayout_tab_badge_padding_top:I
  .line 110
    iget-object v2, p0, Lcom/angcyo/tablayout/DslTabBadge;->defaultBadgeConfig:Lcom/angcyo/tablayout/TabBadgeConfig;
    invoke-virtual { v2 }, Lcom/angcyo/tablayout/TabBadgeConfig;->getBadgePaddingTop()I
    move-result v2
  .line 108
    invoke-virtual { v0, v1, v2 }, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I
    move-result v1
    invoke-virtual { p0, v1 }, Lcom/angcyo/tablayout/DslTabBadge;->setBadgePaddingTop(I)V
  .line 112
    iget-object v1, p0, Lcom/angcyo/tablayout/DslTabBadge;->defaultBadgeConfig:Lcom/angcyo/tablayout/TabBadgeConfig;
    invoke-virtual { p0 }, Lcom/angcyo/tablayout/DslTabBadge;->getBadgePaddingTop()I
    move-result v2
    invoke-virtual { v1, v2 }, Lcom/angcyo/tablayout/TabBadgeConfig;->setBadgePaddingTop(I)V
  .line 115
    sget v1, Lcom/angcyo/tablayout/R$styleable;->DslTabLayout_tab_badge_padding_bottom:I
  .line 116
    iget-object v2, p0, Lcom/angcyo/tablayout/DslTabBadge;->defaultBadgeConfig:Lcom/angcyo/tablayout/TabBadgeConfig;
    invoke-virtual { v2 }, Lcom/angcyo/tablayout/TabBadgeConfig;->getBadgePaddingBottom()I
    move-result v2
  .line 114
    invoke-virtual { v0, v1, v2 }, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I
    move-result v1
    invoke-virtual { p0, v1 }, Lcom/angcyo/tablayout/DslTabBadge;->setBadgePaddingBottom(I)V
  .line 118
    iget-object v1, p0, Lcom/angcyo/tablayout/DslTabBadge;->defaultBadgeConfig:Lcom/angcyo/tablayout/TabBadgeConfig;
    invoke-virtual { p0 }, Lcom/angcyo/tablayout/DslTabBadge;->getBadgePaddingBottom()I
    move-result v2
    invoke-virtual { v1, v2 }, Lcom/angcyo/tablayout/TabBadgeConfig;->setBadgePaddingBottom(I)V
  .line 120
    sget v1, Lcom/angcyo/tablayout/R$styleable;->DslTabLayout_tab_badge_text:I
    invoke-virtual { v0, v1 }, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;
    move-result-object v1
    iput-object v1, p0, Lcom/angcyo/tablayout/DslTabBadge;->xmlBadgeText:Ljava/lang/String;
  .line 123
    sget v1, Lcom/angcyo/tablayout/R$styleable;->DslTabLayout_tab_badge_text_size:I
  .line 124
    iget-object v2, p0, Lcom/angcyo/tablayout/DslTabBadge;->defaultBadgeConfig:Lcom/angcyo/tablayout/TabBadgeConfig;
    invoke-virtual { v2 }, Lcom/angcyo/tablayout/TabBadgeConfig;->getBadgeTextSize()F
    move-result v2
    float-to-int v2, v2
  .line 122
    invoke-virtual { v0, v1, v2 }, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I
    move-result v1
    int-to-float v1, v1
    invoke-virtual { p0, v1 }, Lcom/angcyo/tablayout/DslTabBadge;->setBadgeTextSize(F)V
  .line 126
    iget-object v1, p0, Lcom/angcyo/tablayout/DslTabBadge;->defaultBadgeConfig:Lcom/angcyo/tablayout/TabBadgeConfig;
    invoke-virtual { p0 }, Lcom/angcyo/tablayout/DslTabBadge;->getBadgeTextSize()F
    move-result v2
    invoke-virtual { v1, v2 }, Lcom/angcyo/tablayout/TabBadgeConfig;->setBadgeTextSize(F)V
  .line 128
    iget-object v1, p0, Lcom/angcyo/tablayout/DslTabBadge;->defaultBadgeConfig:Lcom/angcyo/tablayout/TabBadgeConfig;
  .line 130
    sget v2, Lcom/angcyo/tablayout/R$styleable;->DslTabLayout_tab_badge_anchor_child_index:I
  .line 131
    iget-object v3, p0, Lcom/angcyo/tablayout/DslTabBadge;->defaultBadgeConfig:Lcom/angcyo/tablayout/TabBadgeConfig;
    invoke-virtual { v3 }, Lcom/angcyo/tablayout/TabBadgeConfig;->getBadgeAnchorChildIndex()I
    move-result v3
  .line 129
    invoke-virtual { v0, v2, v3 }, Landroid/content/res/TypedArray;->getInteger(II)I
    move-result v2
  .line 128
    invoke-virtual { v1, v2 }, Lcom/angcyo/tablayout/TabBadgeConfig;->setBadgeAnchorChildIndex(I)V
  .line 133
    iget-object v1, p0, Lcom/angcyo/tablayout/DslTabBadge;->defaultBadgeConfig:Lcom/angcyo/tablayout/TabBadgeConfig;
  .line 134
    sget v2, Lcom/angcyo/tablayout/R$styleable;->DslTabLayout_tab_badge_ignore_child_padding:I
  .line 135
    iget-object v3, p0, Lcom/angcyo/tablayout/DslTabBadge;->defaultBadgeConfig:Lcom/angcyo/tablayout/TabBadgeConfig;
    invoke-virtual { v3 }, Lcom/angcyo/tablayout/TabBadgeConfig;->getBadgeIgnoreChildPadding()Z
    move-result v3
  .line 133
    invoke-virtual { v0, v2, v3 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result v2
    invoke-virtual { v1, v2 }, Lcom/angcyo/tablayout/TabBadgeConfig;->setBadgeIgnoreChildPadding(Z)V
  .line 138
    iget-object v1, p0, Lcom/angcyo/tablayout/DslTabBadge;->defaultBadgeConfig:Lcom/angcyo/tablayout/TabBadgeConfig;
  .line 139
    sget v2, Lcom/angcyo/tablayout/R$styleable;->DslTabLayout_tab_badge_min_width:I
  .line 140
    iget-object v3, p0, Lcom/angcyo/tablayout/DslTabBadge;->defaultBadgeConfig:Lcom/angcyo/tablayout/TabBadgeConfig;
    invoke-virtual { v3 }, Lcom/angcyo/tablayout/TabBadgeConfig;->getBadgeMinWidth()I
    move-result v3
  .line 138
    invoke-virtual { v0, v2, v3 }, Landroid/content/res/TypedArray;->getLayoutDimension(II)I
    move-result v2
    invoke-virtual { v1, v2 }, Lcom/angcyo/tablayout/TabBadgeConfig;->setBadgeMinWidth(I)V
  .line 143
    iget-object v1, p0, Lcom/angcyo/tablayout/DslTabBadge;->defaultBadgeConfig:Lcom/angcyo/tablayout/TabBadgeConfig;
  .line 144
    sget v2, Lcom/angcyo/tablayout/R$styleable;->DslTabLayout_tab_badge_min_height:I
  .line 145
    iget-object v3, p0, Lcom/angcyo/tablayout/DslTabBadge;->defaultBadgeConfig:Lcom/angcyo/tablayout/TabBadgeConfig;
    invoke-virtual { v3 }, Lcom/angcyo/tablayout/TabBadgeConfig;->getBadgeMinHeight()I
    move-result v3
  .line 143
    invoke-virtual { v0, v2, v3 }, Landroid/content/res/TypedArray;->getLayoutDimension(II)I
    move-result v2
    invoke-virtual { v1, v2 }, Lcom/angcyo/tablayout/TabBadgeConfig;->setBadgeMinHeight(I)V
  .line 148
    invoke-virtual { v0 }, Landroid/content/res/TypedArray;->recycle()V
  .line 149
    invoke-super { p0, p1, p2 }, Lcom/angcyo/tablayout/DslBadgeDrawable;->initAttribute(Landroid/content/Context;Landroid/util/AttributeSet;)V
    return-void
.end method

.method public final setXmlBadgeText(Ljava/lang/String;)V
  .registers 2
  .line 22
    iput-object p1, p0, Lcom/angcyo/tablayout/DslTabBadge;->xmlBadgeText:Ljava/lang/String;
    return-void
.end method

.method public final updateBadgeConfig(Lcom/angcyo/tablayout/TabBadgeConfig;)V
  .registers 3
    const-string v0, "badgeConfig"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 154
    invoke-virtual { p1 }, Lcom/angcyo/tablayout/TabBadgeConfig;->getBadgeSolidColor()I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/angcyo/tablayout/DslTabBadge;->setGradientSolidColor(I)V
  .line 155
    invoke-virtual { p1 }, Lcom/angcyo/tablayout/TabBadgeConfig;->getBadgeStrokeColor()I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/angcyo/tablayout/DslTabBadge;->setGradientStrokeColor(I)V
  .line 156
    invoke-virtual { p1 }, Lcom/angcyo/tablayout/TabBadgeConfig;->getBadgeStrokeWidth()I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/angcyo/tablayout/DslTabBadge;->setGradientStrokeWidth(I)V
  .line 157
    invoke-virtual { p1 }, Lcom/angcyo/tablayout/TabBadgeConfig;->getBadgeTextColor()I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/angcyo/tablayout/DslTabBadge;->setBadgeTextColor(I)V
  .line 158
    invoke-virtual { p1 }, Lcom/angcyo/tablayout/TabBadgeConfig;->getBadgeGravity()I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/angcyo/tablayout/DslTabBadge;->setBadgeGravity(I)V
  .line 159
    invoke-virtual { p1 }, Lcom/angcyo/tablayout/TabBadgeConfig;->getBadgeOffsetX()I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/angcyo/tablayout/DslTabBadge;->setBadgeOffsetX(I)V
  .line 160
    invoke-virtual { p1 }, Lcom/angcyo/tablayout/TabBadgeConfig;->getBadgeOffsetY()I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/angcyo/tablayout/DslTabBadge;->setBadgeOffsetY(I)V
  .line 161
    invoke-virtual { p1 }, Lcom/angcyo/tablayout/TabBadgeConfig;->getBadgeCircleOffsetX()I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/angcyo/tablayout/DslTabBadge;->setBadgeCircleOffsetX(I)V
  .line 162
    invoke-virtual { p1 }, Lcom/angcyo/tablayout/TabBadgeConfig;->getBadgeCircleOffsetY()I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/angcyo/tablayout/DslTabBadge;->setBadgeCircleOffsetY(I)V
  .line 163
    invoke-virtual { p1 }, Lcom/angcyo/tablayout/TabBadgeConfig;->getBadgeCircleRadius()I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/angcyo/tablayout/DslTabBadge;->setBadgeCircleRadius(I)V
  .line 164
    invoke-virtual { p1 }, Lcom/angcyo/tablayout/TabBadgeConfig;->getBadgePaddingLeft()I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/angcyo/tablayout/DslTabBadge;->setBadgePaddingLeft(I)V
  .line 165
    invoke-virtual { p1 }, Lcom/angcyo/tablayout/TabBadgeConfig;->getBadgePaddingRight()I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/angcyo/tablayout/DslTabBadge;->setBadgePaddingRight(I)V
  .line 166
    invoke-virtual { p1 }, Lcom/angcyo/tablayout/TabBadgeConfig;->getBadgePaddingTop()I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/angcyo/tablayout/DslTabBadge;->setBadgePaddingTop(I)V
  .line 167
    invoke-virtual { p1 }, Lcom/angcyo/tablayout/TabBadgeConfig;->getBadgePaddingBottom()I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/angcyo/tablayout/DslTabBadge;->setBadgePaddingBottom(I)V
  .line 168
    invoke-virtual { p1 }, Lcom/angcyo/tablayout/TabBadgeConfig;->getBadgeTextSize()F
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/angcyo/tablayout/DslTabBadge;->setBadgeTextSize(F)V
  .line 169
    invoke-virtual { p1 }, Lcom/angcyo/tablayout/TabBadgeConfig;->getBadgeRadius()I
    move-result v0
    int-to-float v0, v0
    invoke-virtual { p0, v0 }, Lcom/angcyo/tablayout/DslTabBadge;->cornerRadius(F)V
  .line 170
    invoke-virtual { p1 }, Lcom/angcyo/tablayout/TabBadgeConfig;->getBadgeMinHeight()I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/angcyo/tablayout/DslTabBadge;->setBadgeMinHeight(I)V
  .line 171
    invoke-virtual { p1 }, Lcom/angcyo/tablayout/TabBadgeConfig;->getBadgeMinWidth()I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/angcyo/tablayout/DslTabBadge;->setBadgeMinWidth(I)V
  .line 172
    invoke-virtual { p1 }, Lcom/angcyo/tablayout/TabBadgeConfig;->getBadgeText()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { p0, p1 }, Lcom/angcyo/tablayout/DslTabBadge;->setBadgeText(Ljava/lang/String;)V
    return-void
.end method
