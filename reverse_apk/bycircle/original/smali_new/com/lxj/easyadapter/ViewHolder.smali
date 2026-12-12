.class public final Lcom/lxj/easyadapter/ViewHolder;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "ViewHolder.kt"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/lxj/easyadapter/ViewHolder$Companion;
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000*\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0002\u0008\u0006\n\u0002\u0010\r\n\u0002\u0008\u0002\u0018\u0000 \u00142\u00020\u0001:\u0001\u0014B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004J\u001d\u0010\t\u001a\u0002H\n\"\u0008\u0008\u0000\u0010\n*\u00020\u00032\u0006\u0010\u000b\u001a\u00020\u000c\u00a2\u0006\u0002\u0010\rJ\u001f\u0010\u000e\u001a\u0004\u0018\u0001H\n\"\u0008\u0008\u0000\u0010\n*\u00020\u00032\u0006\u0010\u000b\u001a\u00020\u000c\u00a2\u0006\u0002\u0010\rJ\u0016\u0010\u000f\u001a\u00020\u00002\u0006\u0010\u000b\u001a\u00020\u000c2\u0006\u0010\u0010\u001a\u00020\u000cJ\u0016\u0010\u0011\u001a\u00020\u00002\u0006\u0010\u000b\u001a\u00020\u000c2\u0006\u0010\u0012\u001a\u00020\u0013R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006R\u0014\u0010\u0007\u001a\u0008\u0012\u0004\u0012\u00020\u00030\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0015"
  }
  d2 = {
    "Lcom/lxj/easyadapter/ViewHolder;",
    "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
    "convertView",
    "Landroid/view/View;",
    "(Landroid/view/View;)V",
    "getConvertView",
    "()Landroid/view/View;",
    "mViews",
    "Landroid/util/SparseArray;",
    "getView",
    "T",
    "viewId",
    "",
    "(I)Landroid/view/View;",
    "getViewOrNull",
    "setImageResource",
    "resId",
    "setText",
    "text",
    "",
    "Companion",
    "easy-adapter_release"
  }
  k = 1
  mv = {
    1,
    6,
    0
  }
  xi = 48
.end annotation

.field public final static Companion:Lcom/lxj/easyadapter/ViewHolder$Companion;

.field private final convertView:Landroid/view/View;

.field private final mViews:Landroid/util/SparseArray;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Landroid/util/SparseArray<",
      "Landroid/view/View;",
      ">;"
    }
  .end annotation
.end field

.method static constructor <clinit>()V
  .registers 2
    new-instance v0, Lcom/lxj/easyadapter/ViewHolder$Companion;
    const/4 v1, 0
    invoke-direct { v0, v1 }, Lcom/lxj/easyadapter/ViewHolder$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    sput-object v0, Lcom/lxj/easyadapter/ViewHolder;->Companion:Lcom/lxj/easyadapter/ViewHolder$Companion;
    return-void
.end method

.method public constructor <init>(Landroid/view/View;)V
  .registers 3
    const-string v0, "convertView"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 12
    invoke-direct { p0, p1 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V
    iput-object p1, p0, Lcom/lxj/easyadapter/ViewHolder;->convertView:Landroid/view/View;
  .line 13
    new-instance p1, Landroid/util/SparseArray;
    invoke-direct { p1 }, Landroid/util/SparseArray;-><init>()V
    iput-object p1, p0, Lcom/lxj/easyadapter/ViewHolder;->mViews:Landroid/util/SparseArray;
    return-void
.end method

.method public final getConvertView()Landroid/view/View;
  .registers 2
  .line 12
    iget-object v0, p0, Lcom/lxj/easyadapter/ViewHolder;->convertView:Landroid/view/View;
    return-object v0
.end method

.method public final getView(I)Landroid/view/View;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Landroid/view/View;",
      ">(I)TT;"
    }
  .end annotation
  .registers 4
  .line 16
    iget-object v0, p0, Lcom/lxj/easyadapter/ViewHolder;->mViews:Landroid/util/SparseArray;
    invoke-virtual { v0, p1 }, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/View;
    if-nez v0, :L0
  .line 18
    iget-object v0, p0, Lcom/lxj/easyadapter/ViewHolder;->convertView:Landroid/view/View;
    invoke-virtual { v0, p1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
  .line 19
    iget-object v1, p0, Lcom/lxj/easyadapter/ViewHolder;->mViews:Landroid/util/SparseArray;
    invoke-virtual { v1, p1, v0 }, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V
  :L0
    if-eqz v0, :L1
    return-object v0
  :L1
  .line 21
    new-instance p1, Ljava/lang/NullPointerException;
    const-string v0, "null cannot be cast to non-null type T of com.lxj.easyadapter.ViewHolder.getView"
    invoke-direct { p1, v0 }, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public final getViewOrNull(I)Landroid/view/View;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Landroid/view/View;",
      ">(I)TT;"
    }
  .end annotation
  .registers 4
  .line 25
    iget-object v0, p0, Lcom/lxj/easyadapter/ViewHolder;->mViews:Landroid/util/SparseArray;
    invoke-virtual { v0, p1 }, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/View;
    if-nez v0, :L0
  .line 27
    iget-object v0, p0, Lcom/lxj/easyadapter/ViewHolder;->convertView:Landroid/view/View;
    invoke-virtual { v0, p1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
  .line 28
    iget-object v1, p0, Lcom/lxj/easyadapter/ViewHolder;->mViews:Landroid/util/SparseArray;
    invoke-virtual { v1, p1, v0 }, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V
  :L0
  .line 30
    instance-of p1, v0, Landroid/view/View;
    if-eqz p1, :L1
    return-object v0
  :L1
    const/4 p1, 0
    return-object p1
.end method

.method public final setImageResource(II)Lcom/lxj/easyadapter/ViewHolder;
  .registers 3
  .line 40
    invoke-virtual { p0, p1 }, Lcom/lxj/easyadapter/ViewHolder;->getView(I)Landroid/view/View;
    move-result-object p1
    check-cast p1, Landroid/widget/ImageView;
    if-nez p1, :L0
    return-object p0
  :L0
  .line 41
    invoke-virtual { p1, p2 }, Landroid/widget/ImageView;->setImageResource(I)V
    return-object p0
.end method

.method public final setText(ILjava/lang/CharSequence;)Lcom/lxj/easyadapter/ViewHolder;
  .registers 4
    const-string v0, "text"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 34
    invoke-virtual { p0, p1 }, Lcom/lxj/easyadapter/ViewHolder;->getView(I)Landroid/view/View;
    move-result-object p1
    check-cast p1, Landroid/widget/TextView;
    if-nez p1, :L0
    return-object p0
  :L0
  .line 35
    invoke-virtual { p1, p2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    return-object p0
.end method
