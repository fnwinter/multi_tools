.class final synthetic Lcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitSettingFirstStepActivity$sam$androidx_lifecycle_Observer$0;
.super Ljava/lang/Object;
.implements Landroidx/lifecycle/Observer;
.implements Lkotlin/jvm/internal/FunctionAdapter;
.source "LimitSettingFirstStepActivity.kt"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitSettingFirstStepActivity;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 24
  name = null
.end annotation
.annotation runtime Lkotlin/Metadata;
  k = 3
  mv = {
    2,
    3,
    0
  }
  xi = 48
.end annotation

.field private final synthetic function:Lkotlin/jvm/functions/Function1;

.method constructor <init>(Lkotlin/jvm/functions/Function1;)V
  .registers 3
    const-string v0, "function"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitSettingFirstStepActivity$sam$androidx_lifecycle_Observer$0;->function:Lkotlin/jvm/functions/Function1;
    return-void
.end method

.method public final equals(Ljava/lang/Object;)Z
  .registers 4
    instance-of v0, p1, Landroidx/lifecycle/Observer;
    const/4 v1, 0
    if-eqz v0, :L0
    instance-of v0, p1, Lkotlin/jvm/internal/FunctionAdapter;
    if-eqz v0, :L0
    move-object v0, p0
    check-cast v0, Lkotlin/jvm/internal/FunctionAdapter;
    invoke-interface { v0 }, Lkotlin/jvm/internal/FunctionAdapter;->getFunctionDelegate()Lkotlin/Function;
    move-result-object v0
    check-cast p1, Lkotlin/jvm/internal/FunctionAdapter;
    invoke-interface { p1 }, Lkotlin/jvm/internal/FunctionAdapter;->getFunctionDelegate()Lkotlin/Function;
    move-result-object p1
    invoke-static { v0, p1 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result p1
    return p1
  :L0
    return v1
.end method

.method public final getFunctionDelegate()Lkotlin/Function;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lkotlin/Function<",
      "*>;"
    }
  .end annotation
  .registers 2
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitSettingFirstStepActivity$sam$androidx_lifecycle_Observer$0;->function:Lkotlin/jvm/functions/Function1;
    check-cast v0, Lkotlin/Function;
    return-object v0
.end method

.method public final hashCode()I
  .registers 2
    move-object v0, p0
    check-cast v0, Lkotlin/jvm/internal/FunctionAdapter;
    invoke-interface { v0 }, Lkotlin/jvm/internal/FunctionAdapter;->getFunctionDelegate()Lkotlin/Function;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Object;->hashCode()I
    move-result v0
    return v0
.end method

.method public final synthetic onChanged(Ljava/lang/Object;)V
  .registers 3
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitSettingFirstStepActivity$sam$androidx_lifecycle_Observer$0;->function:Lkotlin/jvm/functions/Function1;
    invoke-interface { v0, p1 }, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
    return-void
.end method
