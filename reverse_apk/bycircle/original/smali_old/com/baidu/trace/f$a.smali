.class final Lcom/baidu/trace/f$a;
.super Ljava/lang/Object;

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/baidu/trace/f;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = "a"
.end annotation

.field public a:I

.field public b:J

.field public c:I

.field public d:I

.field public e:I

.field public f:C

.field public g:I

.field public h:I

.field public i:Ljava/lang/String;

.method public constructor <init>(Lcom/baidu/trace/f;)V
  .registers 4
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 p1, -1
    iput p1, p0, Lcom/baidu/trace/f$a;->a:I
    const-wide/16 v0, -1
    iput-wide v0, p0, Lcom/baidu/trace/f$a;->b:J
    iput p1, p0, Lcom/baidu/trace/f$a;->c:I
    iput p1, p0, Lcom/baidu/trace/f$a;->d:I
    iput p1, p0, Lcom/baidu/trace/f$a;->e:I
    const/16 p1, 48
    iput-char p1, p0, Lcom/baidu/trace/f$a;->f:C
    const p1, 2147483647
    iput p1, p0, Lcom/baidu/trace/f$a;->g:I
    const/4 p1, 0
    iput p1, p0, Lcom/baidu/trace/f$a;->h:I
    const/4 p1, 0
    iput-object p1, p0, Lcom/baidu/trace/f$a;->i:Ljava/lang/String;
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    return-void
.end method

.method public final a()Z
  .registers 5
    iget v0, p0, Lcom/baidu/trace/f$a;->a:I
    if-ltz v0, :L0
    iget-wide v0, p0, Lcom/baidu/trace/f$a;->b:J
    const-wide/16 v2, 0
    cmp-long v0, v0, v2
    if-lez v0, :L0
    const/4 v0, 1
    return v0
  :L0
    const/4 v0, 0
    return v0
.end method
