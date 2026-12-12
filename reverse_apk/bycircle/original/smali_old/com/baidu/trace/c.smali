.class public final Lcom/baidu/trace/c;
.super Ljava/lang/Object;
.implements Lcom/baidu/trace/b/i;

.field private static a:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList<",
      "Lcom/baidu/trace/ac;",
      ">;"
    }
  .end annotation
.end field

.method static constructor <clinit>()V
  .registers 0
    return-void
.end method

.method protected static b()V
  .registers 1
    sget-object v0, Lcom/baidu/trace/c;->a:Ljava/util/ArrayList;
    if-eqz v0, :L0
    invoke-virtual { v0 }, Ljava/util/ArrayList;->clear()V
    const/4 v0, 0
    sput-object v0, Lcom/baidu/trace/c;->a:Ljava/util/ArrayList;
  :L0
    return-void
.end method

.method public final a()V
  .registers 5
    sget-object v0, Lcom/baidu/trace/c;->a:Ljava/util/ArrayList;
    if-nez v0, :L0
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    sput-object v0, Lcom/baidu/trace/c;->a:Ljava/util/ArrayList;
  :L0
    invoke-static { }, Lcom/baidu/trace/TraceJniInterface;->a()Lcom/baidu/trace/TraceJniInterface;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/baidu/trace/TraceJniInterface;->clearAttributeData()V
    sget-object v0, Lcom/baidu/trace/c;->a:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L1
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L2
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/baidu/trace/ac;
    invoke-static { }, Lcom/baidu/trace/TraceJniInterface;->a()Lcom/baidu/trace/TraceJniInterface;
    move-result-object v2
    iget-object v3, v1, Lcom/baidu/trace/ac;->a:[B
    iget-object v1, v1, Lcom/baidu/trace/ac;->b:[B
    invoke-virtual { v2, v3, v1 }, Lcom/baidu/trace/TraceJniInterface;->addAttributeData([B[B)V
    goto :L1
  :L2
    return-void
.end method

.method public final a(Lorg/json/JSONObject;)V
  .registers 2
    new-instance p1, Lcom/baidu/trace/g;
    invoke-direct { p1 }, Lcom/baidu/trace/g;-><init>()V
    invoke-static { }, Lcom/baidu/trace/bm;->a()Lcom/baidu/trace/bm;
    return-void
.end method
