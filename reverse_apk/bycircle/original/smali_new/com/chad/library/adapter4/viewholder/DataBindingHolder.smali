.class public Lcom/chad/library/adapter4/viewholder/DataBindingHolder;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "DataBindingHolder.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "<DB:",
    "Landroidx/databinding/ViewDataBinding;",
    ">",
    "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;"
  }
.end annotation

.field private final binding:Landroidx/databinding/ViewDataBinding;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "TDB;"
    }
  .end annotation
.end field

.method public constructor <init>(ILandroid/view/ViewGroup;)V
  .registers 5
  .line 36
    invoke-virtual { p2 }, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;
    move-result-object v0
    const/4 v1, 0
    invoke-virtual { v0, p1, p2, v1 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object p1
    invoke-direct { p0, p1 }, Lcom/chad/library/adapter4/viewholder/DataBindingHolder;-><init>(Landroid/view/View;)V
    return-void
.end method

.method public constructor <init>(Landroid/view/View;)V
  .registers 3
  .line 28
    invoke-direct { p0, p1 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V
  .line 29
    invoke-static { p1 }, Landroidx/databinding/DataBindingUtil;->bind(Landroid/view/View;)Landroidx/databinding/ViewDataBinding;
    move-result-object p1
    iput-object p1, p0, Lcom/chad/library/adapter4/viewholder/DataBindingHolder;->binding:Landroidx/databinding/ViewDataBinding;
    if-eqz p1, :L0
    return-void
  :L0
  .line 32
    new-instance p1, Ljava/lang/NullPointerException;
    const-string v0, "DataBinding is Null. Please check Layout resource or ItemView"
    invoke-direct { p1, v0 }, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public constructor <init>(Landroidx/databinding/ViewDataBinding;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TDB;)V"
    }
  .end annotation
  .registers 3
  .line 23
    invoke-virtual { p1 }, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;
    move-result-object v0
    invoke-direct { p0, v0 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V
  .line 24
    iput-object p1, p0, Lcom/chad/library/adapter4/viewholder/DataBindingHolder;->binding:Landroidx/databinding/ViewDataBinding;
    return-void
.end method

.method public getBinding()Landroidx/databinding/ViewDataBinding;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()TDB;"
    }
  .end annotation
  .registers 2
  .line 41
    iget-object v0, p0, Lcom/chad/library/adapter4/viewholder/DataBindingHolder;->binding:Landroidx/databinding/ViewDataBinding;
    return-object v0
.end method
