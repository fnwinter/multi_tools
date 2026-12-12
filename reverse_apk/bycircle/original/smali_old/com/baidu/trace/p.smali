.class public final Lcom/baidu/trace/p;
.super Ljava/lang/Object;

.field public final static a:Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Map<",
      "Ljava/lang/Short;",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
.end field

.method static constructor <clinit>()V
  .registers 1
    new-instance v0, Lcom/baidu/trace/q;
    invoke-direct { v0 }, Lcom/baidu/trace/q;-><init>()V
    sput-object v0, Lcom/baidu/trace/p;->a:Ljava/util/Map;
    return-void
.end method
