.class public final Lcom/baidu/trace/bi;
.super Ljava/lang/Object;

.field public static a:I

.field public static b:I

.method static constructor <clinit>()V
  .registers 0
    return-void
.end method

.method protected static a(Landroid/os/Handler;)V
  .registers 2
    new-instance v0, Lcom/baidu/trace/bk;
    invoke-direct { v0, p0 }, Lcom/baidu/trace/bk;-><init>(Landroid/os/Handler;)V
    invoke-virtual { v0 }, Lcom/baidu/trace/bk;->start()V
    return-void
.end method

.method public static a(Lcom/baidu/trace/b/h$a;)V
  .registers 2
    new-instance v0, Lcom/baidu/trace/bj;
    invoke-direct { v0, p0 }, Lcom/baidu/trace/bj;-><init>(Lcom/baidu/trace/b/h$a;)V
    invoke-virtual { v0 }, Lcom/baidu/trace/bj;->start()V
    return-void
.end method
