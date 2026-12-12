.class public final Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity$FunctionAdapter;
.super Lcom/chad/library/adapter4/BaseQuickAdapter;
.source "Detail5500Activity.kt"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 17
  name = "FunctionAdapter"
.end annotation
.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity$FunctionAdapter$VH;
  }
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/chad/library/adapter4/BaseQuickAdapter<",
    "Lcom/ltwoo/estep/module/device/detail_2901/ShifterFunBean;",
    "Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity$FunctionAdapter$VH;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000<\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010!\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0008\u0086\u0004\u0018\u00002\u0016\u0012\u0004\u0012\u00020\u0002\u0012\u000c\u0012\n0\u0003R\u00060\u0000R\u00020\u00040\u0001:\u0001\u0015B\u0015\u0012\u000c\u0010\u0005\u001a\u0008\u0012\u0004\u0012\u00020\u00020\u0006\u00a2\u0006\u0004\u0008\u0007\u0010\u0008J*\u0010\t\u001a\u00020\n2\u000e\u0010\u000b\u001a\n0\u0003R\u00060\u0000R\u00020\u00042\u0006\u0010\u000c\u001a\u00020\r2\u0008\u0010\u000e\u001a\u0004\u0018\u00010\u0002H\u0014J(\u0010\u000f\u001a\n0\u0003R\u00060\u0000R\u00020\u00042\u0006\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u0014\u001a\u00020\rH\u0014\u00a8\u0006\u0016"
  }
  d2 = {
    "Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity$FunctionAdapter;",
    "Lcom/chad/library/adapter4/BaseQuickAdapter;",
    "Lcom/ltwoo/estep/module/device/detail_2901/ShifterFunBean;",
    "Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity$FunctionAdapter$VH;",
    "Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity;",
    "data",
    "",
    "<init>",
    "(Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity;Ljava/util/List;)V",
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

.field final synthetic this$0:Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity;

.method public static synthetic $r8$lambda$3UoNwAR3cz47kwoOICkif2PTS9Q(Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity;Lcom/ltwoo/estep/module/device/detail_2901/ShifterFunBean;Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity$FunctionAdapter$VH;Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity$FunctionAdapter;Landroid/view/View;)V
  .registers 5
    invoke-static { p0, p1, p2, p3, p4 }, Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity$FunctionAdapter;->onBindViewHolder$lambda$0(Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity;Lcom/ltwoo/estep/module/device/detail_2901/ShifterFunBean;Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity$FunctionAdapter$VH;Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity$FunctionAdapter;Landroid/view/View;)V
    return-void
.end method

.method public constructor <init>(Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity;Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lcom/ltwoo/estep/module/device/detail_2901/ShifterFunBean;",
      ">;)V"
    }
  .end annotation
  .registers 4
    const-string v0, "data"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 438
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity$FunctionAdapter;->this$0:Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity;
    invoke-direct { p0, p2 }, Lcom/chad/library/adapter4/BaseQuickAdapter;-><init>(Ljava/util/List;)V
    return-void
.end method

.method private final static onBindViewHolder$lambda$0(Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity;Lcom/ltwoo/estep/module/device/detail_2901/ShifterFunBean;Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity$FunctionAdapter$VH;Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity$FunctionAdapter;Landroid/view/View;)V
  .registers 12
  .line 451
    new-instance v1, Ljava/util/ArrayList;
    invoke-direct { v1 }, Ljava/util/ArrayList;-><init>()V
  .line 453
    const-string/jumbo p4, "\u70b9\u52a8\u8c03\u8282"
    invoke-virtual { v1, p4 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  .line 454
    const-string/jumbo p4, "\u6301\u7eed\u8c03\u8282"
    invoke-virtual { v1, p4 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  .line 456
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->build()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p4
  .line 457
    sget v0, Lcom/ltwoo/estep/R$color;->dialogMaskColor:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity;->getColor(I)I
    move-result v0
    invoke-virtual { p4, v0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setMaskColor(I)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p4
  .line 458
    sget v6, Lcom/ltwoo/estep/R$layout;->dialog_menu:I
    new-instance v0, Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity$FunctionAdapter$onBindViewHolder$1$1;
    move-object v2, p0
    move-object v3, p1
    move-object v4, p2
    move-object v5, p3
    invoke-direct/range { v0 .. v6 }, Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity$FunctionAdapter$onBindViewHolder$1$1;-><init>(Ljava/util/ArrayList;Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity;Lcom/ltwoo/estep/module/device/detail_2901/ShifterFunBean;Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity$FunctionAdapter$VH;Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity$FunctionAdapter;I)V
    check-cast v0, Lcom/kongzue/dialogx/interfaces/OnBindView;
    invoke-virtual { p4, v0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setCustomView(Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p0
  .line 506
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->show()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    return-void
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;ILjava/lang/Object;)V
  .registers 4
  .line 438
    check-cast p1, Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity$FunctionAdapter$VH;
    check-cast p3, Lcom/ltwoo/estep/module/device/detail_2901/ShifterFunBean;
    invoke-virtual { p0, p1, p2, p3 }, Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity$FunctionAdapter;->onBindViewHolder(Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity$FunctionAdapter$VH;ILcom/ltwoo/estep/module/device/detail_2901/ShifterFunBean;)V
    return-void
.end method

.method protected onBindViewHolder(Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity$FunctionAdapter$VH;ILcom/ltwoo/estep/module/device/detail_2901/ShifterFunBean;)V
  .registers 6
    const-string p2, "holder"
    invoke-static { p1, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 446
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity$FunctionAdapter$VH;->getBinding()Lcom/ltwoo/estep/databinding/ItemDeviceFunctionBinding;
    move-result-object p2
  .line 447
    iget-object v0, p2, Lcom/ltwoo/estep/databinding/ItemDeviceFunctionBinding;->tvTitle:Landroid/widget/TextView;
    invoke-static { p3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    iget-object v1, p3, Lcom/ltwoo/estep/module/device/detail_2901/ShifterFunBean;->title:Ljava/lang/String;
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 448
    iget-object v0, p2, Lcom/ltwoo/estep/databinding/ItemDeviceFunctionBinding;->tvNum:Landroid/widget/TextView;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity$FunctionAdapter$VH;->getBindingAdapterPosition()I
    move-result v1
    if-nez v1, :L0
    const-string v1, "A"
    goto :L1
  :L0
    const-string v1, "B"
  :L1
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 449
    iget-object p2, p2, Lcom/ltwoo/estep/databinding/ItemDeviceFunctionBinding;->imageView19:Landroid/widget/ImageView;
    sget v0, Lcom/ltwoo/estep/R$drawable;->manage_17:I
    invoke-virtual { p2, v0 }, Landroid/widget/ImageView;->setImageResource(I)V
  .line 450
    iget-object p2, p1, Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity$FunctionAdapter$VH;->itemView:Landroid/view/View;
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity$FunctionAdapter;->this$0:Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity;
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity$FunctionAdapter$$ExternalSyntheticLambda0;
    invoke-direct { v1, v0, p3, p1, p0 }, Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity$FunctionAdapter$$ExternalSyntheticLambda0;-><init>(Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity;Lcom/ltwoo/estep/module/device/detail_2901/ShifterFunBean;Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity$FunctionAdapter$VH;Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity$FunctionAdapter;)V
    invoke-virtual { p2, v1 }, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-void
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/content/Context;Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
  .registers 4
  .line 438
    invoke-virtual { p0, p1, p2, p3 }, Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity$FunctionAdapter;->onCreateViewHolder(Landroid/content/Context;Landroid/view/ViewGroup;I)Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity$FunctionAdapter$VH;
    move-result-object p1
    check-cast p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    return-object p1
.end method

.method protected onCreateViewHolder(Landroid/content/Context;Landroid/view/ViewGroup;I)Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity$FunctionAdapter$VH;
  .registers 10
    const-string p3, "context"
    invoke-static { p1, p3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string p1, "parent"
    invoke-static { p2, p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 511
    new-instance v0, Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity$FunctionAdapter$VH;
    const/4 v4, 2
    const/4 v5, 0
    const/4 v3, 0
    move-object v1, p0
    move-object v2, p2
    invoke-direct/range { v0 .. v5 }, Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity$FunctionAdapter$VH;-><init>(Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity$FunctionAdapter;Landroid/view/ViewGroup;Lcom/ltwoo/estep/databinding/ItemDeviceFunctionBinding;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    return-object v0
.end method
