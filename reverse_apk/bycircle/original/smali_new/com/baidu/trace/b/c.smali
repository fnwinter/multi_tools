.class final Lcom/baidu/trace/b/c;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;

.field private synthetic a:Ljava/lang/StringBuffer;

.field private synthetic b:Lcom/baidu/trace/b/a$d;

.method constructor <init>(Lcom/baidu/trace/b/a$d;Ljava/lang/StringBuffer;)V
  .registers 3
    iput-object p1, p0, Lcom/baidu/trace/b/c;->b:Lcom/baidu/trace/b/a$d;
    iput-object p2, p0, Lcom/baidu/trace/b/c;->a:Ljava/lang/StringBuffer;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public final run()V
  .registers 8
    iget-object v0, p0, Lcom/baidu/trace/b/c;->a:Ljava/lang/StringBuffer;
    invoke-virtual { v0 }, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-nez v0, :L0
    iget-object v0, p0, Lcom/baidu/trace/b/c;->b:Lcom/baidu/trace/b/a$d;
    iget v0, v0, Lcom/baidu/trace/b/a$d;->a:I
    iget-object v1, p0, Lcom/baidu/trace/b/c;->b:Lcom/baidu/trace/b/a$d;
    iget-object v1, v1, Lcom/baidu/trace/b/a$d;->f:Lcom/baidu/trace/model/BaseRequest;
    iget-object v2, p0, Lcom/baidu/trace/b/c;->a:Ljava/lang/StringBuffer;
    invoke-virtual { v2 }, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;
    move-result-object v2
    iget-object v3, p0, Lcom/baidu/trace/b/c;->b:Lcom/baidu/trace/b/a$d;
    iget v3, v3, Lcom/baidu/trace/b/a$d;->b:I
    iget-object v4, p0, Lcom/baidu/trace/b/c;->b:Lcom/baidu/trace/b/a$d;
    iget-object v4, v4, Lcom/baidu/trace/b/a$d;->g:Ljava/lang/Object;
    invoke-static { v0, v1, v2, v3, v4 }, Lcom/baidu/trace/b/a$d;->\u002d$$Nest$sma(ILcom/baidu/trace/model/BaseRequest;Ljava/lang/String;ILjava/lang/Object;)V
    return-void
  :L0
    iget-object v0, p0, Lcom/baidu/trace/b/c;->b:Lcom/baidu/trace/b/a$d;
    iget v1, v0, Lcom/baidu/trace/b/a$d;->a:I
    iget-object v0, p0, Lcom/baidu/trace/b/c;->b:Lcom/baidu/trace/b/a$d;
    iget-object v2, v0, Lcom/baidu/trace/b/a$d;->f:Lcom/baidu/trace/model/BaseRequest;
    iget-object v0, p0, Lcom/baidu/trace/b/c;->b:Lcom/baidu/trace/b/a$d;
    iget v5, v0, Lcom/baidu/trace/b/a$d;->b:I
    iget-object v0, p0, Lcom/baidu/trace/b/c;->b:Lcom/baidu/trace/b/a$d;
    iget-object v6, v0, Lcom/baidu/trace/b/a$d;->g:Ljava/lang/Object;
    const/16 v3, 14001
    const-string/jumbo v4, "\u8bf7\u6c42\u5931\u8d25"
    invoke-static/range { v1 .. v6 }, Lcom/baidu/trace/b/a$d;->\u002d$$Nest$sma(ILcom/baidu/trace/model/BaseRequest;ILjava/lang/String;ILjava/lang/Object;)V
    return-void
.end method
