.class final Lcom/baidu/trace/l;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;

.field private synthetic a:Lcom/baidu/trace/api/bos/OnBosListener;

.field private synthetic b:Lcom/baidu/trace/api/bos/BosGetObjectResponse;

.method constructor <init>(Lcom/baidu/trace/api/bos/OnBosListener;Lcom/baidu/trace/api/bos/BosGetObjectResponse;)V
  .registers 3
    iput-object p1, p0, Lcom/baidu/trace/l;->a:Lcom/baidu/trace/api/bos/OnBosListener;
    iput-object p2, p0, Lcom/baidu/trace/l;->b:Lcom/baidu/trace/api/bos/BosGetObjectResponse;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public final run()V
  .registers 3
    iget-object v0, p0, Lcom/baidu/trace/l;->a:Lcom/baidu/trace/api/bos/OnBosListener;
    iget-object v1, p0, Lcom/baidu/trace/l;->b:Lcom/baidu/trace/api/bos/BosGetObjectResponse;
    invoke-interface { v0, v1 }, Lcom/baidu/trace/api/bos/OnBosListener;->onGetObjectCallback(Lcom/baidu/trace/api/bos/BosGetObjectResponse;)V
    return-void
.end method
