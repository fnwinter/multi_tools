.class public final Lcom/ltwoo/estep/view/GearView$GearAdapter;
.super Landroidx/recyclerview/widget/RecyclerView$Adapter;
.source "GearView.kt"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/ltwoo/estep/view/GearView;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 17
  name = "GearAdapter"
.end annotation
.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/ltwoo/estep/view/GearView$GearAdapter$ViewHolder;
  }
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
    "Lcom/ltwoo/estep/view/GearView$GearAdapter$ViewHolder;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000*\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0004\u0008\u0086\u0004\u0018\u00002\u0010\u0012\u000c\u0012\n0\u0002R\u00060\u0000R\u00020\u00030\u0001:\u0001\u0010B\u0007\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J \u0010\u0006\u001a\n0\u0002R\u00060\u0000R\u00020\u00032\u0006\u0010\u0007\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\nH\u0016J\u0008\u0010\u000b\u001a\u00020\nH\u0016J \u0010\u000c\u001a\u00020\r2\u000e\u0010\u000e\u001a\n0\u0002R\u00060\u0000R\u00020\u00032\u0006\u0010\u000f\u001a\u00020\nH\u0016\u00a8\u0006\u0011"
  }
  d2 = {
    "Lcom/ltwoo/estep/view/GearView$GearAdapter;",
    "Landroidx/recyclerview/widget/RecyclerView$Adapter;",
    "Lcom/ltwoo/estep/view/GearView$GearAdapter$ViewHolder;",
    "Lcom/ltwoo/estep/view/GearView;",
    "<init>",
    "(Lcom/ltwoo/estep/view/GearView;)V",
    "onCreateViewHolder",
    "parent",
    "Landroid/view/ViewGroup;",
    "viewType",
    "",
    "getItemCount",
    "onBindViewHolder",
    "",
    "holder",
    "position",
    "ViewHolder",
    "app_ltwooGoogleRelease"
  }
  k = 1
  mv = {
    2,
    1,
    0
  }
  xi = 48
.end annotation

.field final synthetic this$0:Lcom/ltwoo/estep/view/GearView;

.method public constructor <init>(Lcom/ltwoo/estep/view/GearView;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 2
  .line 170
    iput-object p1, p0, Lcom/ltwoo/estep/view/GearView$GearAdapter;->this$0:Lcom/ltwoo/estep/view/GearView;
    invoke-direct { p0 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;-><init>()V
    return-void
.end method

.method public getItemCount()I
  .registers 2
  .line 178
    iget-object v0, p0, Lcom/ltwoo/estep/view/GearView$GearAdapter;->this$0:Lcom/ltwoo/estep/view/GearView;
    invoke-static { v0 }, Lcom/ltwoo/estep/view/GearView;->access$getMaxNum$p(Lcom/ltwoo/estep/view/GearView;)I
    move-result v0
    return v0
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
  .registers 3
  .line 170
    check-cast p1, Lcom/ltwoo/estep/view/GearView$GearAdapter$ViewHolder;
    invoke-virtual { p0, p1, p2 }, Lcom/ltwoo/estep/view/GearView$GearAdapter;->onBindViewHolder(Lcom/ltwoo/estep/view/GearView$GearAdapter$ViewHolder;I)V
    return-void
.end method

.method public onBindViewHolder(Lcom/ltwoo/estep/view/GearView$GearAdapter$ViewHolder;I)V
  .registers 7
    const-string v0, "holder"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 182
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v1, -2
    invoke-direct { v0, v1, v1 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
  .line 183
    iget-object v1, p0, Lcom/ltwoo/estep/view/GearView$GearAdapter;->this$0:Lcom/ltwoo/estep/view/GearView;
    invoke-static { v1 }, Lcom/ltwoo/estep/view/GearView;->access$getHorizontalSpace$p(Lcom/ltwoo/estep/view/GearView;)F
    move-result v1
    float-to-int v1, v1
    iget-object v2, p0, Lcom/ltwoo/estep/view/GearView$GearAdapter;->this$0:Lcom/ltwoo/estep/view/GearView;
    invoke-static { v2 }, Lcom/ltwoo/estep/view/GearView;->access$getHorizontalSpace$p(Lcom/ltwoo/estep/view/GearView;)F
    move-result v2
    float-to-int v2, v2
    const/4 v3, 0
    invoke-virtual { v0, v1, v3, v2, v3 }, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V
  .line 184
    iget-object v1, p0, Lcom/ltwoo/estep/view/GearView$GearAdapter;->this$0:Lcom/ltwoo/estep/view/GearView;
    invoke-static { v1 }, Lcom/ltwoo/estep/view/GearView;->access$isReversal$p(Lcom/ltwoo/estep/view/GearView;)Z
    move-result v1
    if-eqz v1, :L0
  .line 185
    iget-object v1, p0, Lcom/ltwoo/estep/view/GearView$GearAdapter;->this$0:Lcom/ltwoo/estep/view/GearView;
    invoke-static { v1 }, Lcom/ltwoo/estep/view/GearView;->access$getFirstViewHeight$p(Lcom/ltwoo/estep/view/GearView;)F
    move-result v1
    int-to-float v2, p2
    iget-object v3, p0, Lcom/ltwoo/estep/view/GearView$GearAdapter;->this$0:Lcom/ltwoo/estep/view/GearView;
    invoke-static { v3 }, Lcom/ltwoo/estep/view/GearView;->access$getVerticalSpace$p(Lcom/ltwoo/estep/view/GearView;)F
    move-result v3
    mul-float/2addr v2, v3
    add-float/2addr v1, v2
    float-to-int v1, v1
    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->height:I
    goto :L1
  :L0
  .line 187
    iget-object v1, p0, Lcom/ltwoo/estep/view/GearView$GearAdapter;->this$0:Lcom/ltwoo/estep/view/GearView;
    invoke-static { v1 }, Lcom/ltwoo/estep/view/GearView;->access$getFirstViewHeight$p(Lcom/ltwoo/estep/view/GearView;)F
    move-result v1
    int-to-float v2, p2
    iget-object v3, p0, Lcom/ltwoo/estep/view/GearView$GearAdapter;->this$0:Lcom/ltwoo/estep/view/GearView;
    invoke-static { v3 }, Lcom/ltwoo/estep/view/GearView;->access$getVerticalSpace$p(Lcom/ltwoo/estep/view/GearView;)F
    move-result v3
    mul-float/2addr v2, v3
    sub-float/2addr v1, v2
    float-to-int v1, v1
    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->height:I
  :L1
  .line 190
    iget-object v1, p0, Lcom/ltwoo/estep/view/GearView$GearAdapter;->this$0:Lcom/ltwoo/estep/view/GearView;
    invoke-static { v1 }, Lcom/ltwoo/estep/view/GearView;->access$getSelectIndex$p(Lcom/ltwoo/estep/view/GearView;)I
    move-result v1
    if-ne p2, v1, :L2
  .line 191
    iget-object v1, p0, Lcom/ltwoo/estep/view/GearView$GearAdapter;->this$0:Lcom/ltwoo/estep/view/GearView;
    invoke-static { v1 }, Lcom/ltwoo/estep/view/GearView;->access$getSelectViewWith$p(Lcom/ltwoo/estep/view/GearView;)F
    move-result v1
    float-to-int v1, v1
    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->width:I
    goto :L3
  :L2
  .line 193
    iget-object v1, p0, Lcom/ltwoo/estep/view/GearView$GearAdapter;->this$0:Lcom/ltwoo/estep/view/GearView;
    invoke-static { v1 }, Lcom/ltwoo/estep/view/GearView;->access$getBaseViewWith$p(Lcom/ltwoo/estep/view/GearView;)F
    move-result v1
    float-to-int v1, v1
    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->width:I
  :L3
  .line 197
    invoke-virtual { p1 }, Lcom/ltwoo/estep/view/GearView$GearAdapter$ViewHolder;->getItem_cd()Landroidx/cardview/widget/CardView;
    move-result-object v1
    move-object v2, v0
    check-cast v2, Landroid/view/ViewGroup$LayoutParams;
    invoke-virtual { v1, v2 }, Landroidx/cardview/widget/CardView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  .line 199
    invoke-virtual { p1 }, Lcom/ltwoo/estep/view/GearView$GearAdapter$ViewHolder;->getItem_iv()Landroid/widget/ImageView;
    move-result-object v1
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;
    iget v3, v0, Landroid/widget/LinearLayout$LayoutParams;->width:I
    iget v0, v0, Landroid/widget/LinearLayout$LayoutParams;->height:I
    invoke-direct { v2, v3, v0 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    check-cast v2, Landroid/view/ViewGroup$LayoutParams;
    invoke-virtual { v1, v2 }, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  .line 201
    iget-object v0, p0, Lcom/ltwoo/estep/view/GearView$GearAdapter;->this$0:Lcom/ltwoo/estep/view/GearView;
    invoke-static { v0 }, Lcom/ltwoo/estep/view/GearView;->access$getSelectIndex$p(Lcom/ltwoo/estep/view/GearView;)I
    move-result v0
    if-ne p2, v0, :L4
  .line 202
    invoke-virtual { p1 }, Lcom/ltwoo/estep/view/GearView$GearAdapter$ViewHolder;->getItem_iv()Landroid/widget/ImageView;
    move-result-object p1
    iget-object p2, p0, Lcom/ltwoo/estep/view/GearView$GearAdapter;->this$0:Lcom/ltwoo/estep/view/GearView;
    invoke-static { p2 }, Lcom/ltwoo/estep/view/GearView;->access$getSelectImg$p(Lcom/ltwoo/estep/view/GearView;)Landroid/graphics/Bitmap;
    move-result-object p2
    invoke-virtual { p1, p2 }, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V
    goto :L5
  :L4
  .line 204
    invoke-virtual { p1 }, Lcom/ltwoo/estep/view/GearView$GearAdapter$ViewHolder;->getItem_iv()Landroid/widget/ImageView;
    move-result-object p1
    iget-object p2, p0, Lcom/ltwoo/estep/view/GearView$GearAdapter;->this$0:Lcom/ltwoo/estep/view/GearView;
    invoke-static { p2 }, Lcom/ltwoo/estep/view/GearView;->access$getBaseDrawable$p(Lcom/ltwoo/estep/view/GearView;)Landroid/graphics/Bitmap;
    move-result-object p2
    invoke-virtual { p1, p2 }, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V
  :L5
    return-void
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
  .registers 3
  .line 170
    invoke-virtual { p0, p1, p2 }, Lcom/ltwoo/estep/view/GearView$GearAdapter;->onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/ltwoo/estep/view/GearView$GearAdapter$ViewHolder;
    move-result-object p1
    check-cast p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    return-object p1
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/ltwoo/estep/view/GearView$GearAdapter$ViewHolder;
  .registers 5
    const-string p2, "parent"
    invoke-static { p1, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 173
    iget-object p2, p0, Lcom/ltwoo/estep/view/GearView$GearAdapter;->this$0:Lcom/ltwoo/estep/view/GearView;
    invoke-virtual { p2 }, Lcom/ltwoo/estep/view/GearView;->getContext()Landroid/content/Context;
    move-result-object p2
    invoke-static { p2 }, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;
    move-result-object p2
    sget v0, Lcom/ltwoo/estep/R$layout;->item_gear_img:I
    const/4 v1, 0
    invoke-virtual { p2, v0, p1, v1 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object p1
  .line 174
    new-instance p2, Lcom/ltwoo/estep/view/GearView$GearAdapter$ViewHolder;
    invoke-static { p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-direct { p2, p0, p1 }, Lcom/ltwoo/estep/view/GearView$GearAdapter$ViewHolder;-><init>(Lcom/ltwoo/estep/view/GearView$GearAdapter;Landroid/view/View;)V
    return-object p2
.end method
