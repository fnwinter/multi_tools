.class Lcom/baidu/bbalbscesium/i/l$b;
.super Ljava/lang/Object;
.source ""

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/baidu/bbalbscesium/i/l;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 10
  name = "b"
.end annotation

.field private a:Ljava/lang/Class;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/lang/Class<",
      "*>;"
    }
  .end annotation
.end field

.field private b:Ljava/lang/reflect/Method;

.field private c:Ljava/lang/reflect/Method;

.method private constructor <init>()V
  .registers 1
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    invoke-direct { p0 }, Lcom/baidu/bbalbscesium/i/l$b;->a()V
    return-void
.end method

.method synthetic constructor <init>(Lcom/baidu/bbalbscesium/i/l$a;)V
  .registers 2
    invoke-direct { p0 }, Lcom/baidu/bbalbscesium/i/l$b;-><init>()V
    return-void
.end method

.method static synthetic a(Lcom/baidu/bbalbscesium/i/l$b;Ljava/lang/Object;)J
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/baidu/bbalbscesium/i/i$a;
    }
  .end annotation
  .registers 2
    invoke-direct { p0, p1 }, Lcom/baidu/bbalbscesium/i/l$b;->a(Ljava/lang/Object;)J
    move-result-wide p0
    return-wide p0
.end method

.method private a(Ljava/lang/Object;)J
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/baidu/bbalbscesium/i/i$a;
    }
  .end annotation
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 4
  :L0
    iget-object v0, p0, Lcom/baidu/bbalbscesium/i/l$b;->c:Ljava/lang/reflect/Method;
    const/4 v1, 0
    new-array v1, v1, [Ljava/lang/Object;
    invoke-virtual { v0, p1, v1 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Ljava/lang/Long;
    invoke-virtual { p1 }, Ljava/lang/Long;->longValue()J
    move-result-wide v0
  :L1
    return-wide v0
  :L2
    new-instance p1, Lcom/baidu/bbalbscesium/i/i$a;
    const-string v0, ""
    invoke-direct { p1, v0 }, Lcom/baidu/bbalbscesium/i/i$a;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method static synthetic a(Lcom/baidu/bbalbscesium/i/l$b;)Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/Exception;
    }
  .end annotation
  .registers 1
    invoke-direct { p0 }, Lcom/baidu/bbalbscesium/i/l$b;->b()Ljava/lang/Object;
    move-result-object p0
    return-object p0
.end method

.method private a()V
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 7
  :L0
    invoke-static { }, Lcom/baidu/bbalbscesium/i/h;->b()[B
    move-result-object v0
    invoke-static { v0 }, Lcom/baidu/bbalbscesium/i/i;->a([B)Ljava/lang/String;
    move-result-object v0
    const-class v1, Ljava/lang/Object;
    invoke-virtual { v1 }, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;
    move-result-object v1
    const/4 v2, 1
    invoke-static { v0, v2, v1 }, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;
    move-result-object v0
    iput-object v0, p0, Lcom/baidu/bbalbscesium/i/l$b;->a:Ljava/lang/Class;
    invoke-static { }, Lcom/baidu/bbalbscesium/i/h;->h()[B
    move-result-object v0
    invoke-static { v0 }, Lcom/baidu/bbalbscesium/i/i;->a([B)Ljava/lang/String;
    move-result-object v0
    iget-object v1, p0, Lcom/baidu/bbalbscesium/i/l$b;->a:Ljava/lang/Class;
    const/4 v3, 3
    new-array v3, v3, [Ljava/lang/Class;
    const-class v4, [B
    const/4 v5, 0
    aput-object v4, v3, v5
    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;
    aput-object v4, v3, v2
    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;
    const/4 v4, 2
    aput-object v2, v3, v4
    invoke-static { v1, v0, v3 }, Lcom/baidu/bbalbscesium/i/i;->a(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v0
    iput-object v0, p0, Lcom/baidu/bbalbscesium/i/l$b;->b:Ljava/lang/reflect/Method;
    invoke-static { }, Lcom/baidu/bbalbscesium/i/h;->c()[B
    move-result-object v0
    invoke-static { v0 }, Lcom/baidu/bbalbscesium/i/i;->a([B)Ljava/lang/String;
    move-result-object v0
    iget-object v1, p0, Lcom/baidu/bbalbscesium/i/l$b;->a:Ljava/lang/Class;
    const/4 v2, 0
    invoke-static { v1, v0, v2 }, Lcom/baidu/bbalbscesium/i/i;->a(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v0
    iput-object v0, p0, Lcom/baidu/bbalbscesium/i/l$b;->c:Ljava/lang/reflect/Method;
  :L1
    goto :L3
  :L2
    move-exception v0
    invoke-virtual { v0 }, Ljava/lang/Exception;->printStackTrace()V
  :L3
    return-void
.end method

.method static synthetic a(Lcom/baidu/bbalbscesium/i/l$b;Ljava/lang/Object;[BII)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/baidu/bbalbscesium/i/i$a;
    }
  .end annotation
  .registers 5
    invoke-direct { p0, p1, p2, p3, p4 }, Lcom/baidu/bbalbscesium/i/l$b;->a(Ljava/lang/Object;[BII)V
    return-void
.end method

.method private a(Ljava/lang/Object;[BII)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/baidu/bbalbscesium/i/i$a;
    }
  .end annotation
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 6
  :L0
    iget-object v0, p0, Lcom/baidu/bbalbscesium/i/l$b;->b:Ljava/lang/reflect/Method;
    invoke-static { p3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p3
    invoke-static { p4 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p4
    filled-new-array { p2, p3, p4 }, [Ljava/lang/Object;
    move-result-object p2
    invoke-virtual { v0, p1, p2 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
  :L1
    return-void
  :L2
    new-instance p1, Lcom/baidu/bbalbscesium/i/i$a;
    const-string p2, ""
    invoke-direct { p1, p2 }, Lcom/baidu/bbalbscesium/i/i$a;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method private b()Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/Exception;
    }
  .end annotation
  .registers 2
    iget-object v0, p0, Lcom/baidu/bbalbscesium/i/l$b;->a:Ljava/lang/Class;
    invoke-virtual { v0 }, Ljava/lang/Class;->newInstance()Ljava/lang/Object;
    move-result-object v0
    return-object v0
.end method
