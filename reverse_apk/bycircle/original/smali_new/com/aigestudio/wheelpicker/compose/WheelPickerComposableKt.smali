.class public final Lcom/aigestudio/wheelpicker/compose/WheelPickerComposableKt;
.super Ljava/lang/Object;
.source "WheelPickerComposable.kt"

.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000>\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010 \n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u001a\u009d\u0001\u0010\u0000\u001a\u00020\u00012\n\u0010\u0002\u001a\u0006\u0012\u0002\u0008\u00030\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00072Q\u0008\u0002\u0010\u0008\u001aK\u0012\u0013\u0012\u00110\n\u00a2\u0006\u000c\u0008\u000b\u0012\u0008\u0008\u000c\u0012\u0004\u0008\u0008(\r\u0012\u0015\u0012\u0013\u0018\u00010\u000e\u00a2\u0006\u000c\u0008\u000b\u0012\u0008\u0008\u000c\u0012\u0004\u0008\u0008(\u0002\u0012\u0013\u0012\u00110\u0007\u00a2\u0006\u000c\u0008\u000b\u0012\u0008\u0008\u000c\u0012\u0004\u0008\u0008(\u000f\u0012\u0004\u0012\u00020\u0001\u0018\u00010\t2\u001b\u0008\u0002\u0010\u0010\u001a\u0015\u0012\u0004\u0012\u00020\n\u0012\u0004\u0012\u00020\u0001\u0018\u00010\u0011\u00a2\u0006\u0002\u0008\u0012H\u0007\u00a2\u0006\u0002\u0010\u0013\u00a8\u0006\u0014"
  }
  d2 = {
    "WheelPickerComposable",
    "",
    "data",
    "",
    "modifier",
    "Landroidx/compose/ui/Modifier;",
    "selectedItemPosition",
    "",
    "onItemSelected",
    "Lkotlin/Function3;",
    "Lcom/aigestudio/wheelpicker/WheelPicker;",
    "Lkotlin/ParameterName;",
    "name",
    "picker",
    "",
    "position",
    "factory",
    "Lkotlin/Function1;",
    "Lkotlin/ExtensionFunctionType;",
    "(Ljava/util/List;Landroidx/compose/ui/Modifier;ILkotlin/jvm/functions/Function3;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;II)V",
    "WheelPicker_release"
  }
  k = 2
  mv = {
    1,
    9,
    0
  }
  xi = 48
.end annotation

.method public final static WheelPickerComposable(Ljava/util/List;Landroidx/compose/ui/Modifier;ILkotlin/jvm/functions/Function3;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;II)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "*>;",
      "Landroidx/compose/ui/Modifier;",
      "I",
      "Lkotlin/jvm/functions/Function3<",
      "-",
      "Lcom/aigestudio/wheelpicker/WheelPicker;",
      "Ljava/lang/Object;",
      "-",
      "Ljava/lang/Integer;",
      "Lkotlin/Unit;",
      ">;",
      "Lkotlin/jvm/functions/Function1<",
      "-",
      "Lcom/aigestudio/wheelpicker/WheelPicker;",
      "Lkotlin/Unit;",
      ">;",
      "Landroidx/compose/runtime/Composer;",
      "II)V"
    }
  .end annotation
  .registers 21
    move/from16 v6, p6
    const-string v0, "data"
    invoke-static { p0, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const v0, -912099566
    move-object/from16 v1, p5
  .line 24
    invoke-interface { v1, v0 }, Landroidx/compose/runtime/Composer;->startRestartGroup(I)Landroidx/compose/runtime/Composer;
    move-result-object v10
    and-int/lit8 v1, p7, 2
    if-eqz v1, :L0
  .line 20
    sget-object p1, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;
    check-cast p1, Landroidx/compose/ui/Modifier;
  :L0
    move-object v8, p1
    and-int/lit8 p1, p7, 4
    if-eqz p1, :L1
    const/4 p2, 0
  :L1
    move v3, p2
    and-int/lit8 p1, p7, 8
    const/4 p2, 0
    if-eqz p1, :L2
    move-object v4, p2
    goto :L3
  :L2
    move-object/from16 v4, p3
  :L3
    and-int/lit8 p1, p7, 16
    if-eqz p1, :L4
    move-object v5, p2
    goto :L5
  :L4
    move-object/from16 v5, p4
  :L5
  .line 23
    invoke-static { }, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z
    move-result p1
    if-eqz p1, :L6
    const/4 p1, -1
    const-string p2, "com.aigestudio.wheelpicker.compose.WheelPickerComposable (WheelPickerComposable.kt:23)"
  .line 24
    invoke-static { v0, v6, p1, p2 }, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V
  :L6
  .line 25
    new-instance p1, Lcom/aigestudio/wheelpicker/compose/WheelPickerComposableKt$WheelPickerComposable$1;
    invoke-direct { p1, p0, v3, v5, v4 }, Lcom/aigestudio/wheelpicker/compose/WheelPickerComposableKt$WheelPickerComposable$1;-><init>(Ljava/util/List;ILkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function3;)V
    move-object v7, p1
    check-cast v7, Lkotlin/jvm/functions/Function1;
    new-instance p1, Lcom/aigestudio/wheelpicker/compose/WheelPickerComposableKt$WheelPickerComposable$2;
    invoke-direct { p1, p0, v3 }, Lcom/aigestudio/wheelpicker/compose/WheelPickerComposableKt$WheelPickerComposable$2;-><init>(Ljava/util/List;I)V
    move-object v9, p1
    check-cast v9, Lkotlin/jvm/functions/Function1;
    and-int/lit8 v11, v6, 112
    const/4 v12, 0
    invoke-static/range { v7 .. v12 }, Landroidx/compose/ui/viewinterop/AndroidView_androidKt;->AndroidView(Lkotlin/jvm/functions/Function1;Landroidx/compose/ui/Modifier;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;II)V
    invoke-static { }, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z
    move-result p1
    if-eqz p1, :L7
    invoke-static { }, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V
  :L7
    invoke-interface { v10 }, Landroidx/compose/runtime/Composer;->endRestartGroup()Landroidx/compose/runtime/ScopeUpdateScope;
    move-result-object p1
    if-eqz p1, :L8
    new-instance v0, Lcom/aigestudio/wheelpicker/compose/WheelPickerComposableKt$WheelPickerComposable$3;
    move-object v1, p0
    move/from16 v7, p7
    move-object v2, v8
    invoke-direct/range { v0 .. v7 }, Lcom/aigestudio/wheelpicker/compose/WheelPickerComposableKt$WheelPickerComposable$3;-><init>(Ljava/util/List;Landroidx/compose/ui/Modifier;ILkotlin/jvm/functions/Function3;Lkotlin/jvm/functions/Function1;II)V
    check-cast v0, Lkotlin/jvm/functions/Function2;
    invoke-interface { p1, v0 }, Landroidx/compose/runtime/ScopeUpdateScope;->updateScope(Lkotlin/jvm/functions/Function2;)V
  :L8
    return-void
.end method
