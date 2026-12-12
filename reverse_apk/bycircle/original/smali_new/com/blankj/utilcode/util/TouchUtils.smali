.class public Lcom/blankj/utilcode/util/TouchUtils;
.super Ljava/lang/Object;
.source "TouchUtils.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/blankj/utilcode/util/TouchUtils$OnTouchUtilsListener;,
    Lcom/blankj/utilcode/util/TouchUtils$Direction;
  }
.end annotation

.field public final static DOWN:I = 8

.field public final static LEFT:I = 1

.field public final static RIGHT:I = 4

.field public final static UNKNOWN:I = 0

.field public final static UP:I = 2

.method private constructor <init>()V
  .registers 3
  .line 34
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 35
    new-instance v0, Ljava/lang/UnsupportedOperationException;
    const-string/jumbo v1, "u can't instantiate me..."
    invoke-direct { v0, v1 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public static setOnTouchListener(Landroid/view/View;Lcom/blankj/utilcode/util/TouchUtils$OnTouchUtilsListener;)V
  .registers 2
    if-eqz p0, :L1
    if-nez p1, :L0
    goto :L1
  :L0
  .line 42
    invoke-virtual { p0, p1 }, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V
  :L1
    return-void
.end method
