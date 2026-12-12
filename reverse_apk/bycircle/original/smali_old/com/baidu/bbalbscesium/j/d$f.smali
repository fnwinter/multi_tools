.class Lcom/baidu/bbalbscesium/j/d$f;
.super Ljava/lang/Object;
.source ""

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/baidu/bbalbscesium/j/d;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 8
  name = "f"
.end annotation

.field public a:I

.field public b:I

.field public c:I

.method constructor <init>()V
  .registers 2
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/16 v0, 16
    iput v0, p0, Lcom/baidu/bbalbscesium/j/d$f;->c:I
    return-void
.end method

.method public toString()Ljava/lang/String;
  .registers 2
    const-string v0, ""
    return-object v0
.end method
