.class final Lcom/angcyo/tablayout/DslTabBorder$updateItemBackground$drawable$1;
.super Lkotlin/jvm/internal/Lambda;
.implements Lkotlin/jvm/functions/Function1;
.source "DslTabBorder.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/angcyo/tablayout/DslTabBorder;->updateItemBackground(Lcom/angcyo/tablayout/DslTabLayout;Landroid/view/View;IZ)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 24
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lkotlin/jvm/internal/Lambda;",
    "Lkotlin/jvm/functions/Function1<",
    "Lcom/angcyo/tablayout/DslGradientDrawable;",
    "Lkotlin/Unit;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u000c\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0000\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n\u00a2\u0006\u0002\u0008\u0003"
  }
  d2 = {
    "<anonymous>",
    "",
    "Lcom/angcyo/tablayout/DslGradientDrawable;",
    "invoke"
  }
  k = 3
  mv = {
    1,
    9,
    0
  }
  xi = 48
.end annotation

.field final synthetic $isFirst:Z

.field final synthetic $isLast:Z

.field final synthetic $tabLayout:Lcom/angcyo/tablayout/DslTabLayout;

.field final synthetic this$0:Lcom/angcyo/tablayout/DslTabBorder;

.method constructor <init>(Lcom/angcyo/tablayout/DslTabBorder;Lcom/angcyo/tablayout/DslTabLayout;ZZ)V
  .registers 5
    iput-object p1, p0, Lcom/angcyo/tablayout/DslTabBorder$updateItemBackground$drawable$1;->this$0:Lcom/angcyo/tablayout/DslTabBorder;
    iput-object p2, p0, Lcom/angcyo/tablayout/DslTabBorder$updateItemBackground$drawable$1;->$tabLayout:Lcom/angcyo/tablayout/DslTabLayout;
    iput-boolean p3, p0, Lcom/angcyo/tablayout/DslTabBorder$updateItemBackground$drawable$1;->$isFirst:Z
    iput-boolean p4, p0, Lcom/angcyo/tablayout/DslTabBorder$updateItemBackground$drawable$1;->$isLast:Z
    const/4 p1, 1
    invoke-direct { p0, p1 }, Lkotlin/jvm/internal/Lambda;-><init>(I)V
    return-void
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
  .registers 2
  .line 181
    check-cast p1, Lcom/angcyo/tablayout/DslGradientDrawable;
    invoke-virtual { p0, p1 }, Lcom/angcyo/tablayout/DslTabBorder$updateItemBackground$drawable$1;->invoke(Lcom/angcyo/tablayout/DslGradientDrawable;)V
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    return-object p1
.end method

.method public final invoke(Lcom/angcyo/tablayout/DslGradientDrawable;)V
  .registers 16
    const-string v0, "$this$configDrawable"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 182
    iget-object v0, p0, Lcom/angcyo/tablayout/DslTabBorder$updateItemBackground$drawable$1;->this$0:Lcom/angcyo/tablayout/DslTabBorder;
    invoke-virtual { v0 }, Lcom/angcyo/tablayout/DslTabBorder;->getBorderBackgroundWidthOffset()I
    move-result v0
    invoke-virtual { p1, v0 }, Lcom/angcyo/tablayout/DslGradientDrawable;->setGradientWidthOffset(I)V
  .line 183
    iget-object v0, p0, Lcom/angcyo/tablayout/DslTabBorder$updateItemBackground$drawable$1;->this$0:Lcom/angcyo/tablayout/DslTabBorder;
    invoke-virtual { v0 }, Lcom/angcyo/tablayout/DslTabBorder;->getBorderBackgroundHeightOffset()I
    move-result v0
    invoke-virtual { p1, v0 }, Lcom/angcyo/tablayout/DslGradientDrawable;->setGradientHeightOffset(I)V
  .line 186
    iget-object v0, p0, Lcom/angcyo/tablayout/DslTabBorder$updateItemBackground$drawable$1;->this$0:Lcom/angcyo/tablayout/DslTabBorder;
    invoke-virtual { v0 }, Lcom/angcyo/tablayout/DslTabBorder;->getBorderItemBackgroundSolidColor()Ljava/lang/Integer;
    move-result-object v0
    if-eqz v0, :L0
    invoke-virtual { v0 }, Ljava/lang/Integer;->intValue()I
    move-result v0
    goto :L1
  :L0
    iget-object v0, p0, Lcom/angcyo/tablayout/DslTabBorder$updateItemBackground$drawable$1;->this$0:Lcom/angcyo/tablayout/DslTabBorder;
    invoke-virtual { v0 }, Lcom/angcyo/tablayout/DslTabBorder;->getGradientStrokeColor()I
    move-result v0
  :L1
  .line 185
    invoke-virtual { p1, v0 }, Lcom/angcyo/tablayout/DslGradientDrawable;->setGradientSolidColor(I)V
  .line 187
    iget-object v0, p0, Lcom/angcyo/tablayout/DslTabBorder$updateItemBackground$drawable$1;->$tabLayout:Lcom/angcyo/tablayout/DslTabLayout;
    invoke-virtual { v0 }, Lcom/angcyo/tablayout/DslTabLayout;->getItemEnableSelector()Z
    move-result v0
    if-nez v0, :L2
  .line 188
    iget-object v0, p0, Lcom/angcyo/tablayout/DslTabBorder$updateItemBackground$drawable$1;->this$0:Lcom/angcyo/tablayout/DslTabBorder;
    invoke-virtual { v0 }, Lcom/angcyo/tablayout/DslTabBorder;->getBorderItemBackgroundSolidDisableColor()Ljava/lang/Integer;
    move-result-object v0
    if-eqz v0, :L2
  .line 189
    iget-object v0, p0, Lcom/angcyo/tablayout/DslTabBorder$updateItemBackground$drawable$1;->this$0:Lcom/angcyo/tablayout/DslTabBorder;
    invoke-virtual { v0 }, Lcom/angcyo/tablayout/DslTabBorder;->getBorderItemBackgroundSolidDisableColor()Ljava/lang/Integer;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { v0 }, Ljava/lang/Integer;->intValue()I
    move-result v0
    invoke-virtual { p1, v0 }, Lcom/angcyo/tablayout/DslGradientDrawable;->setGradientSolidColor(I)V
  :L2
  .line 193
    iget-object v0, p0, Lcom/angcyo/tablayout/DslTabBorder$updateItemBackground$drawable$1;->this$0:Lcom/angcyo/tablayout/DslTabBorder;
    invoke-virtual { v0 }, Lcom/angcyo/tablayout/DslTabBorder;->getBorderItemBackgroundGradientColors()[I
    move-result-object v0
    invoke-virtual { p1, v0 }, Lcom/angcyo/tablayout/DslGradientDrawable;->setGradientColors([I)V
  .line 195
    iget-boolean v0, p0, Lcom/angcyo/tablayout/DslTabBorder$updateItemBackground$drawable$1;->$isFirst:Z
    if-eqz v0, :L3
    iget-boolean v0, p0, Lcom/angcyo/tablayout/DslTabBorder$updateItemBackground$drawable$1;->$isLast:Z
    if-nez v0, :L4
  :L3
    iget-object v0, p0, Lcom/angcyo/tablayout/DslTabBorder$updateItemBackground$drawable$1;->this$0:Lcom/angcyo/tablayout/DslTabBorder;
    invoke-virtual { v0 }, Lcom/angcyo/tablayout/DslTabBorder;->getBorderKeepItemRadius()Z
    move-result v0
    if-eqz v0, :L5
  :L4
  .line 197
    iget-object v0, p0, Lcom/angcyo/tablayout/DslTabBorder$updateItemBackground$drawable$1;->this$0:Lcom/angcyo/tablayout/DslTabBorder;
    invoke-virtual { v0 }, Lcom/angcyo/tablayout/DslTabBorder;->getGradientRadii()[F
    move-result-object v0
    invoke-virtual { p1, v0 }, Lcom/angcyo/tablayout/DslGradientDrawable;->setGradientRadii([F)V
    return-void
  :L5
  .line 198
    iget-boolean v0, p0, Lcom/angcyo/tablayout/DslTabBorder$updateItemBackground$drawable$1;->$isFirst:Z
    const/16 v1, 8
    const/4 v2, 7
    const/4 v3, 6
    const/4 v4, 5
    const/4 v5, 4
    const/4 v6, 3
    const/4 v7, 2
    const/4 v8, 1
    const/4 v9, 0
    const/4 v10, 0
    if-eqz v0, :L8
  .line 199
    iget-object v0, p0, Lcom/angcyo/tablayout/DslTabBorder$updateItemBackground$drawable$1;->$tabLayout:Lcom/angcyo/tablayout/DslTabLayout;
    invoke-virtual { v0 }, Lcom/angcyo/tablayout/DslTabLayout;->isHorizontal()Z
    move-result v0
    if-eqz v0, :L7
  .line 200
    iget-object v0, p0, Lcom/angcyo/tablayout/DslTabBorder$updateItemBackground$drawable$1;->$tabLayout:Lcom/angcyo/tablayout/DslTabLayout;
    invoke-virtual { v0 }, Lcom/angcyo/tablayout/DslTabLayout;->isLayoutRtl()Z
    move-result v0
    if-eqz v0, :L6
  .line 204
    iget-object v0, p0, Lcom/angcyo/tablayout/DslTabBorder$updateItemBackground$drawable$1;->this$0:Lcom/angcyo/tablayout/DslTabBorder;
    invoke-virtual { v0 }, Lcom/angcyo/tablayout/DslTabBorder;->getGradientRadii()[F
    move-result-object v0
    aget v0, v0, v7
  .line 205
    iget-object v11, p0, Lcom/angcyo/tablayout/DslTabBorder$updateItemBackground$drawable$1;->this$0:Lcom/angcyo/tablayout/DslTabBorder;
    invoke-virtual { v11 }, Lcom/angcyo/tablayout/DslTabBorder;->getGradientRadii()[F
    move-result-object v11
    aget v11, v11, v6
  .line 206
    iget-object v12, p0, Lcom/angcyo/tablayout/DslTabBorder$updateItemBackground$drawable$1;->this$0:Lcom/angcyo/tablayout/DslTabBorder;
    invoke-virtual { v12 }, Lcom/angcyo/tablayout/DslTabBorder;->getGradientRadii()[F
    move-result-object v12
    aget v12, v12, v5
  .line 207
    iget-object v13, p0, Lcom/angcyo/tablayout/DslTabBorder$updateItemBackground$drawable$1;->this$0:Lcom/angcyo/tablayout/DslTabBorder;
    invoke-virtual { v13 }, Lcom/angcyo/tablayout/DslTabBorder;->getGradientRadii()[F
    move-result-object v13
    aget v13, v13, v4
  .line 209
    new-array v1, v1, [F
    aput v10, v1, v9
    aput v10, v1, v8
    aput v0, v1, v7
    aput v11, v1, v6
    aput v12, v1, v5
    aput v13, v1, v4
    aput v10, v1, v3
    aput v10, v1, v2
  .line 201
    invoke-virtual { p1, v1 }, Lcom/angcyo/tablayout/DslGradientDrawable;->setGradientRadii([F)V
    return-void
  :L6
  .line 213
    iget-object v0, p0, Lcom/angcyo/tablayout/DslTabBorder$updateItemBackground$drawable$1;->this$0:Lcom/angcyo/tablayout/DslTabBorder;
    invoke-virtual { v0 }, Lcom/angcyo/tablayout/DslTabBorder;->getGradientRadii()[F
    move-result-object v0
    aget v0, v0, v9
  .line 214
    iget-object v11, p0, Lcom/angcyo/tablayout/DslTabBorder$updateItemBackground$drawable$1;->this$0:Lcom/angcyo/tablayout/DslTabBorder;
    invoke-virtual { v11 }, Lcom/angcyo/tablayout/DslTabBorder;->getGradientRadii()[F
    move-result-object v11
    aget v11, v11, v8
  .line 219
    iget-object v12, p0, Lcom/angcyo/tablayout/DslTabBorder$updateItemBackground$drawable$1;->this$0:Lcom/angcyo/tablayout/DslTabBorder;
    invoke-virtual { v12 }, Lcom/angcyo/tablayout/DslTabBorder;->getGradientRadii()[F
    move-result-object v12
    aget v12, v12, v3
  .line 220
    iget-object v13, p0, Lcom/angcyo/tablayout/DslTabBorder$updateItemBackground$drawable$1;->this$0:Lcom/angcyo/tablayout/DslTabBorder;
    invoke-virtual { v13 }, Lcom/angcyo/tablayout/DslTabBorder;->getGradientRadii()[F
    move-result-object v13
    aget v13, v13, v2
    new-array v1, v1, [F
    aput v0, v1, v9
    aput v11, v1, v8
    aput v10, v1, v7
    aput v10, v1, v6
    aput v10, v1, v5
    aput v10, v1, v4
    aput v12, v1, v3
    aput v13, v1, v2
  .line 212
    invoke-virtual { p1, v1 }, Lcom/angcyo/tablayout/DslGradientDrawable;->setGradientRadii([F)V
    return-void
  :L7
  .line 225
    iget-object v0, p0, Lcom/angcyo/tablayout/DslTabBorder$updateItemBackground$drawable$1;->this$0:Lcom/angcyo/tablayout/DslTabBorder;
    invoke-virtual { v0 }, Lcom/angcyo/tablayout/DslTabBorder;->getGradientRadii()[F
    move-result-object v0
    aget v0, v0, v9
  .line 226
    iget-object v11, p0, Lcom/angcyo/tablayout/DslTabBorder$updateItemBackground$drawable$1;->this$0:Lcom/angcyo/tablayout/DslTabBorder;
    invoke-virtual { v11 }, Lcom/angcyo/tablayout/DslTabBorder;->getGradientRadii()[F
    move-result-object v11
    aget v11, v11, v8
  .line 227
    iget-object v12, p0, Lcom/angcyo/tablayout/DslTabBorder$updateItemBackground$drawable$1;->this$0:Lcom/angcyo/tablayout/DslTabBorder;
    invoke-virtual { v12 }, Lcom/angcyo/tablayout/DslTabBorder;->getGradientRadii()[F
    move-result-object v12
    aget v12, v12, v7
  .line 228
    iget-object v13, p0, Lcom/angcyo/tablayout/DslTabBorder$updateItemBackground$drawable$1;->this$0:Lcom/angcyo/tablayout/DslTabBorder;
    invoke-virtual { v13 }, Lcom/angcyo/tablayout/DslTabBorder;->getGradientRadii()[F
    move-result-object v13
    aget v13, v13, v6
  .line 232
    new-array v1, v1, [F
    aput v0, v1, v9
    aput v11, v1, v8
    aput v12, v1, v7
    aput v13, v1, v6
    aput v10, v1, v5
    aput v10, v1, v4
    aput v10, v1, v3
    aput v10, v1, v2
  .line 224
    invoke-virtual { p1, v1 }, Lcom/angcyo/tablayout/DslGradientDrawable;->setGradientRadii([F)V
    return-void
  :L8
  .line 235
    iget-boolean v0, p0, Lcom/angcyo/tablayout/DslTabBorder$updateItemBackground$drawable$1;->$isLast:Z
    if-eqz v0, :L11
  .line 236
    iget-object v0, p0, Lcom/angcyo/tablayout/DslTabBorder$updateItemBackground$drawable$1;->$tabLayout:Lcom/angcyo/tablayout/DslTabLayout;
    invoke-virtual { v0 }, Lcom/angcyo/tablayout/DslTabLayout;->isHorizontal()Z
    move-result v0
    if-eqz v0, :L10
  .line 237
    iget-object v0, p0, Lcom/angcyo/tablayout/DslTabBorder$updateItemBackground$drawable$1;->$tabLayout:Lcom/angcyo/tablayout/DslTabLayout;
    invoke-virtual { v0 }, Lcom/angcyo/tablayout/DslTabLayout;->isLayoutRtl()Z
    move-result v0
    if-eqz v0, :L9
  .line 239
    iget-object v0, p0, Lcom/angcyo/tablayout/DslTabBorder$updateItemBackground$drawable$1;->this$0:Lcom/angcyo/tablayout/DslTabBorder;
    invoke-virtual { v0 }, Lcom/angcyo/tablayout/DslTabBorder;->getGradientRadii()[F
    move-result-object v0
    aget v0, v0, v9
  .line 240
    iget-object v11, p0, Lcom/angcyo/tablayout/DslTabBorder$updateItemBackground$drawable$1;->this$0:Lcom/angcyo/tablayout/DslTabBorder;
    invoke-virtual { v11 }, Lcom/angcyo/tablayout/DslTabBorder;->getGradientRadii()[F
    move-result-object v11
    aget v11, v11, v8
  .line 245
    iget-object v12, p0, Lcom/angcyo/tablayout/DslTabBorder$updateItemBackground$drawable$1;->this$0:Lcom/angcyo/tablayout/DslTabBorder;
    invoke-virtual { v12 }, Lcom/angcyo/tablayout/DslTabBorder;->getGradientRadii()[F
    move-result-object v12
    aget v12, v12, v3
  .line 246
    iget-object v13, p0, Lcom/angcyo/tablayout/DslTabBorder$updateItemBackground$drawable$1;->this$0:Lcom/angcyo/tablayout/DslTabBorder;
    invoke-virtual { v13 }, Lcom/angcyo/tablayout/DslTabBorder;->getGradientRadii()[F
    move-result-object v13
    aget v13, v13, v2
    new-array v1, v1, [F
    aput v0, v1, v9
    aput v11, v1, v8
    aput v10, v1, v7
    aput v10, v1, v6
    aput v10, v1, v5
    aput v10, v1, v4
    aput v12, v1, v3
    aput v13, v1, v2
  .line 238
    invoke-virtual { p1, v1 }, Lcom/angcyo/tablayout/DslGradientDrawable;->setGradientRadii([F)V
    return-void
  :L9
  .line 252
    iget-object v0, p0, Lcom/angcyo/tablayout/DslTabBorder$updateItemBackground$drawable$1;->this$0:Lcom/angcyo/tablayout/DslTabBorder;
    invoke-virtual { v0 }, Lcom/angcyo/tablayout/DslTabBorder;->getGradientRadii()[F
    move-result-object v0
    aget v0, v0, v7
  .line 253
    iget-object v11, p0, Lcom/angcyo/tablayout/DslTabBorder$updateItemBackground$drawable$1;->this$0:Lcom/angcyo/tablayout/DslTabBorder;
    invoke-virtual { v11 }, Lcom/angcyo/tablayout/DslTabBorder;->getGradientRadii()[F
    move-result-object v11
    aget v11, v11, v6
  .line 254
    iget-object v12, p0, Lcom/angcyo/tablayout/DslTabBorder$updateItemBackground$drawable$1;->this$0:Lcom/angcyo/tablayout/DslTabBorder;
    invoke-virtual { v12 }, Lcom/angcyo/tablayout/DslTabBorder;->getGradientRadii()[F
    move-result-object v12
    aget v12, v12, v5
  .line 255
    iget-object v13, p0, Lcom/angcyo/tablayout/DslTabBorder$updateItemBackground$drawable$1;->this$0:Lcom/angcyo/tablayout/DslTabBorder;
    invoke-virtual { v13 }, Lcom/angcyo/tablayout/DslTabBorder;->getGradientRadii()[F
    move-result-object v13
    aget v13, v13, v4
  .line 257
    new-array v1, v1, [F
    aput v10, v1, v9
    aput v10, v1, v8
    aput v0, v1, v7
    aput v11, v1, v6
    aput v12, v1, v5
    aput v13, v1, v4
    aput v10, v1, v3
    aput v10, v1, v2
  .line 249
    invoke-virtual { p1, v1 }, Lcom/angcyo/tablayout/DslGradientDrawable;->setGradientRadii([F)V
    return-void
  :L10
  .line 266
    iget-object v0, p0, Lcom/angcyo/tablayout/DslTabBorder$updateItemBackground$drawable$1;->this$0:Lcom/angcyo/tablayout/DslTabBorder;
    invoke-virtual { v0 }, Lcom/angcyo/tablayout/DslTabBorder;->getGradientRadii()[F
    move-result-object v0
    aget v0, v0, v5
  .line 267
    iget-object v11, p0, Lcom/angcyo/tablayout/DslTabBorder$updateItemBackground$drawable$1;->this$0:Lcom/angcyo/tablayout/DslTabBorder;
    invoke-virtual { v11 }, Lcom/angcyo/tablayout/DslTabBorder;->getGradientRadii()[F
    move-result-object v11
    aget v11, v11, v4
  .line 268
    iget-object v12, p0, Lcom/angcyo/tablayout/DslTabBorder$updateItemBackground$drawable$1;->this$0:Lcom/angcyo/tablayout/DslTabBorder;
    invoke-virtual { v12 }, Lcom/angcyo/tablayout/DslTabBorder;->getGradientRadii()[F
    move-result-object v12
    aget v12, v12, v3
  .line 269
    iget-object v13, p0, Lcom/angcyo/tablayout/DslTabBorder$updateItemBackground$drawable$1;->this$0:Lcom/angcyo/tablayout/DslTabBorder;
    invoke-virtual { v13 }, Lcom/angcyo/tablayout/DslTabBorder;->getGradientRadii()[F
    move-result-object v13
    aget v13, v13, v2
    new-array v1, v1, [F
    aput v10, v1, v9
    aput v10, v1, v8
    aput v10, v1, v7
    aput v10, v1, v6
    aput v0, v1, v5
    aput v11, v1, v4
    aput v12, v1, v3
    aput v13, v1, v2
  .line 261
    invoke-virtual { p1, v1 }, Lcom/angcyo/tablayout/DslGradientDrawable;->setGradientRadii([F)V
  :L11
    return-void
.end method
