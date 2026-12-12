.class public final Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment$ValueListAdapter;
.super Lcom/chad/library/adapter4/BaseQuickAdapter;
.source "ConfigDetailFragment.kt"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 17
  name = "ValueListAdapter"
.end annotation
.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment$ValueListAdapter$VH;
  }
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/chad/library/adapter4/BaseQuickAdapter<",
    "Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/TempGearBean;",
    "Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment$ValueListAdapter$VH;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000<\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0008\u0086\u0004\u0018\u00002\u0016\u0012\u0004\u0012\u00020\u0002\u0012\u000c\u0012\n0\u0003R\u00060\u0000R\u00020\u00040\u0001:\u0001\u0015B\u0015\u0012\u000c\u0010\u0005\u001a\u0008\u0012\u0004\u0012\u00020\u00020\u0006\u00a2\u0006\u0004\u0008\u0007\u0010\u0008J*\u0010\t\u001a\u00020\n2\u000e\u0010\u000b\u001a\n0\u0003R\u00060\u0000R\u00020\u00042\u0006\u0010\u000c\u001a\u00020\r2\u0008\u0010\u000e\u001a\u0004\u0018\u00010\u0002H\u0014J(\u0010\u000f\u001a\n0\u0003R\u00060\u0000R\u00020\u00042\u0006\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u0014\u001a\u00020\rH\u0014\u00a8\u0006\u0016"
  }
  d2 = {
    "Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment$ValueListAdapter;",
    "Lcom/chad/library/adapter4/BaseQuickAdapter;",
    "Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/TempGearBean;",
    "Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment$ValueListAdapter$VH;",
    "Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment;",
    "data",
    "",
    "<init>",
    "(Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment;Ljava/util/List;)V",
    "onBindViewHolder",
    "",
    "holder",
    "position",
    "",
    "item",
    "onCreateViewHolder",
    "context",
    "Landroid/content/Context;",
    "parent",
    "Landroid/view/ViewGroup;",
    "viewType",
    "VH",
    "app_ltwooGoogleRelease"
  }
  k = 1
  mv = {
    2,
    3,
    0
  }
  xi = 48
.end annotation

.field final synthetic this$0:Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment;

.method public constructor <init>(Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment;Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "+",
      "Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/TempGearBean;",
      ">;)V"
    }
  .end annotation
  .registers 4
    const-string v0, "data"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 153
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment$ValueListAdapter;->this$0:Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment;
    invoke-direct { p0, p2 }, Lcom/chad/library/adapter4/BaseQuickAdapter;-><init>(Ljava/util/List;)V
    return-void
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;ILjava/lang/Object;)V
  .registers 4
  .line 153
    check-cast p1, Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment$ValueListAdapter$VH;
    check-cast p3, Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/TempGearBean;
    invoke-virtual { p0, p1, p2, p3 }, Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment$ValueListAdapter;->onBindViewHolder(Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment$ValueListAdapter$VH;ILcom/ltwoo/estep/module/device/detail_2501/cloud_config/TempGearBean;)V
    return-void
.end method

.method protected onBindViewHolder(Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment$ValueListAdapter$VH;ILcom/ltwoo/estep/module/device/detail_2501/cloud_config/TempGearBean;)V
  .registers 8
    const-string p2, "holder"
    invoke-static { p1, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 166
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment$ValueListAdapter$VH;->getBinding()Lcom/ltwoo/estep/databinding/ItemMultiConfigValueBinding;
    move-result-object p1
  .line 167
    iget-object p2, p1, Lcom/ltwoo/estep/databinding/ItemMultiConfigValueBinding;->tvTitle:Landroid/widget/TextView;
    sget-object v0, Lkotlin/jvm/internal/StringCompanionObject;->INSTANCE:Lkotlin/jvm/internal/StringCompanionObject;
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment$ValueListAdapter;->getContext()Landroid/content/Context;
    move-result-object v0
    sget v1, Lcom/ltwoo/estep/R$string;->gear_trim_value:I
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getString(I)Ljava/lang/String;
    move-result-object v0
    const-string v1, "getString(...)"
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    new-instance v1, Lorg/json/JSONObject;
    iget-object v2, p0, Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment$ValueListAdapter;->this$0:Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment;
    invoke-virtual { v2 }, Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment;->getBean()Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/ConfigJsonBean;
    move-result-object v2
    if-eqz v2, :L0
    invoke-virtual { v2 }, Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/ConfigJsonBean;->getJsonValue()Ljava/lang/String;
    move-result-object v2
    goto :L1
  :L0
    const/4 v2, 0
  :L1
    invoke-direct { v1, v2 }, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    const-string v2, "speed"
    invoke-virtual { v1, v2 }, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I
    move-result v1
    invoke-static { p3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    iget-object v2, p3, Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/TempGearBean;->currentGear:Ljava/lang/String;
    const-string v3, "currentGear"
    invoke-static { v2, v3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { v2 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v2
    sub-int/2addr v1, v2
    const/4 v2, 1
    add-int/2addr v1, v2
    invoke-static { v1 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v1
    filled-new-array { v1 }, [Ljava/lang/Object;
    move-result-object v1
    invoke-static { v1, v2 }, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;
    move-result-object v1
    invoke-static { v0, v1 }, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v0
    const-string v1, "format(...)"
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast v0, Ljava/lang/CharSequence;
    invoke-virtual { p2, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 168
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ItemMultiConfigValueBinding;->tvValue:Landroid/widget/TextView;
    iget-object p2, p3, Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/TempGearBean;->singleFineTuningValue:Ljava/lang/String;
    check-cast p2, Ljava/lang/CharSequence;
    invoke-virtual { p1, p2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    return-void
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/content/Context;Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
  .registers 4
  .line 153
    invoke-virtual { p0, p1, p2, p3 }, Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment$ValueListAdapter;->onCreateViewHolder(Landroid/content/Context;Landroid/view/ViewGroup;I)Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment$ValueListAdapter$VH;
    move-result-object p1
    check-cast p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    return-object p1
.end method

.method protected onCreateViewHolder(Landroid/content/Context;Landroid/view/ViewGroup;I)Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment$ValueListAdapter$VH;
  .registers 10
    const-string p3, "context"
    invoke-static { p1, p3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string p1, "parent"
    invoke-static { p2, p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 177
    new-instance v0, Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment$ValueListAdapter$VH;
    const/4 v4, 2
    const/4 v5, 0
    const/4 v3, 0
    move-object v1, p0
    move-object v2, p2
    invoke-direct/range { v0 .. v5 }, Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment$ValueListAdapter$VH;-><init>(Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment$ValueListAdapter;Landroid/view/ViewGroup;Lcom/ltwoo/estep/databinding/ItemMultiConfigValueBinding;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    return-object v0
.end method
