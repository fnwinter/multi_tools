.class public Lcom/lxj/easyadapter/MultiItemTypeAdapter$SimpleOnItemClickListener;
.super Ljava/lang/Object;
.implements Lcom/lxj/easyadapter/MultiItemTypeAdapter$OnItemClickListener;
.source "MultiItemTypeAdapter.kt"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/lxj/easyadapter/MultiItemTypeAdapter;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 9
  name = "SimpleOnItemClickListener"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000*\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000b\n\u0000\u0008\u0016\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002J \u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\nH\u0016J \u0010\u000b\u001a\u00020\u000c2\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\nH\u0016\u00a8\u0006\r"
  }
  d2 = {
    "Lcom/lxj/easyadapter/MultiItemTypeAdapter$SimpleOnItemClickListener;",
    "Lcom/lxj/easyadapter/MultiItemTypeAdapter$OnItemClickListener;",
    "()V",
    "onItemClick",
    "",
    "view",
    "Landroid/view/View;",
    "holder",
    "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
    "position",
    "",
    "onItemLongClick",
    "",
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

.method public constructor <init>()V
  .registers 1
  .line 170
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onItemClick(Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
  .registers 4
    const-string/jumbo p3, "view"
    invoke-static { p1, p3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string p1, "holder"
    invoke-static { p2, p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    return-void
.end method

.method public onItemLongClick(Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)Z
  .registers 4
    const-string/jumbo p3, "view"
    invoke-static { p1, p3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string p1, "holder"
    invoke-static { p2, p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const/4 p1, 0
    return p1
.end method
