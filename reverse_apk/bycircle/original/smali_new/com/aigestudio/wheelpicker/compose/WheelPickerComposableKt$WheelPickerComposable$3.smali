.class final Lcom/aigestudio/wheelpicker/compose/WheelPickerComposableKt$WheelPickerComposable$3;
.super Lkotlin/jvm/internal/Lambda;
.implements Lkotlin/jvm/functions/Function2;
.source "WheelPickerComposable.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/aigestudio/wheelpicker/compose/WheelPickerComposableKt;->WheelPickerComposable(Ljava/util/List;Landroidx/compose/ui/Modifier;ILkotlin/jvm/functions/Function3;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;II)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 24
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lkotlin/jvm/internal/Lambda;",
    "Lkotlin/jvm/functions/Function2<",
    "Landroidx/compose/runtime/Composer;",
    "Ljava/lang/Integer;",
    "Lkotlin/Unit;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  k = 3
  mv = {
    1,
    9,
    0
  }
  xi = 48
.end annotation

.field final synthetic $$changed:I

.field final synthetic $$default:I

.field final synthetic $data:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "*>;"
    }
  .end annotation
.end field

.field final synthetic $factory:Lkotlin/jvm/functions/Function1;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lkotlin/jvm/functions/Function1<",
      "Lcom/aigestudio/wheelpicker/WheelPicker;",
      "Lkotlin/Unit;",
      ">;"
    }
  .end annotation
.end field

.field final synthetic $modifier:Landroidx/compose/ui/Modifier;

.field final synthetic $onItemSelected:Lkotlin/jvm/functions/Function3;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lkotlin/jvm/functions/Function3<",
      "Lcom/aigestudio/wheelpicker/WheelPicker;",
      "Ljava/lang/Object;",
      "Ljava/lang/Integer;",
      "Lkotlin/Unit;",
      ">;"
    }
  .end annotation
.end field

.field final synthetic $selectedItemPosition:I

.method constructor <init>(Ljava/util/List;Landroidx/compose/ui/Modifier;ILkotlin/jvm/functions/Function3;Lkotlin/jvm/functions/Function1;II)V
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
      ">;II)V"
    }
  .end annotation
  .registers 8
    iput-object p1, p0, Lcom/aigestudio/wheelpicker/compose/WheelPickerComposableKt$WheelPickerComposable$3;->$data:Ljava/util/List;
    iput-object p2, p0, Lcom/aigestudio/wheelpicker/compose/WheelPickerComposableKt$WheelPickerComposable$3;->$modifier:Landroidx/compose/ui/Modifier;
    iput p3, p0, Lcom/aigestudio/wheelpicker/compose/WheelPickerComposableKt$WheelPickerComposable$3;->$selectedItemPosition:I
    iput-object p4, p0, Lcom/aigestudio/wheelpicker/compose/WheelPickerComposableKt$WheelPickerComposable$3;->$onItemSelected:Lkotlin/jvm/functions/Function3;
    iput-object p5, p0, Lcom/aigestudio/wheelpicker/compose/WheelPickerComposableKt$WheelPickerComposable$3;->$factory:Lkotlin/jvm/functions/Function1;
    iput p6, p0, Lcom/aigestudio/wheelpicker/compose/WheelPickerComposableKt$WheelPickerComposable$3;->$$changed:I
    iput p7, p0, Lcom/aigestudio/wheelpicker/compose/WheelPickerComposableKt$WheelPickerComposable$3;->$$default:I
    const/4 p1, 2
    invoke-direct { p0, p1 }, Lkotlin/jvm/internal/Lambda;-><init>(I)V
    return-void
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .registers 3
    check-cast p1, Landroidx/compose/runtime/Composer;
    check-cast p2, Ljava/lang/Number;
    invoke-virtual { p2 }, Ljava/lang/Number;->intValue()I
    move-result p2
    invoke-virtual { p0, p1, p2 }, Lcom/aigestudio/wheelpicker/compose/WheelPickerComposableKt$WheelPickerComposable$3;->invoke(Landroidx/compose/runtime/Composer;I)V
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    return-object p1
.end method

.method public final invoke(Landroidx/compose/runtime/Composer;I)V
  .registers 11
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/compose/WheelPickerComposableKt$WheelPickerComposable$3;->$data:Ljava/util/List;
    iget-object v1, p0, Lcom/aigestudio/wheelpicker/compose/WheelPickerComposableKt$WheelPickerComposable$3;->$modifier:Landroidx/compose/ui/Modifier;
    iget v2, p0, Lcom/aigestudio/wheelpicker/compose/WheelPickerComposableKt$WheelPickerComposable$3;->$selectedItemPosition:I
    iget-object v3, p0, Lcom/aigestudio/wheelpicker/compose/WheelPickerComposableKt$WheelPickerComposable$3;->$onItemSelected:Lkotlin/jvm/functions/Function3;
    iget-object v4, p0, Lcom/aigestudio/wheelpicker/compose/WheelPickerComposableKt$WheelPickerComposable$3;->$factory:Lkotlin/jvm/functions/Function1;
    iget p2, p0, Lcom/aigestudio/wheelpicker/compose/WheelPickerComposableKt$WheelPickerComposable$3;->$$changed:I
    or-int/lit8 p2, p2, 1
    invoke-static { p2 }, Landroidx/compose/runtime/RecomposeScopeImplKt;->updateChangedFlags(I)I
    move-result v6
    iget v7, p0, Lcom/aigestudio/wheelpicker/compose/WheelPickerComposableKt$WheelPickerComposable$3;->$$default:I
    move-object v5, p1
    invoke-static/range { v0 .. v7 }, Lcom/aigestudio/wheelpicker/compose/WheelPickerComposableKt;->WheelPickerComposable(Ljava/util/List;Landroidx/compose/ui/Modifier;ILkotlin/jvm/functions/Function3;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;II)V
    return-void
.end method
