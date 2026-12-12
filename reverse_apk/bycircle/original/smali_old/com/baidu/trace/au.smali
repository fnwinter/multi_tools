.class public Lcom/baidu/trace/au;
.super Ljava/lang/Object;
.implements Lcom/baidu/trace/b/i;

.method public constructor <init>()V
  .registers 1
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public final a()V
  .registers 1
    return-void
.end method

.method public final a(Lorg/json/JSONObject;)V
  .registers 2
    invoke-static { }, Lcom/baidu/trace/b/g;->a()I
    move-result p1
    sput p1, Lcom/baidu/trace/b/g;->d:I
    return-void
.end method
