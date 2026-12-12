.class public Landroidx/recyclerview/widget/RecyclerView$SimpleOnItemTouchListener;
.super Ljava/lang/Object;
.implements Landroidx/recyclerview/widget/RecyclerView$OnItemTouchListener;
.source "RecyclerView.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Landroidx/recyclerview/widget/RecyclerView;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 9
  name = "SimpleOnItemTouchListener"
.end annotation

.method public constructor <init>()V
  .registers 1
  .line 11567
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onInterceptTouchEvent(Landroidx/recyclerview/widget/RecyclerView;Landroid/view/MotionEvent;)Z
  .registers 3
    const/4 p1, 0
    return p1
.end method

.method public onRequestDisallowInterceptTouchEvent(Z)V
  .registers 2
    return-void
.end method

.method public onTouchEvent(Landroidx/recyclerview/widget/RecyclerView;Landroid/view/MotionEvent;)V
  .registers 3
    return-void
.end method
