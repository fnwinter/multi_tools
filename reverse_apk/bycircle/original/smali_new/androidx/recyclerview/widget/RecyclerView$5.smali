.class Landroidx/recyclerview/widget/RecyclerView$5;
.super Ljava/lang/Object;
.implements Landroidx/recyclerview/widget/ChildHelper$Callback;
.source "RecyclerView.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Landroidx/recyclerview/widget/RecyclerView;->initChildrenHelper()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Landroidx/recyclerview/widget/RecyclerView;

.method constructor <init>(Landroidx/recyclerview/widget/RecyclerView;)V
  .registers 2
  .line 909
    iput-object p1, p0, Landroidx/recyclerview/widget/RecyclerView$5;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public addView(Landroid/view/View;I)V
  .registers 4
  .line 920
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$5;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    invoke-virtual { v0, p1, p2 }, Landroidx/recyclerview/widget/RecyclerView;->addView(Landroid/view/View;I)V
  .line 924
    iget-object p2, p0, Landroidx/recyclerview/widget/RecyclerView$5;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    invoke-virtual { p2, p1 }, Landroidx/recyclerview/widget/RecyclerView;->dispatchChildAttached(Landroid/view/View;)V
    return-void
.end method

.method public attachViewToParent(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
  .registers 6
  .line 980
    invoke-static { p1 }, Landroidx/recyclerview/widget/RecyclerView;->getChildViewHolderInt(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    move-result-object v0
    if-eqz v0, :L2
  .line 982
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->isTmpDetached()Z
    move-result v1
    if-nez v1, :L1
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->shouldIgnore()Z
    move-result v1
    if-eqz v1, :L0
    goto :L1
  :L0
  .line 983
    new-instance p1, Ljava/lang/IllegalArgumentException;
    new-instance p2, Ljava/lang/StringBuilder;
    const-string p3, "Called attach on a child which is not detached: "
    invoke-direct { p2, p3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p2
    iget-object p3, p0, Landroidx/recyclerview/widget/RecyclerView$5;->this$0:Landroidx/recyclerview/widget/RecyclerView;
  .line 984
    invoke-virtual { p3 }, Landroidx/recyclerview/widget/RecyclerView;->exceptionLabel()Ljava/lang/String;
    move-result-object p3
    invoke-virtual { p2, p3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p2
    invoke-direct { p1, p2 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
  :L1
  .line 989
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->clearTmpDetachFlag()V
  :L2
  .line 991
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$5;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    invoke-static { v0, p1, p2, p3 }, Landroidx/recyclerview/widget/RecyclerView;->access$000(Landroidx/recyclerview/widget/RecyclerView;Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
    return-void
.end method

.method public detachViewFromParent(I)V
  .registers 5
  .line 996
    invoke-virtual { p0, p1 }, Landroidx/recyclerview/widget/RecyclerView$5;->getChildAt(I)Landroid/view/View;
    move-result-object v0
    if-eqz v0, :L2
  .line 998
    invoke-static { v0 }, Landroidx/recyclerview/widget/RecyclerView;->getChildViewHolderInt(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    move-result-object v0
    if-eqz v0, :L2
  .line 1000
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->isTmpDetached()Z
    move-result v1
    if-eqz v1, :L1
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->shouldIgnore()Z
    move-result v1
    if-eqz v1, :L0
    goto :L1
  :L0
  .line 1001
    new-instance p1, Ljava/lang/IllegalArgumentException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "called detach on an already detached child "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView$5;->this$0:Landroidx/recyclerview/widget/RecyclerView;
  .line 1002
    invoke-virtual { v1 }, Landroidx/recyclerview/widget/RecyclerView;->exceptionLabel()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-direct { p1, v0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
  :L1
    const/16 v1, 256
  .line 1007
    invoke-virtual { v0, v1 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->addFlags(I)V
  :L2
  .line 1010
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$5;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    invoke-static { v0, p1 }, Landroidx/recyclerview/widget/RecyclerView;->access$100(Landroidx/recyclerview/widget/RecyclerView;I)V
    return-void
.end method

.method public getChildAt(I)Landroid/view/View;
  .registers 3
  .line 954
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$5;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    invoke-virtual { v0, p1 }, Landroidx/recyclerview/widget/RecyclerView;->getChildAt(I)Landroid/view/View;
    move-result-object p1
    return-object p1
.end method

.method public getChildCount()I
  .registers 2
  .line 912
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$5;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView;->getChildCount()I
    move-result v0
    return v0
.end method

.method public getChildViewHolder(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
  .registers 2
  .line 974
    invoke-static { p1 }, Landroidx/recyclerview/widget/RecyclerView;->getChildViewHolderInt(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    move-result-object p1
    return-object p1
.end method

.method public indexOfChild(Landroid/view/View;)I
  .registers 3
  .line 929
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$5;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    invoke-virtual { v0, p1 }, Landroidx/recyclerview/widget/RecyclerView;->indexOfChild(Landroid/view/View;)I
    move-result p1
    return p1
.end method

.method public onEnteredHiddenState(Landroid/view/View;)V
  .registers 3
  .line 1015
    invoke-static { p1 }, Landroidx/recyclerview/widget/RecyclerView;->getChildViewHolderInt(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    move-result-object p1
    if-eqz p1, :L0
  .line 1017
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$5;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    invoke-virtual { p1, v0 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->onEnteredHiddenState(Landroidx/recyclerview/widget/RecyclerView;)V
  :L0
    return-void
.end method

.method public onLeftHiddenState(Landroid/view/View;)V
  .registers 3
  .line 1023
    invoke-static { p1 }, Landroidx/recyclerview/widget/RecyclerView;->getChildViewHolderInt(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    move-result-object p1
    if-eqz p1, :L0
  .line 1025
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$5;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    invoke-virtual { p1, v0 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->onLeftHiddenState(Landroidx/recyclerview/widget/RecyclerView;)V
  :L0
    return-void
.end method

.method public removeAllViews()V
  .registers 5
  .line 959
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView$5;->getChildCount()I
    move-result v0
    const/4 v1, 0
  :L0
    if-ge v1, v0, :L1
  .line 961
    invoke-virtual { p0, v1 }, Landroidx/recyclerview/widget/RecyclerView$5;->getChildAt(I)Landroid/view/View;
    move-result-object v2
  .line 962
    iget-object v3, p0, Landroidx/recyclerview/widget/RecyclerView$5;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    invoke-virtual { v3, v2 }, Landroidx/recyclerview/widget/RecyclerView;->dispatchChildDetached(Landroid/view/View;)V
  .line 967
    invoke-virtual { v2 }, Landroid/view/View;->clearAnimation()V
    add-int/lit8 v1, v1, 1
    goto :L0
  :L1
  .line 969
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$5;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView;->removeAllViews()V
    return-void
.end method

.method public removeViewAt(I)V
  .registers 4
  .line 934
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$5;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    invoke-virtual { v0, p1 }, Landroidx/recyclerview/widget/RecyclerView;->getChildAt(I)Landroid/view/View;
    move-result-object v0
    if-eqz v0, :L0
  .line 936
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView$5;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    invoke-virtual { v1, v0 }, Landroidx/recyclerview/widget/RecyclerView;->dispatchChildDetached(Landroid/view/View;)V
  .line 941
    invoke-virtual { v0 }, Landroid/view/View;->clearAnimation()V
  :L0
  .line 946
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$5;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    invoke-virtual { v0, p1 }, Landroidx/recyclerview/widget/RecyclerView;->removeViewAt(I)V
    return-void
.end method
