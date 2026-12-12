.class public abstract Lcom/blankj/utilcode/util/ClickUtils$OnMultiClickListener;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "ClickUtils.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/blankj/utilcode/util/ClickUtils;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 1033
  name = "OnMultiClickListener"
.end annotation

.field private final static INTERVAL_DEFAULT_VALUE:J = 666L

.field private mClickCount:I

.field private final mClickInterval:J

.field private mLastClickTime:J

.field private final mTriggerClickCount:I

.method public constructor <init>(I)V
  .registers 4
    const-wide/16 v0, 666
  .line 486
    invoke-direct { p0, p1, v0, v1 }, Lcom/blankj/utilcode/util/ClickUtils$OnMultiClickListener;-><init>(IJ)V
    return-void
.end method

.method public constructor <init>(IJ)V
  .registers 4
  .line 489
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 490
    iput p1, p0, Lcom/blankj/utilcode/util/ClickUtils$OnMultiClickListener;->mTriggerClickCount:I
  .line 491
    iput-wide p2, p0, Lcom/blankj/utilcode/util/ClickUtils$OnMultiClickListener;->mClickInterval:J
    return-void
.end method

.method public abstract onBeforeTriggerClick(Landroid/view/View;I)V
.end method

.method public onClick(Landroid/view/View;)V
  .registers 10
  .line 500
    iget v0, p0, Lcom/blankj/utilcode/util/ClickUtils$OnMultiClickListener;->mTriggerClickCount:I
    const/4 v1, 1
    if-gt v0, v1, :L0
  .line 501
    invoke-virtual { p0, p1 }, Lcom/blankj/utilcode/util/ClickUtils$OnMultiClickListener;->onTriggerClick(Landroid/view/View;)V
    return-void
  :L0
  .line 504
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v2
  .line 506
    iget-wide v4, p0, Lcom/blankj/utilcode/util/ClickUtils$OnMultiClickListener;->mLastClickTime:J
    sub-long v4, v2, v4
    iget-wide v6, p0, Lcom/blankj/utilcode/util/ClickUtils$OnMultiClickListener;->mClickInterval:J
    cmp-long v0, v4, v6
    if-gez v0, :L3
  .line 507
    iget v0, p0, Lcom/blankj/utilcode/util/ClickUtils$OnMultiClickListener;->mClickCount:I
    add-int/2addr v0, v1
    iput v0, p0, Lcom/blankj/utilcode/util/ClickUtils$OnMultiClickListener;->mClickCount:I
  .line 508
    iget v4, p0, Lcom/blankj/utilcode/util/ClickUtils$OnMultiClickListener;->mTriggerClickCount:I
    if-ne v0, v4, :L1
  .line 509
    invoke-virtual { p0, p1 }, Lcom/blankj/utilcode/util/ClickUtils$OnMultiClickListener;->onTriggerClick(Landroid/view/View;)V
    goto :L4
  :L1
    if-ge v0, v4, :L2
  .line 511
    invoke-virtual { p0, p1, v0 }, Lcom/blankj/utilcode/util/ClickUtils$OnMultiClickListener;->onBeforeTriggerClick(Landroid/view/View;I)V
    goto :L4
  :L2
  .line 513
    iput v1, p0, Lcom/blankj/utilcode/util/ClickUtils$OnMultiClickListener;->mClickCount:I
  .line 514
    invoke-virtual { p0, p1, v1 }, Lcom/blankj/utilcode/util/ClickUtils$OnMultiClickListener;->onBeforeTriggerClick(Landroid/view/View;I)V
    goto :L4
  :L3
  .line 517
    iput v1, p0, Lcom/blankj/utilcode/util/ClickUtils$OnMultiClickListener;->mClickCount:I
  .line 518
    invoke-virtual { p0, p1, v1 }, Lcom/blankj/utilcode/util/ClickUtils$OnMultiClickListener;->onBeforeTriggerClick(Landroid/view/View;I)V
  :L4
  .line 520
    iput-wide v2, p0, Lcom/blankj/utilcode/util/ClickUtils$OnMultiClickListener;->mLastClickTime:J
    return-void
.end method

.method public abstract onTriggerClick(Landroid/view/View;)V
.end method
