.class public Lcom/ltwoo/estep/view/LongClickImageView;
.super Landroidx/appcompat/widget/AppCompatImageView;
.source "LongClickImageView.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/ltwoo/estep/view/LongClickImageView$MyHandler;,
    Lcom/ltwoo/estep/view/LongClickImageView$LongClickRepeatListener;,
    Lcom/ltwoo/estep/view/LongClickImageView$LongClickThread;
  }
.end annotation

.field private handler:Lcom/ltwoo/estep/view/LongClickImageView$MyHandler;

.field private intervalTime:J

.field private repeatListener:Lcom/ltwoo/estep/view/LongClickImageView$LongClickRepeatListener;

.method static bridge synthetic \u002d$$Nest$fgethandler(Lcom/ltwoo/estep/view/LongClickImageView;)Lcom/ltwoo/estep/view/LongClickImageView$MyHandler;
  .registers 1
    iget-object p0, p0, Lcom/ltwoo/estep/view/LongClickImageView;->handler:Lcom/ltwoo/estep/view/LongClickImageView$MyHandler;
    return-object p0
.end method

.method static bridge synthetic \u002d$$Nest$fgetintervalTime(Lcom/ltwoo/estep/view/LongClickImageView;)J
  .registers 3
    iget-wide v0, p0, Lcom/ltwoo/estep/view/LongClickImageView;->intervalTime:J
    return-wide v0
.end method

.method static bridge synthetic \u002d$$Nest$fgetrepeatListener(Lcom/ltwoo/estep/view/LongClickImageView;)Lcom/ltwoo/estep/view/LongClickImageView$LongClickRepeatListener;
  .registers 1
    iget-object p0, p0, Lcom/ltwoo/estep/view/LongClickImageView;->repeatListener:Lcom/ltwoo/estep/view/LongClickImageView$LongClickRepeatListener;
    return-object p0
.end method

.method public constructor <init>(Landroid/content/Context;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "context"
    }
  .end annotation
  .registers 2
  .line 28
    invoke-direct { p0, p1 }, Landroidx/appcompat/widget/AppCompatImageView;-><init>(Landroid/content/Context;)V
  .line 29
    invoke-direct { p0 }, Lcom/ltwoo/estep/view/LongClickImageView;->init()V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "context",
      "attrs"
    }
  .end annotation
  .registers 3
  .line 32
    invoke-direct { p0, p1, p2 }, Landroidx/appcompat/widget/AppCompatImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 33
    invoke-direct { p0 }, Lcom/ltwoo/estep/view/LongClickImageView;->init()V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "context",
      "attrs",
      "defStyleAttr"
    }
  .end annotation
  .registers 4
  .line 36
    invoke-direct { p0, p1, p2, p3 }, Landroidx/appcompat/widget/AppCompatImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .line 37
    invoke-direct { p0 }, Lcom/ltwoo/estep/view/LongClickImageView;->init()V
    return-void
.end method

.method private init()V
  .registers 2
  .line 43
    new-instance v0, Lcom/ltwoo/estep/view/LongClickImageView$MyHandler;
    invoke-direct { v0, p0 }, Lcom/ltwoo/estep/view/LongClickImageView$MyHandler;-><init>(Lcom/ltwoo/estep/view/LongClickImageView;)V
    iput-object v0, p0, Lcom/ltwoo/estep/view/LongClickImageView;->handler:Lcom/ltwoo/estep/view/LongClickImageView$MyHandler;
  .line 44
    new-instance v0, Lcom/ltwoo/estep/view/LongClickImageView$1;
    invoke-direct { v0, p0 }, Lcom/ltwoo/estep/view/LongClickImageView$1;-><init>(Lcom/ltwoo/estep/view/LongClickImageView;)V
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/view/LongClickImageView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V
    return-void
.end method

.method public setLongClickRepeatListener(Lcom/ltwoo/estep/view/LongClickImageView$LongClickRepeatListener;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "listener"
    }
  .end annotation
  .registers 4
    const-wide/16 v0, 1000
  .line 101
    invoke-virtual { p0, p1, v0, v1 }, Lcom/ltwoo/estep/view/LongClickImageView;->setLongClickRepeatListener(Lcom/ltwoo/estep/view/LongClickImageView$LongClickRepeatListener;J)V
    return-void
.end method

.method public setLongClickRepeatListener(Lcom/ltwoo/estep/view/LongClickImageView$LongClickRepeatListener;J)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "listener",
      "intervalTime"
    }
  .end annotation
  .registers 4
  .line 92
    iput-object p1, p0, Lcom/ltwoo/estep/view/LongClickImageView;->repeatListener:Lcom/ltwoo/estep/view/LongClickImageView$LongClickRepeatListener;
  .line 93
    iput-wide p2, p0, Lcom/ltwoo/estep/view/LongClickImageView;->intervalTime:J
    return-void
.end method
