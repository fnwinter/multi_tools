.class public final enum Lcom/baidu/trace/b/a$c;
.super Ljava/lang/Enum;

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/baidu/trace/b/a;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 16409
  name = "c"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Enum<",
    "Lcom/baidu/trace/b/a$c;",
    ">;"
  }
.end annotation

.field public final static enum a:Lcom/baidu/trace/b/a$c;

.field public final static enum b:Lcom/baidu/trace/b/a$c;

.method static constructor <clinit>()V
  .registers 3
    new-instance v0, Lcom/baidu/trace/b/a$c;
    const-string v1, "GET"
    const/4 v2, 0
    invoke-direct { v0, v1, v2 }, Lcom/baidu/trace/b/a$c;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/baidu/trace/b/a$c;->a:Lcom/baidu/trace/b/a$c;
    new-instance v0, Lcom/baidu/trace/b/a$c;
    const-string v1, "POST"
    const/4 v2, 1
    invoke-direct { v0, v1, v2 }, Lcom/baidu/trace/b/a$c;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/baidu/trace/b/a$c;->b:Lcom/baidu/trace/b/a$c;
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
