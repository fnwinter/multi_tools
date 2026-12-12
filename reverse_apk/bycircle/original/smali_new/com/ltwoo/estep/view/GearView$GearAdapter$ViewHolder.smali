.class public final Lcom/ltwoo/estep/view/GearView$GearAdapter$ViewHolder;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "GearView.kt"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/ltwoo/estep/view/GearView$GearAdapter;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 17
  name = "ViewHolder"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\"\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0005\u0008\u0086\u0004\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005R\u001a\u0010\u0006\u001a\u00020\u0007X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0008\u0010\t\"\u0004\u0008\n\u0010\u000bR\u001a\u0010\u000c\u001a\u00020\rX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000e\u0010\u000f\"\u0004\u0008\u0010\u0010\u0011\u00a8\u0006\u0012"
  }
  d2 = {
    "Lcom/ltwoo/estep/view/GearView$GearAdapter$ViewHolder;",
    "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
    "itemView",
    "Landroid/view/View;",
    "<init>",
    "(Lcom/ltwoo/estep/view/GearView$GearAdapter;Landroid/view/View;)V",
    "item_iv",
    "Landroid/widget/ImageView;",
    "getItem_iv",
    "()Landroid/widget/ImageView;",
    "setItem_iv",
    "(Landroid/widget/ImageView;)V",
    "item_cd",
    "Landroidx/cardview/widget/CardView;",
    "getItem_cd",
    "()Landroidx/cardview/widget/CardView;",
    "setItem_cd",
    "(Landroidx/cardview/widget/CardView;)V",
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

.field private item_cd:Landroidx/cardview/widget/CardView;

.field private item_iv:Landroid/widget/ImageView;

.field final synthetic this$0:Lcom/ltwoo/estep/view/GearView$GearAdapter;

.method public constructor <init>(Lcom/ltwoo/estep/view/GearView$GearAdapter;Landroid/view/View;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/view/View;",
      ")V"
    }
  .end annotation
  .registers 4
    const-string v0, "itemView"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 208
    iput-object p1, p0, Lcom/ltwoo/estep/view/GearView$GearAdapter$ViewHolder;->this$0:Lcom/ltwoo/estep/view/GearView$GearAdapter;
    invoke-direct { p0, p2 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V
  .line 212
    sget p1, Lcom/ltwoo/estep/R$id;->iv_gear_view_item:I
    invoke-virtual { p2, p1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object p1
    const-string v0, "findViewById(...)"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast p1, Landroid/widget/ImageView;
    iput-object p1, p0, Lcom/ltwoo/estep/view/GearView$GearAdapter$ViewHolder;->item_iv:Landroid/widget/ImageView;
  .line 213
    sget p1, Lcom/ltwoo/estep/R$id;->cd_gear_view_item:I
    invoke-virtual { p2, p1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object p1
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast p1, Landroidx/cardview/widget/CardView;
    iput-object p1, p0, Lcom/ltwoo/estep/view/GearView$GearAdapter$ViewHolder;->item_cd:Landroidx/cardview/widget/CardView;
    return-void
.end method

.method public final getItem_cd()Landroidx/cardview/widget/CardView;
  .registers 2
  .line 210
    iget-object v0, p0, Lcom/ltwoo/estep/view/GearView$GearAdapter$ViewHolder;->item_cd:Landroidx/cardview/widget/CardView;
    return-object v0
.end method

.method public final getItem_iv()Landroid/widget/ImageView;
  .registers 2
  .line 209
    iget-object v0, p0, Lcom/ltwoo/estep/view/GearView$GearAdapter$ViewHolder;->item_iv:Landroid/widget/ImageView;
    return-object v0
.end method

.method public final setItem_cd(Landroidx/cardview/widget/CardView;)V
  .registers 3
    const-string v0, "<set-?>"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 210
    iput-object p1, p0, Lcom/ltwoo/estep/view/GearView$GearAdapter$ViewHolder;->item_cd:Landroidx/cardview/widget/CardView;
    return-void
.end method

.method public final setItem_iv(Landroid/widget/ImageView;)V
  .registers 3
    const-string v0, "<set-?>"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 209
    iput-object p1, p0, Lcom/ltwoo/estep/view/GearView$GearAdapter$ViewHolder;->item_iv:Landroid/widget/ImageView;
    return-void
.end method
