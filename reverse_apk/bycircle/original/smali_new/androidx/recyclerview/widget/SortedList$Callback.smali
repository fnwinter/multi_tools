.class public abstract Landroidx/recyclerview/widget/SortedList$Callback;
.super Ljava/lang/Object;
.implements Ljava/util/Comparator;
.implements Landroidx/recyclerview/widget/ListUpdateCallback;
.source "SortedList.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Landroidx/recyclerview/widget/SortedList;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 1033
  name = "Callback"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "<T2:",
    "Ljava/lang/Object;",
    ">",
    "Ljava/lang/Object;",
    "Ljava/util/Comparator<",
    "TT2;>;",
    "Landroidx/recyclerview/widget/ListUpdateCallback;"
  }
.end annotation

.method public constructor <init>()V
  .registers 1
  .line 842
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public abstract areContentsTheSame(Ljava/lang/Object;Ljava/lang/Object;)Z
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TT2;TT2;)Z"
    }
  .end annotation
.end method

.method public abstract areItemsTheSame(Ljava/lang/Object;Ljava/lang/Object;)Z
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TT2;TT2;)Z"
    }
  .end annotation
.end method

.method public abstract compare(Ljava/lang/Object;Ljava/lang/Object;)I
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TT2;TT2;)I"
    }
  .end annotation
.end method

.method public getChangePayload(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TT2;TT2;)",
      "Ljava/lang/Object;"
    }
  .end annotation
  .registers 3
    const/4 p1, 0
    return-object p1
.end method

.method public abstract onChanged(II)V
.end method

.method public onChanged(IILjava/lang/Object;)V
  .registers 4
  .line 869
    invoke-virtual { p0, p1, p2 }, Landroidx/recyclerview/widget/SortedList$Callback;->onChanged(II)V
    return-void
.end method
