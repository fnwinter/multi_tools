.class public abstract Lcom/blankj/utilcode/util/ClickUtils$OnDebouncingClickListener;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "ClickUtils.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/blankj/utilcode/util/ClickUtils;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 1033
  name = "OnDebouncingClickListener"
.end annotation

.field private final static ENABLE_AGAIN:Ljava/lang/Runnable;

.field private static mEnabled:Z = true

.field private mDuration:J

.field private mIsGlobal:Z

.method static constructor <clinit>()V
  .registers 1
  .line 426
    new-instance v0, Lcom/blankj/utilcode/util/ClickUtils$OnDebouncingClickListener$1;
    invoke-direct { v0 }, Lcom/blankj/utilcode/util/ClickUtils$OnDebouncingClickListener$1;-><init>()V
    sput-object v0, Lcom/blankj/utilcode/util/ClickUtils$OnDebouncingClickListener;->ENABLE_AGAIN:Ljava/lang/Runnable;
    return-void
.end method

.method public constructor <init>()V
  .registers 4
    const/4 v0, 1
    const-wide/16 v1, 1000
  .line 441
    invoke-direct { p0, v0, v1, v2 }, Lcom/blankj/utilcode/util/ClickUtils$OnDebouncingClickListener;-><init>(ZJ)V
    return-void
.end method

.method public constructor <init>(J)V
  .registers 4
    const/4 v0, 1
  .line 449
    invoke-direct { p0, v0, p1, p2 }, Lcom/blankj/utilcode/util/ClickUtils$OnDebouncingClickListener;-><init>(ZJ)V
    return-void
.end method

.method public constructor <init>(Z)V
  .registers 4
    const-wide/16 v0, 1000
  .line 445
    invoke-direct { p0, p1, v0, v1 }, Lcom/blankj/utilcode/util/ClickUtils$OnDebouncingClickListener;-><init>(ZJ)V
    return-void
.end method

.method public constructor <init>(ZJ)V
  .registers 4
  .line 452
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 453
    iput-boolean p1, p0, Lcom/blankj/utilcode/util/ClickUtils$OnDebouncingClickListener;->mIsGlobal:Z
  .line 454
    iput-wide p2, p0, Lcom/blankj/utilcode/util/ClickUtils$OnDebouncingClickListener;->mDuration:J
    return-void
.end method

.method static synthetic access$002(Z)Z
  .registers 1
  .line 422
    sput-boolean p0, Lcom/blankj/utilcode/util/ClickUtils$OnDebouncingClickListener;->mEnabled:Z
    return p0
.end method

.method private static isValid(Landroid/view/View;J)Z
  .registers 3
  .line 434
    invoke-static { p0, p1, p2 }, Lcom/blankj/utilcode/util/UtilsBridge;->isValid(Landroid/view/View;J)Z
    move-result p0
    return p0
.end method

.method public final onClick(Landroid/view/View;)V
  .registers 5
  .line 461
    iget-boolean v0, p0, Lcom/blankj/utilcode/util/ClickUtils$OnDebouncingClickListener;->mIsGlobal:Z
    if-eqz v0, :L0
  .line 462
    sget-boolean v0, Lcom/blankj/utilcode/util/ClickUtils$OnDebouncingClickListener;->mEnabled:Z
    if-eqz v0, :L1
    const/4 v0, 0
  .line 463
    sput-boolean v0, Lcom/blankj/utilcode/util/ClickUtils$OnDebouncingClickListener;->mEnabled:Z
  .line 464
    sget-object v0, Lcom/blankj/utilcode/util/ClickUtils$OnDebouncingClickListener;->ENABLE_AGAIN:Ljava/lang/Runnable;
    iget-wide v1, p0, Lcom/blankj/utilcode/util/ClickUtils$OnDebouncingClickListener;->mDuration:J
    invoke-virtual { p1, v0, v1, v2 }, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z
  .line 465
    invoke-virtual { p0, p1 }, Lcom/blankj/utilcode/util/ClickUtils$OnDebouncingClickListener;->onDebouncingClick(Landroid/view/View;)V
    return-void
  :L0
  .line 468
    iget-wide v0, p0, Lcom/blankj/utilcode/util/ClickUtils$OnDebouncingClickListener;->mDuration:J
    invoke-static { p1, v0, v1 }, Lcom/blankj/utilcode/util/ClickUtils$OnDebouncingClickListener;->isValid(Landroid/view/View;J)Z
    move-result v0
    if-eqz v0, :L1
  .line 469
    invoke-virtual { p0, p1 }, Lcom/blankj/utilcode/util/ClickUtils$OnDebouncingClickListener;->onDebouncingClick(Landroid/view/View;)V
  :L1
    return-void
.end method

.method public abstract onDebouncingClick(Landroid/view/View;)V
.end method
