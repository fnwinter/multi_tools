.class final Lcom/baidu/trace/a/d$a;
.super Ljava/lang/Object;

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/baidu/trace/a/d;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 8
  name = "a"
.end annotation

.field private static a:Lcom/baidu/trace/a/d;

.method static bridge synthetic \u002d$$Nest$sfgeta()Lcom/baidu/trace/a/d;
  .registers 1
    sget-object v0, Lcom/baidu/trace/a/d$a;->a:Lcom/baidu/trace/a/d;
    return-object v0
.end method

.method static constructor <clinit>()V
  .registers 1
    new-instance v0, Lcom/baidu/trace/a/d;
    invoke-direct { v0 }, Lcom/baidu/trace/a/d;-><init>()V
    sput-object v0, Lcom/baidu/trace/a/d$a;->a:Lcom/baidu/trace/a/d;
    return-void
.end method
