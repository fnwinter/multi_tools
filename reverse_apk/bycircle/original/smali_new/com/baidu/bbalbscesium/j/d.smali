.class public Lcom/baidu/bbalbscesium/j/d;
.super Lcom/baidu/bbalbscesium/j/a;
.source ""

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/baidu/bbalbscesium/j/d$g;,
    Lcom/baidu/bbalbscesium/j/d$f;,
    Lcom/baidu/bbalbscesium/j/d$e;,
    Lcom/baidu/bbalbscesium/j/d$c;,
    Lcom/baidu/bbalbscesium/j/d$a;,
    Lcom/baidu/bbalbscesium/j/d$d;,
    Lcom/baidu/bbalbscesium/j/d$b;
  }
.end annotation

.field private final static i:Z = false

.field private final static j:Ljava/lang/String; = "Cesium"

.field private final static k:I = 1

.field private final static l:I = 2

.field private final static m:I = 2

.field private final static n:J = 5L

.field private final static o:I = 6

.field private final static p:I = 16

.field private g:Landroid/content/Context;

.field private h:Lcom/baidu/bbalbscesium/j/d$g;

.method public constructor <init>()V
  .registers 4
    const-string/jumbo v0, "upc"
    const-wide/32 v1, 9000000
    invoke-direct { p0, v0, v1, v2 }, Lcom/baidu/bbalbscesium/j/a;-><init>(Ljava/lang/String;J)V
    new-instance v0, Lcom/baidu/bbalbscesium/j/d$g;
    invoke-direct { v0 }, Lcom/baidu/bbalbscesium/j/d$g;-><init>()V
    iput-object v0, p0, Lcom/baidu/bbalbscesium/j/d;->h:Lcom/baidu/bbalbscesium/j/d$g;
    invoke-virtual { v0 }, Lcom/baidu/bbalbscesium/j/d$g;->a()V
    return-void
.end method

.method private a(Ljava/lang/String;ILjava/util/List;ILcom/baidu/bbalbscesium/j/d$f;)Lcom/baidu/bbalbscesium/j/d$a;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      "I",
      "Ljava/util/List<",
      "Lcom/baidu/bbalbscesium/j/d$d$b;",
      ">;I",
      "Lcom/baidu/bbalbscesium/j/d$f;",
      ")",
      "Lcom/baidu/bbalbscesium/j/d$a;"
    }
  .end annotation
  .registers 13
    invoke-interface { p3 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object p3
  :L0
    invoke-interface { p3 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L2
    invoke-interface { p3 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/baidu/bbalbscesium/j/d$d$b;
    invoke-static { v0 }, Lcom/baidu/bbalbscesium/j/d$d$b;->b(Lcom/baidu/bbalbscesium/j/d$d$b;)Lcom/baidu/bbalbscesium/j/d$a;
    move-result-object v4
    move-object v1, p0
    move-object v2, p1
    move v3, p2
    move v5, p4
    move-object v6, p5
    invoke-direct/range { v1 .. v6 }, Lcom/baidu/bbalbscesium/j/d;->a(Ljava/lang/String;ILcom/baidu/bbalbscesium/j/d$a;ILcom/baidu/bbalbscesium/j/d$f;)Z
    move-result p1
    if-eqz p1, :L1
    invoke-virtual { v0 }, Lcom/baidu/bbalbscesium/j/d$d$b;->b()V
    invoke-static { v0 }, Lcom/baidu/bbalbscesium/j/d$d$b;->b(Lcom/baidu/bbalbscesium/j/d$d$b;)Lcom/baidu/bbalbscesium/j/d$a;
    move-result-object p1
    return-object p1
  :L1
    move-object p1, v2
    move p2, v3
    move p4, v5
    move-object p5, v6
    goto :L0
  :L2
    const/4 p1, 0
    return-object p1
.end method

.method private a(Ljava/lang/String;ILcom/baidu/bbalbscesium/j/d$a;)Ljava/lang/String;
  .registers 4
    invoke-direct { p0, p1 }, Lcom/baidu/bbalbscesium/j/d;->b(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
    invoke-static { p2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p2
    invoke-virtual { p3 }, Lcom/baidu/bbalbscesium/j/d$a;->b()Ljava/lang/String;
    move-result-object p3
    filled-new-array { p1, p2, p3 }, [Ljava/lang/Object;
    move-result-object p1
    const-string p2, "content://%s/dat/v1/i%d/%s"
    invoke-static { p2, p1 }, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object p1
    return-object p1
.end method

.method private a(Ljava/lang/String;Lcom/baidu/bbalbscesium/j/d$a;)Ljava/lang/String;
  .registers 3
    invoke-direct { p0, p1 }, Lcom/baidu/bbalbscesium/j/d;->b(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
    invoke-virtual { p2 }, Lcom/baidu/bbalbscesium/j/d$a;->b()Ljava/lang/String;
    move-result-object p2
    filled-new-array { p1, p2 }, [Ljava/lang/Object;
    move-result-object p1
    const-string p2, "content://%s/dic/v1/%s"
    invoke-static { p2, p1 }, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object p1
    return-object p1
.end method

.method private a(Landroid/content/UriMatcher;)V
  .registers 5
    iget-object v0, p0, Lcom/baidu/bbalbscesium/j/d;->g:Landroid/content/Context;
    invoke-virtual { v0 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v0
    invoke-direct { p0, v0 }, Lcom/baidu/bbalbscesium/j/d;->b(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    const-string v1, "dat/v1/*/*"
    const/4 v2, 1
    invoke-virtual { p1, v0, v1, v2 }, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V
    iget-object v0, p0, Lcom/baidu/bbalbscesium/j/d;->g:Landroid/content/Context;
    invoke-virtual { v0 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v0
    invoke-direct { p0, v0 }, Lcom/baidu/bbalbscesium/j/d;->b(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    const-string v1, "dic/v1/*"
    const/4 v2, 2
    invoke-virtual { p1, v0, v1, v2 }, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V
    return-void
.end method

.method private a(ILcom/baidu/bbalbscesium/j/d$a;)Z
  .registers 4
    iget-object v0, p0, Lcom/baidu/bbalbscesium/j/d;->g:Landroid/content/Context;
    invoke-virtual { v0 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v0
    invoke-direct { p0, v0, p1, p2 }, Lcom/baidu/bbalbscesium/j/d;->a(Ljava/lang/String;ILcom/baidu/bbalbscesium/j/d$a;)Ljava/lang/String;
    move-result-object p1
    invoke-static { p1 }, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;
    move-result-object p1
    invoke-direct { p0, p1 }, Lcom/baidu/bbalbscesium/j/d;->a(Landroid/net/Uri;)Z
    move-result p1
    return p1
.end method

.method private a(Landroid/net/Uri;)Z
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 7
    iget-object v0, p0, Lcom/baidu/bbalbscesium/j/d;->g:Landroid/content/Context;
    invoke-virtual { v0 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v1
  :L0
    iget-object v2, p0, Lcom/baidu/bbalbscesium/j/d;->h:Lcom/baidu/bbalbscesium/j/d$g;
    invoke-virtual { v0 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v3
    const/16 v4, 65
    invoke-virtual { v2, v0, v3, p1, v4 }, Lcom/baidu/bbalbscesium/j/d$g;->a(Landroid/content/Context;Ljava/lang/String;Landroid/net/Uri;I)V
    iget-object v0, p0, Lcom/baidu/bbalbscesium/j/d;->h:Lcom/baidu/bbalbscesium/j/d$g;
    const/4 v2, 1
    invoke-virtual { v0, v1, p1, v2 }, Lcom/baidu/bbalbscesium/j/d$g;->b(Landroid/content/ContentResolver;Landroid/net/Uri;I)V
  :L1
    return v2
  :L2
    const/4 p1, 0
    return p1
.end method

.method private a(Landroid/net/Uri;I)Z
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 6
    iget-object v0, p0, Lcom/baidu/bbalbscesium/j/d;->g:Landroid/content/Context;
    invoke-virtual { v0 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v1
  :L0
    iget-object v2, p0, Lcom/baidu/bbalbscesium/j/d;->h:Lcom/baidu/bbalbscesium/j/d$g;
    invoke-virtual { v2, v0, p1, p2 }, Lcom/baidu/bbalbscesium/j/d$g;->a(Landroid/content/Context;Landroid/net/Uri;I)V
    iget-object v0, p0, Lcom/baidu/bbalbscesium/j/d;->h:Lcom/baidu/bbalbscesium/j/d$g;
    invoke-virtual { v0, v1, p1, p2 }, Lcom/baidu/bbalbscesium/j/d$g;->a(Landroid/content/ContentResolver;Landroid/net/Uri;I)V
  :L1
    const/4 p1, 1
    return p1
  :L2
    const/4 p1, 0
    return p1
.end method

.method private a(Lcom/baidu/bbalbscesium/j/d$a;)Z
  .registers 3
    iget-object v0, p0, Lcom/baidu/bbalbscesium/j/d;->g:Landroid/content/Context;
    invoke-virtual { v0 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v0
    invoke-direct { p0, v0, p1 }, Lcom/baidu/bbalbscesium/j/d;->a(Ljava/lang/String;Lcom/baidu/bbalbscesium/j/d$a;)Ljava/lang/String;
    move-result-object p1
    invoke-static { p1 }, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;
    move-result-object p1
    invoke-direct { p0, p1 }, Lcom/baidu/bbalbscesium/j/d;->a(Landroid/net/Uri;)Z
    move-result p1
    return p1
.end method

.method private a(Lcom/baidu/bbalbscesium/j/d$c;Ljava/util/List;)Z
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/baidu/bbalbscesium/j/d$c;",
      "Ljava/util/List<",
      "Lcom/baidu/bbalbscesium/j/d$a;",
      ">;)Z"
    }
  .end annotation
  .catch Ljava/lang/Exception; { :L8 .. :L9 } :L10
  .registers 14
    iget-object v0, p0, Lcom/baidu/bbalbscesium/j/d;->g:Landroid/content/Context;
    invoke-virtual { v0 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v0
    new-instance v1, Landroid/content/UriMatcher;
    const/4 v2, -1
    invoke-direct { v1, v2 }, Landroid/content/UriMatcher;-><init>(I)V
    invoke-direct { p0, v1 }, Lcom/baidu/bbalbscesium/j/d;->a(Landroid/content/UriMatcher;)V
    invoke-virtual { v0 }, Landroid/content/ContentResolver;->getPersistedUriPermissions()Ljava/util/List;
    move-result-object v3
    if-eqz v3, :L0
    invoke-interface { v3 }, Ljava/util/List;->size()I
    move-result v4
    if-nez v4, :L1
  :L0
    invoke-virtual { v0 }, Landroid/content/ContentResolver;->getOutgoingPersistedUriPermissions()Ljava/util/List;
    move-result-object v3
  :L1
    const/4 v0, 1
    if-eqz v3, :L23
    invoke-interface { v3 }, Ljava/util/List;->size()I
    move-result v4
    if-nez v4, :L2
    goto/16 :L23
  :L2
    invoke-interface { v3 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v3
  :L3
    invoke-interface { v3 }, Ljava/util/Iterator;->hasNext()Z
    move-result v4
    if-eqz v4, :L16
    invoke-interface { v3 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Landroid/content/UriPermission;
    invoke-virtual { v4 }, Landroid/content/UriPermission;->getUri()Landroid/net/Uri;
    move-result-object v5
    invoke-virtual { v1, v5 }, Landroid/content/UriMatcher;->match(Landroid/net/Uri;)I
    move-result v6
    invoke-virtual { v5 }, Landroid/net/Uri;->getPathSegments()Ljava/util/List;
    move-result-object v7
    const/4 v8, 3
    const/4 v9, 2
    if-eq v6, v0, :L4
    if-ne v6, v9, :L7
  :L4
    invoke-virtual { v4 }, Landroid/content/UriPermission;->isWritePermission()Z
    move-result v10
    if-eqz v10, :L7
    invoke-virtual { v4 }, Landroid/content/UriPermission;->isReadPermission()Z
    move-result v4
    if-eqz v4, :L5
    goto :L6
  :L5
    move v8, v9
  :L6
    invoke-direct { p0, v5, v8 }, Lcom/baidu/bbalbscesium/j/d;->a(Landroid/net/Uri;I)Z
    goto :L3
  :L7
    if-ne v6, v0, :L13
    invoke-interface { v7, v9 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Ljava/lang/String;
  :L8
    invoke-virtual { v4, v0 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v4
    invoke-static { v4 }, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;
    move-result-object v4
    invoke-virtual { v4 }, Ljava/lang/Integer;->intValue()I
    move-result v4
  :L9
    goto :L11
  :L10
    move v4, v2
  :L11
    if-ltz v4, :L15
    invoke-virtual { p1 }, Lcom/baidu/bbalbscesium/j/d$c;->a()I
    move-result v6
    if-lt v4, v6, :L12
    goto :L15
  :L12
    invoke-interface { v7, v8 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v6
    check-cast v6, Ljava/lang/String;
    invoke-virtual { p1, v4 }, Lcom/baidu/bbalbscesium/j/d$c;->b(I)Lcom/baidu/bbalbscesium/j/d$a;
    move-result-object v4
    invoke-virtual { v4 }, Lcom/baidu/bbalbscesium/j/d$a;->b()Ljava/lang/String;
    move-result-object v4
    invoke-virtual { v4, v6 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-nez v4, :L3
    goto :L15
  :L13
    if-ne v6, v9, :L3
    invoke-interface { v7, v9 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Ljava/lang/String;
    invoke-interface { p2 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v6
  :L14
    invoke-interface { v6 }, Ljava/util/Iterator;->hasNext()Z
    move-result v7
    if-eqz v7, :L15
    invoke-interface { v6 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v7
    check-cast v7, Lcom/baidu/bbalbscesium/j/d$a;
    invoke-virtual { v7 }, Lcom/baidu/bbalbscesium/j/d$a;->b()Ljava/lang/String;
    move-result-object v7
    invoke-virtual { v7, v4 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v7
    if-eqz v7, :L14
    goto/16 :L3
  :L15
    invoke-direct { p0, v5, v0 }, Lcom/baidu/bbalbscesium/j/d;->a(Landroid/net/Uri;I)Z
    goto/16 :L3
  :L16
    invoke-virtual { p1 }, Lcom/baidu/bbalbscesium/j/d$c;->a()I
    move-result v1
    const/4 v2, 0
    move v5, v2
  :L17
    if-ge v5, v1, :L19
    iget-object v3, p0, Lcom/baidu/bbalbscesium/j/d;->g:Landroid/content/Context;
    invoke-virtual { v3 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v4
    invoke-virtual { p1, v5 }, Lcom/baidu/bbalbscesium/j/d$c;->b(I)Lcom/baidu/bbalbscesium/j/d$a;
    move-result-object v6
    invoke-static { }, Landroid/os/Process;->myUid()I
    move-result v7
    const/4 v8, 0
    move-object v3, p0
    invoke-direct/range { v3 .. v8 }, Lcom/baidu/bbalbscesium/j/d;->a(Ljava/lang/String;ILcom/baidu/bbalbscesium/j/d$a;ILcom/baidu/bbalbscesium/j/d$f;)Z
    move-result v4
    if-nez v4, :L18
    return v0
  :L18
    add-int/lit8 v5, v5, 1
    goto :L17
  :L19
    move-object v3, p0
    invoke-interface { p2 }, Ljava/util/List;->size()I
    move-result p1
    move v1, v2
  :L20
    if-ge v1, p1, :L22
    iget-object v4, v3, Lcom/baidu/bbalbscesium/j/d;->g:Landroid/content/Context;
    invoke-virtual { v4 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v4
    invoke-interface { p2, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v5
    check-cast v5, Lcom/baidu/bbalbscesium/j/d$a;
    invoke-static { }, Landroid/os/Process;->myUid()I
    move-result v6
    invoke-direct { p0, v4, v5, v6 }, Lcom/baidu/bbalbscesium/j/d;->a(Ljava/lang/String;Lcom/baidu/bbalbscesium/j/d$a;I)Z
    move-result v4
    if-nez v4, :L21
    return v0
  :L21
    add-int/lit8 v1, v1, 1
    goto :L20
  :L22
    return v2
  :L23
    move-object v3, p0
    return v0
.end method

.method private a(Ljava/lang/String;ILcom/baidu/bbalbscesium/j/d$a;ILcom/baidu/bbalbscesium/j/d$f;)Z
  .catchall { :L1 .. :L3 } :L6
  .catchall { :L4 .. :L5 } :L7
  .catch Ljava/lang/Exception; { :L8 .. :L9 } :L9
  .registers 13
    invoke-direct { p0, p1, p2, p3 }, Lcom/baidu/bbalbscesium/j/d;->a(Ljava/lang/String;ILcom/baidu/bbalbscesium/j/d$a;)Ljava/lang/String;
    move-result-object p1
    invoke-static { p1 }, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;
    move-result-object v2
    const/4 p1, 0
    move p2, p1
  :L0
    const/4 p3, 2
    const/4 v6, 1
    if-ge p2, p3, :L10
    if-eqz p5, :L2
  :L1
    iget p3, p5, Lcom/baidu/bbalbscesium/j/d$f;->a:I
    add-int/2addr p3, v6
    iput p3, p5, Lcom/baidu/bbalbscesium/j/d$f;->a:I
  :L2
    iget-object v0, p0, Lcom/baidu/bbalbscesium/j/d;->h:Lcom/baidu/bbalbscesium/j/d$g;
    iget-object v1, p0, Lcom/baidu/bbalbscesium/j/d;->g:Landroid/content/Context;
  :L3
    const/4 v3, 0
    const/4 v5, 1
    move v4, p4
  :L4
    invoke-virtual/range { v0 .. v5 }, Lcom/baidu/bbalbscesium/j/d$g;->a(Landroid/content/Context;Landroid/net/Uri;III)I
    move-result p2
  :L5
    goto :L11
  :L6
    move v4, p4
  :L7
    const-wide/16 p3, 5
  :L8
    invoke-static { p3, p4 }, Ljava/lang/Thread;->sleep(J)V
  :L9
    add-int/lit8 p2, p2, 1
    move p4, v4
    goto :L0
  :L10
    const/4 p2, -1
  :L11
    if-nez p2, :L12
    return v6
  :L12
    if-eqz p5, :L13
    iget p2, p5, Lcom/baidu/bbalbscesium/j/d$f;->b:I
    add-int/2addr p2, v6
    iput p2, p5, Lcom/baidu/bbalbscesium/j/d$f;->b:I
  :L13
    return p1
.end method

.method private a(Ljava/lang/String;Lcom/baidu/bbalbscesium/j/d$a;I)Z
  .catchall { :L1 .. :L2 } :L5
  .catchall { :L3 .. :L4 } :L6
  .catch Ljava/lang/Exception; { :L7 .. :L8 } :L8
  .registers 10
    invoke-direct { p0, p1, p2 }, Lcom/baidu/bbalbscesium/j/d;->a(Ljava/lang/String;Lcom/baidu/bbalbscesium/j/d$a;)Ljava/lang/String;
    move-result-object p1
    invoke-static { p1 }, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;
    move-result-object v2
    const/4 p1, 0
    move p2, p1
  :L0
    const/4 v0, 2
    if-ge p2, v0, :L9
  :L1
    iget-object v0, p0, Lcom/baidu/bbalbscesium/j/d;->h:Lcom/baidu/bbalbscesium/j/d$g;
    iget-object v1, p0, Lcom/baidu/bbalbscesium/j/d;->g:Landroid/content/Context;
  :L2
    const/4 v3, 0
    const/4 v5, 1
    move v4, p3
  :L3
    invoke-virtual/range { v0 .. v5 }, Lcom/baidu/bbalbscesium/j/d$g;->a(Landroid/content/Context;Landroid/net/Uri;III)I
    move-result p2
  :L4
    goto :L10
  :L5
    move v4, p3
  :L6
    const-wide/16 v0, 5
  :L7
    invoke-static { v0, v1 }, Ljava/lang/Thread;->sleep(J)V
  :L8
    add-int/lit8 p2, p2, 1
    move p3, v4
    goto :L0
  :L9
    const/4 p2, -1
  :L10
    if-nez p2, :L11
    const/4 p1, 1
  :L11
    return p1
.end method

.method static synthetic a(Ljava/lang/String;)[B
  .registers 1
    invoke-static { p0 }, Lcom/baidu/bbalbscesium/j/d;->c(Ljava/lang/String;)[B
    move-result-object p0
    return-object p0
.end method

.method private b(Ljava/lang/String;)Ljava/lang/String;
  .registers 3
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v0, ".cesium"
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    return-object p1
.end method

.method private static c(Ljava/lang/String;)[B
  .registers 7
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result v0
    rem-int/lit8 v0, v0, 2
    if-nez v0, :L3
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result v0
    div-int/lit8 v0, v0, 2
    new-array v1, v0, [B
    const/4 v2, 0
  :L0
    if-ge v2, v0, :L2
    mul-int/lit8 v3, v2, 2
    invoke-virtual { p0, v3 }, Ljava/lang/String;->charAt(I)C
    move-result v4
    const/16 v5, 16
    invoke-static { v4, v5 }, Ljava/lang/Character;->digit(CI)I
    move-result v4
    add-int/lit8 v3, v3, 1
    invoke-virtual { p0, v3 }, Ljava/lang/String;->charAt(I)C
    move-result v3
    invoke-static { v3, v5 }, Ljava/lang/Character;->digit(CI)I
    move-result v3
    const/4 v5, -1
    if-eq v4, v5, :L1
    if-eq v3, v5, :L1
    mul-int/lit8 v4, v4, 16
    add-int/2addr v4, v3
    int-to-byte v3, v4
    aput-byte v3, v1, v2
    add-int/lit8 v2, v2, 1
    goto :L0
  :L1
    new-instance p0, Ljava/lang/IllegalArgumentException;
    const-string v0, "input is not hexadecimal"
    invoke-direct { p0, v0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p0
  :L2
    return-object v1
  :L3
    new-instance p0, Ljava/lang/IllegalArgumentException;
    const-string v0, "Expected a string of even length"
    invoke-direct { p0, v0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p0
.end method

.method public a(Lcom/baidu/bbalbscesium/j/a$e;Lcom/baidu/bbalbscesium/h$a;)Lcom/baidu/bbalbscesium/j/a$f;
  .registers 3
    invoke-static { }, Lcom/baidu/bbalbscesium/j/a$f;->d()Lcom/baidu/bbalbscesium/j/a$f;
    move-result-object p1
    return-object p1
.end method

.method public a(Ljava/lang/String;Lcom/baidu/bbalbscesium/j/a$g;)Lcom/baidu/bbalbscesium/j/a$h;
  .catch Landroid/content/pm/PackageManager$NameNotFoundException; { :L0 .. :L1 } :L2
  .registers 19
    move-object/from16 v0, p0
    move-object/from16 v1, p1
    iget-object v2, v0, Lcom/baidu/bbalbscesium/j/d;->g:Landroid/content/Context;
    invoke-virtual { v2 }, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object v2
    const/4 v6, 0
  :L0
    invoke-virtual { v2, v1, v6 }, Landroid/content/pm/PackageManager;->getPackageUid(Ljava/lang/String;I)I
    move-result v2
  :L1
    move v4, v2
    goto :L3
  :L2
    const/4 v2, -1
    goto :L1
  :L3
    if-gez v4, :L4
    invoke-static { }, Lcom/baidu/bbalbscesium/j/a$h;->a()Lcom/baidu/bbalbscesium/j/a$h;
    move-result-object v1
    return-object v1
  :L4
    new-instance v5, Lcom/baidu/bbalbscesium/j/d$f;
    invoke-direct { v5 }, Lcom/baidu/bbalbscesium/j/d$f;-><init>()V
    new-instance v7, Lcom/baidu/bbalbscesium/j/d$c;
    invoke-direct { v7, v0 }, Lcom/baidu/bbalbscesium/j/d$c;-><init>(Lcom/baidu/bbalbscesium/j/d;)V
    new-instance v8, Lcom/baidu/bbalbscesium/j/d$d;
    invoke-direct { v8 }, Lcom/baidu/bbalbscesium/j/d$d;-><init>()V
    new-instance v9, Lcom/baidu/bbalbscesium/j/d$d;
    invoke-direct { v9 }, Lcom/baidu/bbalbscesium/j/d$d;-><init>()V
    move v2, v6
  :L5
    const/16 v3, 16
    if-ge v2, v3, :L8
    invoke-static { v2 }, Lcom/baidu/bbalbscesium/j/d$a;->a(I)Lcom/baidu/bbalbscesium/j/d$a;
    move-result-object v3
    invoke-direct { v0, v1, v3, v4 }, Lcom/baidu/bbalbscesium/j/d;->a(Ljava/lang/String;Lcom/baidu/bbalbscesium/j/d$a;I)Z
    move-result v10
    if-eqz v10, :L6
    invoke-virtual { v8, v3 }, Lcom/baidu/bbalbscesium/j/d$d;->a(Lcom/baidu/bbalbscesium/j/d$a;)V
    goto :L7
  :L6
    invoke-virtual { v9, v3 }, Lcom/baidu/bbalbscesium/j/d$d;->a(Lcom/baidu/bbalbscesium/j/d$a;)V
  :L7
    add-int/lit8 v2, v2, 1
    goto :L5
  :L8
    move v2, v6
  :L9
    const/16 v10, 32
    if-ge v2, v10, :L12
    invoke-virtual { v8 }, Lcom/baidu/bbalbscesium/j/d$d;->a()Ljava/util/List;
    move-result-object v3
    invoke-direct/range { v0 .. v5 }, Lcom/baidu/bbalbscesium/j/d;->a(Ljava/lang/String;ILjava/util/List;ILcom/baidu/bbalbscesium/j/d$f;)Lcom/baidu/bbalbscesium/j/d$a;
    move-result-object v3
    if-nez v3, :L10
    invoke-virtual { v9 }, Lcom/baidu/bbalbscesium/j/d$d;->a()Ljava/util/List;
    move-result-object v3
    move-object/from16 v0, p0
    move-object/from16 v1, p1
    invoke-direct/range { v0 .. v5 }, Lcom/baidu/bbalbscesium/j/d;->a(Ljava/lang/String;ILjava/util/List;ILcom/baidu/bbalbscesium/j/d$f;)Lcom/baidu/bbalbscesium/j/d$a;
    move-result-object v3
  :L10
    if-nez v3, :L11
    invoke-static { }, Lcom/baidu/bbalbscesium/j/a$h;->a()Lcom/baidu/bbalbscesium/j/a$h;
    move-result-object v0
    return-object v0
  :L11
    invoke-virtual { v7, v3 }, Lcom/baidu/bbalbscesium/j/d$c;->a(Lcom/baidu/bbalbscesium/j/d$a;)V
    add-int/lit8 v2, v2, 1
    move-object/from16 v0, p0
    move-object/from16 v1, p1
    goto :L9
  :L12
    invoke-virtual { v7 }, Lcom/baidu/bbalbscesium/j/d$c;->b()[B
    move-result-object v7
    const-string v0, "0"
    invoke-virtual { v0 }, Ljava/lang/String;->getBytes()[B
    move-result-object v0
    aget-byte v0, v0, v6
    const-string v1, "O"
    invoke-virtual { v1 }, Ljava/lang/String;->getBytes()[B
    move-result-object v1
    aget-byte v1, v1, v6
    const-string v2, "V"
    invoke-virtual { v2 }, Ljava/lang/String;->getBytes()[B
    move-result-object v2
    aget-byte v2, v2, v6
    const/4 v11, 3
    new-array v12, v11, [B
    aput-byte v0, v12, v6
    const/4 v13, 1
    aput-byte v1, v12, v13
    const/4 v0, 2
    aput-byte v2, v12, v0
    move v14, v6
  :L13
    const/4 v15, 0
    if-ge v14, v11, :L16
    aget-byte v0, v12, v14
    invoke-static { v0, v6 }, Lcom/baidu/bbalbscesium/j/d$a;->a(BZ)Lcom/baidu/bbalbscesium/j/d$a;
    move-result-object v3
    const/16 v2, 32
    move-object/from16 v1, p1
    move/from16 p2, v6
    move v6, v0
    move-object/from16 v0, p0
    invoke-direct/range { v0 .. v5 }, Lcom/baidu/bbalbscesium/j/d;->a(Ljava/lang/String;ILcom/baidu/bbalbscesium/j/d$a;ILcom/baidu/bbalbscesium/j/d$f;)Z
    move-result v2
    if-eqz v2, :L14
    invoke-static { v6, v13 }, Lcom/baidu/bbalbscesium/j/d$a;->a(BZ)Lcom/baidu/bbalbscesium/j/d$a;
    move-result-object v0
    const/16 v2, 33
    move-object/from16 v1, p1
    move-object v6, v3
    move-object v3, v0
    move-object/from16 v0, p0
    invoke-direct/range { v0 .. v5 }, Lcom/baidu/bbalbscesium/j/d;->a(Ljava/lang/String;ILcom/baidu/bbalbscesium/j/d$a;ILcom/baidu/bbalbscesium/j/d$f;)Z
    move-result v2
    if-eqz v2, :L15
    new-instance v1, Lcom/baidu/bbalbscesium/j/d$c;
    invoke-direct { v1, v0 }, Lcom/baidu/bbalbscesium/j/d$c;-><init>(Lcom/baidu/bbalbscesium/j/d;)V
    invoke-virtual { v1, v6 }, Lcom/baidu/bbalbscesium/j/d$c;->a(Lcom/baidu/bbalbscesium/j/d$a;)V
    invoke-virtual { v1, v3 }, Lcom/baidu/bbalbscesium/j/d$c;->a(Lcom/baidu/bbalbscesium/j/d$a;)V
    invoke-virtual { v1 }, Lcom/baidu/bbalbscesium/j/d$c;->b()[B
    move-result-object v1
    aget-byte v1, v1, p2
    invoke-static { v1 }, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;
    move-result-object v1
    goto :L17
  :L14
    move-object/from16 v0, p0
  :L15
    add-int/lit8 v14, v14, 1
    move/from16 v6, p2
    goto :L13
  :L16
    move-object/from16 v0, p0
    move/from16 p2, v6
    move-object v1, v15
  :L17
    const/16 v6, 34
    if-nez v1, :L23
    new-instance v11, Lcom/baidu/bbalbscesium/j/d$c;
    invoke-direct { v11, v0 }, Lcom/baidu/bbalbscesium/j/d$c;-><init>(Lcom/baidu/bbalbscesium/j/d;)V
    move v2, v10
  :L18
    if-ge v2, v6, :L22
    invoke-virtual { v8 }, Lcom/baidu/bbalbscesium/j/d$d;->a()Ljava/util/List;
    move-result-object v3
    move-object/from16 v1, p1
    invoke-direct/range { v0 .. v5 }, Lcom/baidu/bbalbscesium/j/d;->a(Ljava/lang/String;ILjava/util/List;ILcom/baidu/bbalbscesium/j/d$f;)Lcom/baidu/bbalbscesium/j/d$a;
    move-result-object v3
    if-nez v3, :L19
    invoke-virtual { v9 }, Lcom/baidu/bbalbscesium/j/d$d;->a()Ljava/util/List;
    move-result-object v3
    move-object/from16 v0, p0
    move-object/from16 v1, p1
    invoke-direct/range { v0 .. v5 }, Lcom/baidu/bbalbscesium/j/d;->a(Ljava/lang/String;ILjava/util/List;ILcom/baidu/bbalbscesium/j/d$f;)Lcom/baidu/bbalbscesium/j/d$a;
    move-result-object v3
    goto :L20
  :L19
    move-object/from16 v0, p0
  :L20
    if-nez v3, :L21
    invoke-static { }, Lcom/baidu/bbalbscesium/j/a$h;->a()Lcom/baidu/bbalbscesium/j/a$h;
    move-result-object v1
    return-object v1
  :L21
    invoke-virtual { v11, v3 }, Lcom/baidu/bbalbscesium/j/d$c;->a(Lcom/baidu/bbalbscesium/j/d$a;)V
    add-int/lit8 v2, v2, 1
    goto :L18
  :L22
    invoke-virtual { v11 }, Lcom/baidu/bbalbscesium/j/d$c;->b()[B
    move-result-object v1
    aget-byte v1, v1, p2
    invoke-static { v1 }, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;
    move-result-object v1
    goto :L24
  :L23
    move/from16 v13, p2
  :L24
    move-object v10, v1
    if-eqz v13, :L29
    new-instance v11, Lcom/baidu/bbalbscesium/j/d$c;
    invoke-direct { v11, v0 }, Lcom/baidu/bbalbscesium/j/d$c;-><init>(Lcom/baidu/bbalbscesium/j/d;)V
    move v2, v6
  :L25
    const/16 v1, 94
    if-ge v2, v1, :L28
    invoke-virtual { v8 }, Lcom/baidu/bbalbscesium/j/d$d;->a()Ljava/util/List;
    move-result-object v3
    move-object/from16 v1, p1
    invoke-direct/range { v0 .. v5 }, Lcom/baidu/bbalbscesium/j/d;->a(Ljava/lang/String;ILjava/util/List;ILcom/baidu/bbalbscesium/j/d$f;)Lcom/baidu/bbalbscesium/j/d$a;
    move-result-object v3
    if-nez v3, :L26
    invoke-virtual { v9 }, Lcom/baidu/bbalbscesium/j/d$d;->a()Ljava/util/List;
    move-result-object v3
    move-object/from16 v0, p0
    move-object/from16 v1, p1
    invoke-direct/range { v0 .. v5 }, Lcom/baidu/bbalbscesium/j/d;->a(Ljava/lang/String;ILjava/util/List;ILcom/baidu/bbalbscesium/j/d$f;)Lcom/baidu/bbalbscesium/j/d$a;
    move-result-object v3
  :L26
    if-nez v3, :L27
    goto :L28
  :L27
    invoke-virtual { v11, v3 }, Lcom/baidu/bbalbscesium/j/d$c;->a(Lcom/baidu/bbalbscesium/j/d$a;)V
    add-int/lit8 v2, v2, 1
    move-object/from16 v0, p0
    goto :L25
  :L28
    invoke-virtual { v11 }, Lcom/baidu/bbalbscesium/j/d$c;->a()I
    move-result v0
    if-lez v0, :L29
    invoke-virtual { v11 }, Lcom/baidu/bbalbscesium/j/d$c;->b()[B
    move-result-object v15
  :L29
    new-instance v0, Lcom/baidu/bbalbscesium/j/d$e;
    invoke-virtual { v10 }, Ljava/lang/Byte;->byteValue()B
    move-result v1
    invoke-direct { v0, v7, v1, v15 }, Lcom/baidu/bbalbscesium/j/d$e;-><init>([BB[B)V
    invoke-virtual { v0 }, Lcom/baidu/bbalbscesium/j/d$e;->a()Lcom/baidu/bbalbscesium/h$a;
    move-result-object v0
    invoke-static { v0 }, Lcom/baidu/bbalbscesium/j/a$h;->a(Lcom/baidu/bbalbscesium/h$a;)Lcom/baidu/bbalbscesium/j/a$h;
    move-result-object v0
    return-object v0
.end method

.method public a(Lcom/baidu/bbalbscesium/j/a$d;)V
  .registers 2
    iget-object p1, p0, Lcom/baidu/bbalbscesium/j/a;->a:Lcom/baidu/bbalbscesium/j/a$b;
    iget-object p1, p1, Lcom/baidu/bbalbscesium/j/a$b;->a:Landroid/content/Context;
    iput-object p1, p0, Lcom/baidu/bbalbscesium/j/d;->g:Landroid/content/Context;
    return-void
.end method
