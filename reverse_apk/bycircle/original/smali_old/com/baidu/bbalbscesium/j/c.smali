.class public Lcom/baidu/bbalbscesium/j/c;
.super Lcom/baidu/bbalbscesium/j/a;
.source ""

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/baidu/bbalbscesium/j/c$a;,
    Lcom/baidu/bbalbscesium/j/c$c;,
    Lcom/baidu/bbalbscesium/j/c$b;
  }
.end annotation

.field private final static i:Ljava/lang/String; = "isc"

.field private final static j:I = 448

.field private final static k:I = 256

.field private final static l:I = 128

.field private final static m:I = 64

.field private final static n:I = 56

.field private final static o:I = 32

.field private final static p:I = 16

.field private final static q:I = 8

.field private final static r:I = 7

.field private final static s:I = 4

.field private final static t:I = 2

.field private final static u:I = 1

.field private final static v:I = -100

.field g:Lcom/baidu/bbalbscesium/n/a$a;

.field private h:Lcom/baidu/bbalbscesium/j/c$b;

.method public constructor <init>()V
  .registers 4
    const-string v0, "isc"
    const-wide/32 v1, 8000000
    invoke-direct { p0, v0, v1, v2 }, Lcom/baidu/bbalbscesium/j/a;-><init>(Ljava/lang/String;J)V
    new-instance v0, Lcom/baidu/bbalbscesium/j/c$b;
    invoke-direct { v0, p0 }, Lcom/baidu/bbalbscesium/j/c$b;-><init>(Lcom/baidu/bbalbscesium/j/c;)V
    iput-object v0, p0, Lcom/baidu/bbalbscesium/j/c;->h:Lcom/baidu/bbalbscesium/j/c$b;
    return-void
.end method

.method static synthetic a(Ljava/io/File;Z)Z
  .registers 2
    invoke-static { p0, p1 }, Lcom/baidu/bbalbscesium/j/c;->b(Ljava/io/File;Z)Z
    move-result p0
    return p0
.end method

.method private b(Lcom/baidu/bbalbscesium/j/a$e;Lcom/baidu/bbalbscesium/h$a;)Lcom/baidu/bbalbscesium/j/a$f;
  .registers 5
    iget-object p1, p0, Lcom/baidu/bbalbscesium/j/c;->h:Lcom/baidu/bbalbscesium/j/c$b;
    invoke-virtual { p1 }, Lcom/baidu/bbalbscesium/j/c$b;->e()Z
    iget-object p1, p0, Lcom/baidu/bbalbscesium/j/c;->g:Lcom/baidu/bbalbscesium/n/a$a;
    invoke-virtual { p1 }, Lcom/baidu/bbalbscesium/n/a$a;->a()V
    iget-object p1, p0, Lcom/baidu/bbalbscesium/j/c;->h:Lcom/baidu/bbalbscesium/j/c$b;
    invoke-virtual { p1 }, Lcom/baidu/bbalbscesium/j/c$b;->a()Lcom/baidu/bbalbscesium/h$a;
    move-result-object p1
    invoke-virtual { p2, p1 }, Lcom/baidu/bbalbscesium/h$a;->equals(Ljava/lang/Object;)Z
    move-result p1
    if-eqz p1, :L0
    invoke-static { }, Lcom/baidu/bbalbscesium/j/a$f;->d()Lcom/baidu/bbalbscesium/j/a$f;
    move-result-object p1
    return-object p1
  :L0
    iget-object p1, p0, Lcom/baidu/bbalbscesium/j/c;->h:Lcom/baidu/bbalbscesium/j/c$b;
    invoke-virtual { p1, p2 }, Lcom/baidu/bbalbscesium/j/c$b;->a(Lcom/baidu/bbalbscesium/h$a;)V
    iget-object p1, p0, Lcom/baidu/bbalbscesium/j/c;->h:Lcom/baidu/bbalbscesium/j/c$b;
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v0
    invoke-virtual { p1, v0, v1 }, Lcom/baidu/bbalbscesium/j/c$b;->b(J)V
    invoke-static { }, Lcom/baidu/bbalbscesium/j/a$f;->d()Lcom/baidu/bbalbscesium/j/a$f;
    move-result-object p1
    return-object p1
.end method

.method private static b(Ljava/io/File;Z)Z
  .catchall { :L1 .. :L2 } :L3
  .registers 2
    if-eqz p1, :L0
    const/16 p1, 436
    goto :L1
  :L0
    const/16 p1, 432
  :L1
    invoke-virtual { p0 }, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;
    move-result-object p0
    invoke-static { p0, p1 }, Landroid/system/Os;->chmod(Ljava/lang/String;I)V
  :L2
    const/4 p0, 1
    return p0
  :L3
    const/4 p0, 0
    return p0
.end method

.method private c()V
  .registers 7
    iget-object v0, p0, Lcom/baidu/bbalbscesium/j/c;->g:Lcom/baidu/bbalbscesium/n/a$a;
    iget-object v1, p0, Lcom/baidu/bbalbscesium/j/a;->a:Lcom/baidu/bbalbscesium/j/a$b;
    iget-object v1, v1, Lcom/baidu/bbalbscesium/j/a$b;->b:Lcom/baidu/bbalbscesium/n/a;
    invoke-static { v0, v1 }, Lcom/baidu/bbalbscesium/j/c$a;->a(Lcom/baidu/bbalbscesium/n/a$a;Lcom/baidu/bbalbscesium/n/a;)Z
    move-result v0
    if-eqz v0, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 2
  :L1
    iget-object v1, p0, Lcom/baidu/bbalbscesium/j/c;->h:Lcom/baidu/bbalbscesium/j/c$b;
    int-to-long v2, v0
    const-wide/16 v4, 3
    invoke-virtual { v1, v2, v3, v4, v5 }, Lcom/baidu/bbalbscesium/j/c$b;->a(JJ)V
    return-void
.end method

.method public a(Lcom/baidu/bbalbscesium/j/a$e;Lcom/baidu/bbalbscesium/h$a;)Lcom/baidu/bbalbscesium/j/a$f;
  .registers 3
    invoke-static { }, Lcom/baidu/bbalbscesium/j/a$f;->d()Lcom/baidu/bbalbscesium/j/a$f;
    move-result-object p1
    return-object p1
.end method

.method public a(Ljava/lang/String;Lcom/baidu/bbalbscesium/j/a$g;)Lcom/baidu/bbalbscesium/j/a$h;
  .catch Landroid/content/pm/PackageManager$NameNotFoundException; { :L0 .. :L1 } :L2
  .registers 10
    iget-object v0, p0, Lcom/baidu/bbalbscesium/j/a;->a:Lcom/baidu/bbalbscesium/j/a$b;
    iget-object v0, v0, Lcom/baidu/bbalbscesium/j/a$b;->a:Landroid/content/Context;
    invoke-virtual { v0 }, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object v0
    const/4 v1, 0
    const/4 v2, 0
  :L0
    invoke-virtual { v0, p1, v1 }, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;
    move-result-object v0
  :L1
    goto :L3
  :L2
    move-object v0, v2
  :L3
    const/4 v1, -2
    if-nez v0, :L4
    invoke-static { v1 }, Lcom/baidu/bbalbscesium/j/a$h;->a(I)Lcom/baidu/bbalbscesium/j/a$h;
    move-result-object p1
    return-object p1
  :L4
    iget-boolean v3, p2, Lcom/baidu/bbalbscesium/j/a$g;->a:Z
    if-eqz v3, :L6
    new-instance v2, Lcom/baidu/bbalbscesium/j/c$c;
    invoke-direct { v2, p0, p1 }, Lcom/baidu/bbalbscesium/j/c$c;-><init>(Lcom/baidu/bbalbscesium/j/c;Ljava/lang/String;)V
    invoke-virtual { v2 }, Lcom/baidu/bbalbscesium/j/a$c;->b()Z
    invoke-virtual { v2 }, Lcom/baidu/bbalbscesium/j/c$c;->e()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { p1, v3 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :L6
    iget-wide v3, v0, Landroid/content/pm/PackageInfo;->lastUpdateTime:J
    invoke-virtual { v2 }, Lcom/baidu/bbalbscesium/j/c$c;->d()J
    move-result-wide v5
    cmp-long v3, v3, v5
    if-nez v3, :L6
    invoke-virtual { v2 }, Lcom/baidu/bbalbscesium/j/c$c;->c()Lcom/baidu/bbalbscesium/h$a;
    move-result-object p1
  :L5
    invoke-static { p1 }, Lcom/baidu/bbalbscesium/j/a$h;->a(Lcom/baidu/bbalbscesium/h$a;)Lcom/baidu/bbalbscesium/j/a$h;
    move-result-object p1
    return-object p1
  :L6
    new-instance v3, Lcom/baidu/bbalbscesium/j/c$b;
    invoke-direct { v3, p0 }, Lcom/baidu/bbalbscesium/j/c$b;-><init>(Lcom/baidu/bbalbscesium/j/c;)V
    invoke-virtual { v3, v0 }, Lcom/baidu/bbalbscesium/j/c$b;->a(Landroid/content/pm/PackageInfo;)Z
    move-result v4
    if-nez v4, :L7
    invoke-static { v1 }, Lcom/baidu/bbalbscesium/j/a$h;->a(I)Lcom/baidu/bbalbscesium/j/a$h;
    move-result-object p1
    return-object p1
  :L7
    iget-boolean p2, p2, Lcom/baidu/bbalbscesium/j/a$g;->a:Z
    if-eqz p2, :L8
    if-eqz v2, :L8
    invoke-virtual { v2, v3 }, Lcom/baidu/bbalbscesium/j/c$c;->a(Lcom/baidu/bbalbscesium/j/c$b;)V
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v4
    invoke-virtual { v2, v4, v5 }, Lcom/baidu/bbalbscesium/j/c$c;->a(J)Z
    iget-wide v0, v0, Landroid/content/pm/PackageInfo;->lastUpdateTime:J
    invoke-virtual { v2, v0, v1 }, Lcom/baidu/bbalbscesium/j/c$c;->c(J)Z
    invoke-virtual { v2, p1 }, Lcom/baidu/bbalbscesium/j/c$c;->a(Ljava/lang/String;)Z
    invoke-virtual { v2 }, Lcom/baidu/bbalbscesium/j/a$c;->a()Z
  :L8
    invoke-virtual { v3 }, Lcom/baidu/bbalbscesium/j/c$b;->a()Lcom/baidu/bbalbscesium/h$a;
    move-result-object p1
    goto :L5
.end method

.method public a(Lcom/baidu/bbalbscesium/j/a$d;)V
  .registers 3
    iget-object p1, p0, Lcom/baidu/bbalbscesium/j/a;->b:Lcom/baidu/bbalbscesium/n/a$a;
    const-string v0, "isc"
    invoke-virtual { p1, v0 }, Lcom/baidu/bbalbscesium/n/a$a;->b(Ljava/lang/String;)Lcom/baidu/bbalbscesium/n/a$a;
    move-result-object p1
    iput-object p1, p0, Lcom/baidu/bbalbscesium/j/c;->g:Lcom/baidu/bbalbscesium/n/a$a;
    return-void
.end method
