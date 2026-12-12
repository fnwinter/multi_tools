.class Lcom/ltwoo/estep/view/LocateCenterHorizontalView$WrapperAdapter;
.super Landroidx/recyclerview/widget/RecyclerView$Adapter;
.source "LocateCenterHorizontalView.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/ltwoo/estep/view/LocateCenterHorizontalView;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = "WrapperAdapter"
.end annotation
.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/ltwoo/estep/view/LocateCenterHorizontalView$WrapperAdapter$HeaderFooterViewHolder;
  }
.end annotation

.field private final static HEADER_FOOTER_TYPE:I = -1

.field private adapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;

.field private context:Landroid/content/Context;

.field private headerFooterWidth:I

.field private itemCount:I

.field private itemView:Landroid/view/View;

.field private itemWidth:I

.field final synthetic this$0:Lcom/ltwoo/estep/view/LocateCenterHorizontalView;

.method public constructor <init>(Lcom/ltwoo/estep/view/LocateCenterHorizontalView;Landroidx/recyclerview/widget/RecyclerView$Adapter;Landroid/content/Context;I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784,
      0,
      0,
      0
    }
    names = {
      "this$0",
      "adapter",
      "context",
      "itemCount"
    }
  .end annotation
  .registers 5
  .line 320
    iput-object p1, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView$WrapperAdapter;->this$0:Lcom/ltwoo/estep/view/LocateCenterHorizontalView;
    invoke-direct { p0 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;-><init>()V
  .line 321
    iput-object p2, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView$WrapperAdapter;->adapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
  .line 322
    iput-object p3, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView$WrapperAdapter;->context:Landroid/content/Context;
  .line 323
    iput p4, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView$WrapperAdapter;->itemCount:I
  .line 324
    instance-of p1, p2, Lcom/ltwoo/estep/view/LocateCenterHorizontalView$IAutoLocateHorizontalView;
    if-eqz p1, :L0
  .line 325
    check-cast p2, Lcom/ltwoo/estep/view/LocateCenterHorizontalView$IAutoLocateHorizontalView;
    invoke-interface { p2 }, Lcom/ltwoo/estep/view/LocateCenterHorizontalView$IAutoLocateHorizontalView;->getItemView()Landroid/view/View;
    move-result-object p1
    iput-object p1, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView$WrapperAdapter;->itemView:Landroid/view/View;
    return-void
  :L0
  .line 327
    new-instance p1, Ljava/lang/RuntimeException;
    new-instance p3, Ljava/lang/StringBuilder;
    invoke-direct { p3 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { p2 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object p2
    invoke-virtual { p2 }, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;
    move-result-object p2
    invoke-virtual { p3, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    const-string p3, " should implements com.jianglei.view.AutoLocateHorizontalView.IAutoLocateHorizontalView !"
    invoke-virtual { p2, p3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p2
    invoke-direct { p1, p2 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method private isHeaderOrFooter(I)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "pos"
    }
  .end annotation
  .registers 4
    const/4 v0, 1
    if-eqz p1, :L1
  .line 382
    invoke-virtual { p0 }, Lcom/ltwoo/estep/view/LocateCenterHorizontalView$WrapperAdapter;->getItemCount()I
    move-result v1
    sub-int/2addr v1, v0
    if-ne p1, v1, :L0
    goto :L1
  :L0
    const/4 p1, 0
    return p1
  :L1
    return v0
.end method

.method public getHeaderFooterWidth()I
  .registers 2
  .line 389
    iget v0, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView$WrapperAdapter;->headerFooterWidth:I
    return v0
.end method

.method public getItemCount()I
  .registers 2
  .line 369
    iget-object v0, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView$WrapperAdapter;->adapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemCount()I
    move-result v0
    add-int/lit8 v0, v0, 2
    return v0
.end method

.method public getItemViewType(I)I
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "position"
    }
  .end annotation
  .registers 3
    if-eqz p1, :L1
  .line 374
    invoke-virtual { p0 }, Lcom/ltwoo/estep/view/LocateCenterHorizontalView$WrapperAdapter;->getItemCount()I
    move-result v0
    add-int/lit8 v0, v0, -1
    if-ne p1, v0, :L0
    goto :L1
  :L0
  .line 377
    iget-object v0, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView$WrapperAdapter;->adapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
    add-int/lit8 p1, p1, -1
    invoke-virtual { v0, p1 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemViewType(I)I
    move-result p1
    return p1
  :L1
    const/4 p1, -1
    return p1
.end method

.method public getItemWidth()I
  .registers 2
  .line 393
    iget v0, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView$WrapperAdapter;->itemWidth:I
    return v0
.end method

.method public onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "holder",
      "position"
    }
  .end annotation
  .registers 6
  .line 356
    invoke-direct { p0, p2 }, Lcom/ltwoo/estep/view/LocateCenterHorizontalView$WrapperAdapter;->isHeaderOrFooter(I)Z
    move-result v0
    if-nez v0, :L1
  .line 357
    iget-object v0, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView$WrapperAdapter;->adapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
    const/4 v1, 1
    sub-int/2addr p2, v1
    invoke-virtual { v0, p1, p2 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;->onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
  .line 358
    iget-object v0, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView$WrapperAdapter;->this$0:Lcom/ltwoo/estep/view/LocateCenterHorizontalView;
    invoke-static { v0 }, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->\u002d$$Nest$fgetselectPos(Lcom/ltwoo/estep/view/LocateCenterHorizontalView;)I
    move-result v0
    if-ne v0, p2, :L0
  .line 359
    iget-object v0, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView$WrapperAdapter;->adapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
    check-cast v0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView$IAutoLocateHorizontalView;
    iget v2, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView$WrapperAdapter;->itemWidth:I
    invoke-interface { v0, v1, p2, p1, v2 }, Lcom/ltwoo/estep/view/LocateCenterHorizontalView$IAutoLocateHorizontalView;->onViewSelected(ZILandroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    return-void
  :L0
  .line 361
    iget-object v0, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView$WrapperAdapter;->adapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
    check-cast v0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView$IAutoLocateHorizontalView;
    const/4 v1, 0
    iget v2, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView$WrapperAdapter;->itemWidth:I
    invoke-interface { v0, v1, p2, p1, v2 }, Lcom/ltwoo/estep/view/LocateCenterHorizontalView$IAutoLocateHorizontalView;->onViewSelected(ZILandroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
  :L1
    return-void
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "parent",
      "viewType"
    }
  .end annotation
  .registers 6
    const/4 v0, -1
    if-ne p2, v0, :L0
  .line 334
    new-instance p2, Landroid/view/View;
    iget-object v1, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView$WrapperAdapter;->context:Landroid/content/Context;
    invoke-direct { p2, v1 }, Landroid/view/View;-><init>(Landroid/content/Context;)V
  .line 335
    invoke-virtual { p1 }, Landroid/view/ViewGroup;->getMeasuredWidth()I
    move-result v1
    div-int/lit8 v1, v1, 2
    invoke-virtual { p1 }, Landroid/view/ViewGroup;->getMeasuredWidth()I
    move-result p1
    iget v2, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView$WrapperAdapter;->itemCount:I
    div-int/2addr p1, v2
    div-int/lit8 p1, p1, 2
    sub-int/2addr v1, p1
    iput v1, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView$WrapperAdapter;->headerFooterWidth:I
  .line 336
    new-instance p1, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;
    iget v1, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView$WrapperAdapter;->headerFooterWidth:I
    invoke-direct { p1, v1, v0 }, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;-><init>(II)V
  .line 337
    invoke-virtual { p2, p1 }, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  .line 338
    new-instance p1, Lcom/ltwoo/estep/view/LocateCenterHorizontalView$WrapperAdapter$HeaderFooterViewHolder;
    invoke-direct { p1, p0, p2 }, Lcom/ltwoo/estep/view/LocateCenterHorizontalView$WrapperAdapter$HeaderFooterViewHolder;-><init>(Lcom/ltwoo/estep/view/LocateCenterHorizontalView$WrapperAdapter;Landroid/view/View;)V
    return-object p1
  :L0
  .line 340
    iget-object v0, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView$WrapperAdapter;->adapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
    invoke-virtual { v0, p1, p2 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;->onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    move-result-object p2
  .line 341
    iget-object v0, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView$WrapperAdapter;->adapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
    check-cast v0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView$IAutoLocateHorizontalView;
    invoke-interface { v0 }, Lcom/ltwoo/estep/view/LocateCenterHorizontalView$IAutoLocateHorizontalView;->getItemView()Landroid/view/View;
    move-result-object v0
    iput-object v0, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView$WrapperAdapter;->itemView:Landroid/view/View;
  .line 342
    invoke-virtual { p1 }, Landroid/view/ViewGroup;->getMeasuredWidth()I
    move-result p1
    iget v0, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView$WrapperAdapter;->itemCount:I
    div-int/2addr p1, v0
  .line 343
    iget-object v0, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView$WrapperAdapter;->itemView:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    if-eqz v0, :L1
  .line 345
    iput p1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I
  .line 346
    iput p1, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView$WrapperAdapter;->itemWidth:I
  .line 347
    iput p1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I
  .line 348
    iget-object p1, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView$WrapperAdapter;->itemView:Landroid/view/View;
    invoke-virtual { p1, v0 }, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  :L1
    return-object p2
.end method
