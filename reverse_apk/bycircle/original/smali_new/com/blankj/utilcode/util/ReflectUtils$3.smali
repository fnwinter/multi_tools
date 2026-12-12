.class Lcom/blankj/utilcode/util/ReflectUtils$3;
.super Ljava/lang/Object;
.implements Ljava/lang/reflect/InvocationHandler;
.source "ReflectUtils.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/blankj/utilcode/util/ReflectUtils;->proxy(Ljava/lang/Class;)Ljava/lang/Object;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/blankj/utilcode/util/ReflectUtils;

.field final synthetic val$isMap:Z

.method constructor <init>(Lcom/blankj/utilcode/util/ReflectUtils;Z)V
  .registers 3
  .line 435
    iput-object p1, p0, Lcom/blankj/utilcode/util/ReflectUtils$3;->this$0:Lcom/blankj/utilcode/util/ReflectUtils;
    iput-boolean p2, p0, Lcom/blankj/utilcode/util/ReflectUtils$3;->val$isMap:Z
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public invoke(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
  .catch Lcom/blankj/utilcode/util/ReflectUtils$ReflectException; { :L0 .. :L1 } :L2
  .registers 9
  .line 439
    invoke-virtual { p2 }, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;
    move-result-object p1
  :L0
  .line 441
    iget-object p2, p0, Lcom/blankj/utilcode/util/ReflectUtils$3;->this$0:Lcom/blankj/utilcode/util/ReflectUtils;
    invoke-static { p2 }, Lcom/blankj/utilcode/util/ReflectUtils;->access$100(Lcom/blankj/utilcode/util/ReflectUtils;)Ljava/lang/Object;
    move-result-object p2
    invoke-static { p2 }, Lcom/blankj/utilcode/util/ReflectUtils;->reflect(Ljava/lang/Object;)Lcom/blankj/utilcode/util/ReflectUtils;
    move-result-object p2
    invoke-virtual { p2, p1, p3 }, Lcom/blankj/utilcode/util/ReflectUtils;->method(Ljava/lang/String;[Ljava/lang/Object;)Lcom/blankj/utilcode/util/ReflectUtils;
    move-result-object p2
    invoke-virtual { p2 }, Lcom/blankj/utilcode/util/ReflectUtils;->get()Ljava/lang/Object;
    move-result-object p1
  :L1
    return-object p1
  :L2
    move-exception p2
  .line 443
    iget-boolean v0, p0, Lcom/blankj/utilcode/util/ReflectUtils$3;->val$isMap:Z
    if-eqz v0, :L7
  .line 444
    iget-object v0, p0, Lcom/blankj/utilcode/util/ReflectUtils$3;->this$0:Lcom/blankj/utilcode/util/ReflectUtils;
    invoke-static { v0 }, Lcom/blankj/utilcode/util/ReflectUtils;->access$100(Lcom/blankj/utilcode/util/ReflectUtils;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/util/Map;
    const/4 v1, 0
    if-nez p3, :L3
    move v2, v1
    goto :L4
  :L3
  .line 445
    array-length v2, p3
  :L4
    const/4 v3, 3
    if-nez v2, :L5
  .line 447
    const-string v4, "get"
    invoke-virtual { p1, v4 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v4
    if-eqz v4, :L5
  .line 448
    invoke-virtual { p1, v3 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object p1
    invoke-static { p1 }, Lcom/blankj/utilcode/util/ReflectUtils;->access$200(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
    invoke-interface { v0, p1 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    return-object p1
  :L5
    if-nez v2, :L6
  .line 449
    const-string v4, "is"
    invoke-virtual { p1, v4 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v4
    if-eqz v4, :L6
    const/4 p2, 2
  .line 450
    invoke-virtual { p1, p2 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object p1
    invoke-static { p1 }, Lcom/blankj/utilcode/util/ReflectUtils;->access$200(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
    invoke-interface { v0, p1 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    return-object p1
  :L6
    const/4 v4, 1
    if-ne v2, v4, :L7
  .line 451
    const-string v2, "set"
    invoke-virtual { p1, v2 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :L7
  .line 452
    invoke-virtual { p1, v3 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object p1
    invoke-static { p1 }, Lcom/blankj/utilcode/util/ReflectUtils;->access$200(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
    aget-object p2, p3, v1
    invoke-interface { v0, p1, p2 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    const/4 p1, 0
    return-object p1
  :L7
  .line 456
    throw p2
.end method
