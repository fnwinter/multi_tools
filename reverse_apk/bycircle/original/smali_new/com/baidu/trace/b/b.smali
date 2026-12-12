.class final Lcom/baidu/trace/b/b;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;

.field private synthetic a:Lcom/baidu/trace/b/a$d;

.method constructor <init>(Lcom/baidu/trace/b/a$d;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/b/b;->a:Lcom/baidu/trace/b/a$d;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public final run()V
  .registers 8
    iget-object v0, p0, Lcom/baidu/trace/b/b;->a:Lcom/baidu/trace/b/a$d;
    iget v1, v0, Lcom/baidu/trace/b/a$d;->a:I
    iget-object v0, p0, Lcom/baidu/trace/b/b;->a:Lcom/baidu/trace/b/a$d;
    iget-object v2, v0, Lcom/baidu/trace/b/a$d;->f:Lcom/baidu/trace/model/BaseRequest;
    iget-object v0, p0, Lcom/baidu/trace/b/b;->a:Lcom/baidu/trace/b/a$d;
    iget v5, v0, Lcom/baidu/trace/b/a$d;->b:I
    iget-object v0, p0, Lcom/baidu/trace/b/b;->a:Lcom/baidu/trace/b/a$d;
    iget-object v6, v0, Lcom/baidu/trace/b/a$d;->g:Ljava/lang/Object;
    const/16 v3, 14002
    const-string/jumbo v4, "\u7f51\u7edc\u4e0d\u53ef\u7528"
    invoke-static/range { v1 .. v6 }, Lcom/baidu/trace/b/a$d;->\u002d$$Nest$sma(ILcom/baidu/trace/model/BaseRequest;ILjava/lang/String;ILjava/lang/Object;)V
    return-void
.end method
