.class public abstract Lcom/baidu/bbalbscesium/j/a$c;
.super Ljava/lang/Object;
.source ""

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/baidu/bbalbscesium/j/a;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 1033
  name = "c"
.end annotation

.field private final static e:Ljava/lang/String; = "target-pkg-"

.field private final static f:I = 3

.field private a:Lcom/baidu/bbalbscesium/n/a$a;

.field private b:Ljava/lang/String;

.field private c:Ljava/lang/String;

.field private d:Z

.method public constructor <init>(Lcom/baidu/bbalbscesium/n/a$a;Ljava/lang/String;)V
  .registers 4
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/baidu/bbalbscesium/j/a$c;->d:Z
    iput-object p1, p0, Lcom/baidu/bbalbscesium/j/a$c;->a:Lcom/baidu/bbalbscesium/n/a$a;
    iput-object p2, p0, Lcom/baidu/bbalbscesium/j/a$c;->b:Ljava/lang/String;
    new-instance p1, Ljava/lang/StringBuilder;
    const-string v0, "target-pkg-"
    invoke-direct { p1, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p2 }, Ljava/lang/String;->getBytes()[B
    move-result-object p2
    const/4 v0, 3
    invoke-static { p2, v0 }, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;
    move-result-object p2
    invoke-virtual { p1, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/baidu/bbalbscesium/j/a$c;->c:Ljava/lang/String;
    return-void
.end method

.method public abstract a(Lorg/json/JSONObject;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lorg/json/JSONException;
    }
  .end annotation
.end method

.method public a(Z)V
  .registers 2
    iput-boolean p1, p0, Lcom/baidu/bbalbscesium/j/a$c;->d:Z
    return-void
.end method

.method public a()Z
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 6
    iget-boolean v0, p0, Lcom/baidu/bbalbscesium/j/a$c;->d:Z
    const/4 v1, 0
    if-eqz v0, :L2
  :L0
    new-instance v0, Lorg/json/JSONObject;
    invoke-direct { v0 }, Lorg/json/JSONObject;-><init>()V
    invoke-virtual { p0, v0 }, Lcom/baidu/bbalbscesium/j/a$c;->b(Lorg/json/JSONObject;)V
    iget-object v2, p0, Lcom/baidu/bbalbscesium/j/a$c;->a:Lcom/baidu/bbalbscesium/n/a$a;
    iget-object v3, p0, Lcom/baidu/bbalbscesium/j/a$c;->c:Ljava/lang/String;
    invoke-virtual { v0 }, Lorg/json/JSONObject;->toString()Ljava/lang/String;
    move-result-object v0
    const/4 v4, 1
    invoke-virtual { v2, v3, v0, v4 }, Lcom/baidu/bbalbscesium/n/a$a;->a(Ljava/lang/String;Ljava/lang/String;Z)Z
    invoke-virtual { p0, v1 }, Lcom/baidu/bbalbscesium/j/a$c;->a(Z)V
  :L1
    return v4
  :L2
    return v1
.end method

.method public abstract b(Lorg/json/JSONObject;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lorg/json/JSONException;
    }
  .end annotation
.end method

.method public b()Z
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 5
    iget-object v0, p0, Lcom/baidu/bbalbscesium/j/a$c;->a:Lcom/baidu/bbalbscesium/n/a$a;
    iget-object v1, p0, Lcom/baidu/bbalbscesium/j/a$c;->c:Ljava/lang/String;
    const/4 v2, 1
    invoke-virtual { v0, v1, v2 }, Lcom/baidu/bbalbscesium/n/a$a;->a(Ljava/lang/String;Z)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v1
    const/4 v3, 0
    if-nez v1, :L2
  :L0
    new-instance v1, Lorg/json/JSONObject;
    invoke-direct { v1, v0 }, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    invoke-virtual { p0, v1 }, Lcom/baidu/bbalbscesium/j/a$c;->a(Lorg/json/JSONObject;)V
    invoke-virtual { p0, v3 }, Lcom/baidu/bbalbscesium/j/a$c;->a(Z)V
  :L1
    return v2
  :L2
    return v3
.end method
