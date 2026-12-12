.class final Lcom/baidu/trace/m;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;

.field private synthetic a:I

.field private synthetic b:Lcom/baidu/trace/api/bos/OnBosListener;

.field private synthetic c:Lcom/baidu/trace/api/bos/BosObjectResponse;

.method constructor <init>(ILcom/baidu/trace/api/bos/OnBosListener;Lcom/baidu/trace/api/bos/BosObjectResponse;)V
  .registers 4
    iput p1, p0, Lcom/baidu/trace/m;->a:I
    iput-object p2, p0, Lcom/baidu/trace/m;->b:Lcom/baidu/trace/api/bos/OnBosListener;
    iput-object p3, p0, Lcom/baidu/trace/m;->c:Lcom/baidu/trace/api/bos/BosObjectResponse;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public final run()V
  .registers 3
    iget v0, p0, Lcom/baidu/trace/m;->a:I
    const/4 v1, 1
    if-eq v0, v1, :L2
    const/4 v1, 2
    if-eq v0, v1, :L0
    goto :L1
  :L0
    iget-object v0, p0, Lcom/baidu/trace/m;->b:Lcom/baidu/trace/api/bos/OnBosListener;
    iget-object v1, p0, Lcom/baidu/trace/m;->c:Lcom/baidu/trace/api/bos/BosObjectResponse;
    check-cast v1, Lcom/baidu/trace/api/bos/BosGetObjectResponse;
    invoke-interface { v0, v1 }, Lcom/baidu/trace/api/bos/OnBosListener;->onGetObjectCallback(Lcom/baidu/trace/api/bos/BosGetObjectResponse;)V
  :L1
    return-void
  :L2
    iget-object v0, p0, Lcom/baidu/trace/m;->b:Lcom/baidu/trace/api/bos/OnBosListener;
    iget-object v1, p0, Lcom/baidu/trace/m;->c:Lcom/baidu/trace/api/bos/BosObjectResponse;
    check-cast v1, Lcom/baidu/trace/api/bos/BosPutObjectResponse;
    invoke-interface { v0, v1 }, Lcom/baidu/trace/api/bos/OnBosListener;->onPutObjectCallback(Lcom/baidu/trace/api/bos/BosPutObjectResponse;)V
    return-void
.end method
