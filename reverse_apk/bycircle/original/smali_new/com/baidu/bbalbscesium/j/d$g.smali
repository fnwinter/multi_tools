.class Lcom/baidu/bbalbscesium/j/d$g;
.super Ljava/lang/Object;
.source ""

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/baidu/bbalbscesium/j/d;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 8
  name = "g"
.end annotation

.field private a:Ljava/lang/reflect/Method;

.field private b:Ljava/lang/reflect/Method;

.field private c:Ljava/lang/reflect/Method;

.field private d:Ljava/lang/reflect/Method;

.field private e:Ljava/lang/reflect/Method;

.method constructor <init>()V
  .registers 1
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public a(Landroid/content/Context;Landroid/net/Uri;III)I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/baidu/bbalbscesium/i/i$a;
    }
  .end annotation
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 7
  :L0
    iget-object v0, p0, Lcom/baidu/bbalbscesium/j/d$g;->a:Ljava/lang/reflect/Method;
    invoke-static { p3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p3
    invoke-static { p4 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p4
    invoke-static { p5 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p5
    filled-new-array { p2, p3, p4, p5 }, [Ljava/lang/Object;
    move-result-object p2
    invoke-virtual { v0, p1, p2 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Ljava/lang/Integer;
    invoke-virtual { p1 }, Ljava/lang/Integer;->intValue()I
    move-result p1
  :L1
    return p1
  :L2
    move-exception p1
    new-instance p2, Lcom/baidu/bbalbscesium/i/i$a;
    invoke-direct { p2, p1 }, Lcom/baidu/bbalbscesium/i/i$a;-><init>(Ljava/lang/Throwable;)V
    throw p2
.end method

.method a()V
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L1
  .registers 9
  :L0
    invoke-static { }, Lcom/baidu/bbalbscesium/i/h;->a()[B
    move-result-object v0
    invoke-static { v0 }, Lcom/baidu/bbalbscesium/i/i;->a([B)Ljava/lang/String;
    move-result-object v0
    const-class v1, Landroid/content/Context;
    const/4 v2, 4
    new-array v2, v2, [Ljava/lang/Class;
    const-class v3, Landroid/net/Uri;
    const/4 v4, 0
    aput-object v3, v2, v4
    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;
    const/4 v5, 1
    aput-object v3, v2, v5
    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;
    const/4 v6, 2
    aput-object v3, v2, v6
    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;
    const/4 v7, 3
    aput-object v3, v2, v7
    invoke-static { v1, v0, v2 }, Lcom/baidu/bbalbscesium/i/i;->a(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v0
    iput-object v0, p0, Lcom/baidu/bbalbscesium/j/d$g;->a:Ljava/lang/reflect/Method;
    invoke-static { }, Lcom/baidu/bbalbscesium/i/h;->d()[B
    move-result-object v0
    invoke-static { v0 }, Lcom/baidu/bbalbscesium/i/i;->a([B)Ljava/lang/String;
    move-result-object v0
    const-class v1, Landroid/content/Context;
    new-array v2, v7, [Ljava/lang/Class;
    const-class v3, Ljava/lang/String;
    aput-object v3, v2, v4
    const-class v3, Landroid/net/Uri;
    aput-object v3, v2, v5
    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;
    aput-object v3, v2, v6
    invoke-static { v1, v0, v2 }, Lcom/baidu/bbalbscesium/i/i;->a(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v0
    iput-object v0, p0, Lcom/baidu/bbalbscesium/j/d$g;->b:Ljava/lang/reflect/Method;
    invoke-static { }, Lcom/baidu/bbalbscesium/i/h;->g()[B
    move-result-object v0
    invoke-static { v0 }, Lcom/baidu/bbalbscesium/i/i;->a([B)Ljava/lang/String;
    move-result-object v0
    const-class v1, Landroid/content/ContentResolver;
    new-array v2, v6, [Ljava/lang/Class;
    const-class v3, Landroid/net/Uri;
    aput-object v3, v2, v4
    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;
    aput-object v3, v2, v5
    invoke-static { v1, v0, v2 }, Lcom/baidu/bbalbscesium/i/i;->a(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v0
    iput-object v0, p0, Lcom/baidu/bbalbscesium/j/d$g;->c:Ljava/lang/reflect/Method;
    invoke-static { }, Lcom/baidu/bbalbscesium/i/h;->f()[B
    move-result-object v0
    invoke-static { v0 }, Lcom/baidu/bbalbscesium/i/i;->a([B)Ljava/lang/String;
    move-result-object v0
    const-class v1, Landroid/content/Context;
    new-array v2, v6, [Ljava/lang/Class;
    const-class v3, Landroid/net/Uri;
    aput-object v3, v2, v4
    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;
    aput-object v3, v2, v5
    invoke-static { v1, v0, v2 }, Lcom/baidu/bbalbscesium/i/i;->a(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v0
    iput-object v0, p0, Lcom/baidu/bbalbscesium/j/d$g;->d:Ljava/lang/reflect/Method;
    invoke-static { }, Lcom/baidu/bbalbscesium/i/h;->e()[B
    move-result-object v0
    invoke-static { v0 }, Lcom/baidu/bbalbscesium/i/i;->a([B)Ljava/lang/String;
    move-result-object v0
    const-class v1, Landroid/content/ContentResolver;
    new-array v2, v6, [Ljava/lang/Class;
    const-class v3, Landroid/net/Uri;
    aput-object v3, v2, v4
    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;
    aput-object v3, v2, v5
    invoke-static { v1, v0, v2 }, Lcom/baidu/bbalbscesium/i/i;->a(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v0
    iput-object v0, p0, Lcom/baidu/bbalbscesium/j/d$g;->e:Ljava/lang/reflect/Method;
  :L1
    return-void
.end method

.method public a(Landroid/content/ContentResolver;Landroid/net/Uri;I)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/baidu/bbalbscesium/i/i$a;
    }
  .end annotation
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 5
  :L0
    iget-object v0, p0, Lcom/baidu/bbalbscesium/j/d$g;->e:Ljava/lang/reflect/Method;
    invoke-static { p3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p3
    filled-new-array { p2, p3 }, [Ljava/lang/Object;
    move-result-object p2
    invoke-virtual { v0, p1, p2 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
  :L1
    return-void
  :L2
    move-exception p1
    new-instance p2, Lcom/baidu/bbalbscesium/i/i$a;
    invoke-direct { p2, p1 }, Lcom/baidu/bbalbscesium/i/i$a;-><init>(Ljava/lang/Throwable;)V
    throw p2
.end method

.method public a(Landroid/content/Context;Landroid/net/Uri;I)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/baidu/bbalbscesium/i/i$a;
    }
  .end annotation
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 5
  :L0
    iget-object v0, p0, Lcom/baidu/bbalbscesium/j/d$g;->d:Ljava/lang/reflect/Method;
    invoke-static { p3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p3
    filled-new-array { p2, p3 }, [Ljava/lang/Object;
    move-result-object p2
    invoke-virtual { v0, p1, p2 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
  :L1
    return-void
  :L2
    move-exception p1
    new-instance p2, Lcom/baidu/bbalbscesium/i/i$a;
    invoke-direct { p2, p1 }, Lcom/baidu/bbalbscesium/i/i$a;-><init>(Ljava/lang/Throwable;)V
    throw p2
.end method

.method public a(Landroid/content/Context;Ljava/lang/String;Landroid/net/Uri;I)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/baidu/bbalbscesium/i/i$a;
    }
  .end annotation
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 6
  :L0
    iget-object v0, p0, Lcom/baidu/bbalbscesium/j/d$g;->b:Ljava/lang/reflect/Method;
    invoke-static { p4 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p4
    filled-new-array { p2, p3, p4 }, [Ljava/lang/Object;
    move-result-object p2
    invoke-virtual { v0, p1, p2 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
  :L1
    return-void
  :L2
    move-exception p1
    new-instance p2, Lcom/baidu/bbalbscesium/i/i$a;
    invoke-direct { p2, p1 }, Lcom/baidu/bbalbscesium/i/i$a;-><init>(Ljava/lang/Throwable;)V
    throw p2
.end method

.method public b(Landroid/content/ContentResolver;Landroid/net/Uri;I)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/baidu/bbalbscesium/i/i$a;
    }
  .end annotation
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 5
  :L0
    iget-object v0, p0, Lcom/baidu/bbalbscesium/j/d$g;->c:Ljava/lang/reflect/Method;
    invoke-static { p3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p3
    filled-new-array { p2, p3 }, [Ljava/lang/Object;
    move-result-object p2
    invoke-virtual { v0, p1, p2 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
  :L1
    return-void
  :L2
    move-exception p1
    new-instance p2, Lcom/baidu/bbalbscesium/i/i$a;
    invoke-direct { p2, p1 }, Lcom/baidu/bbalbscesium/i/i$a;-><init>(Ljava/lang/Throwable;)V
    throw p2
.end method
