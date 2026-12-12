.class public final enum Lcom/baidu/trace/b/h$a;
.super Ljava/lang/Enum;

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/baidu/trace/b/h;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 16409
  name = "a"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Enum<",
    "Lcom/baidu/trace/b/h$a;",
    ">;"
  }
.end annotation

.field public final static enum a:Lcom/baidu/trace/b/h$a;

.field public final static enum b:Lcom/baidu/trace/b/h$a;

.method static constructor <clinit>()V
  .registers 3
    new-instance v0, Lcom/baidu/trace/b/h$a;
    const-string v1, "CONNECT"
    const/4 v2, 0
    invoke-direct { v0, v1, v2 }, Lcom/baidu/trace/b/h$a;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/baidu/trace/b/h$a;->a:Lcom/baidu/trace/b/h$a;
    new-instance v0, Lcom/baidu/trace/b/h$a;
    const-string v1, "ENTER"
    const/4 v2, 1
    invoke-direct { v0, v1, v2 }, Lcom/baidu/trace/b/h$a;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/baidu/trace/b/h$a;->b:Lcom/baidu/trace/b/h$a;
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
    invoke-direct { p0, p1, p2 }, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V
    return-void
.end method
