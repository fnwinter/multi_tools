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
    const-string v0, "upc"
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
    if-eqz v0, :L1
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
    move-result v1
    if-eqz v1, :L0
    invoke-virtual { v0 }, Lcom/baidu/bbalbscesium/j/d$d$b;->b()V
    invoke-static { v0 }, Lcom/baidu/bbalbscesium/j/d$d$b;->b(Lcom/baidu/bbalbscesium/j/d$d$b;)Lcom/baidu/bbalbscesium/j/d$a;
    move-result-object p1
    return-object p1
  :L1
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
    move v9, v2
  :L17
    if-ge v9, v1, :L19
    iget-object v3, p0, Lcom/baidu/bbalbscesium/j/d;->g:Landroid/content/Context;
    invoke-virtual { v3 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v4
    invoke-virtual { p1, v9 }, Lcom/baidu/bbalbscesium/j/d$c;->b(I)Lcom/baidu/bbalbscesium/j/d$a;
    move-result-object v6
    invoke-static { }, Landroid/os/Process;->myUid()I
    move-result v7
    const/4 v8, 0
    move-object v3, p0
    move v5, v9
    invoke-direct/range { v3 .. v8 }, Lcom/baidu/bbalbscesium/j/d;->a(Ljava/lang/String;ILcom/baidu/bbalbscesium/j/d$a;ILcom/baidu/bbalbscesium/j/d$f;)Z
    move-result v3
    if-nez v3, :L18
    return v0
  :L18
    add-int/lit8 v9, v9, 1
    goto :L17
  :L19
    invoke-interface { p2 }, Ljava/util/List;->size()I
    move-result p1
    move v1, v2
  :L20
    if-ge v1, p1, :L22
    iget-object v3, p0, Lcom/baidu/bbalbscesium/j/d;->g:Landroid/content/Context;
    invoke-virtual { v3 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v3
    invoke-interface { p2, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Lcom/baidu/bbalbscesium/j/d$a;
    invoke-static { }, Landroid/os/Process;->myUid()I
    move-result v5
    invoke-direct { p0, v3, v4, v5 }, Lcom/baidu/bbalbscesium/j/d;->a(Ljava/lang/String;Lcom/baidu/bbalbscesium/j/d$a;I)Z
    move-result v3
    if-nez v3, :L21
    return v0
  :L21
    add-int/lit8 v1, v1, 1
    goto :L20
  :L22
    return v2
  :L23
    return v0
.end method

.method private a(Ljava/lang/String;ILcom/baidu/bbalbscesium/j/d$a;ILcom/baidu/bbalbscesium/j/d$f;)Z
  .catchall { :L1 .. :L3 } :L4
  .catch Ljava/lang/Exception; { :L5 .. :L6 } :L6
  .registers 13
    invoke-direct { p0, p1, p2, p3 }, Lcom/baidu/bbalbscesium/j/d;->a(Ljava/lang/String;ILcom/baidu/bbalbscesium/j/d$a;)Ljava/lang/String;
    move-result-object p1
    invoke-static { p1 }, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;
    move-result-object p1
    const/4 p2, 0
    move p3, p2
  :L0
    const/4 v0, 2
    const/4 v6, 1
    if-ge p3, v0, :L7
    if-eqz p5, :L2
  :L1
    iget v0, p5, Lcom/baidu/bbalbscesium/j/d$f;->a:I
    add-int/2addr v0, v6
    iput v0, p5, Lcom/baidu/bbalbscesium/j/d$f;->a:I
  :L2
    iget-object v0, p0, Lcom/baidu/bbalbscesium/j/d;->h:Lcom/baidu/bbalbscesium/j/d$g;
    iget-object v1, p0, Lcom/baidu/bbalbscesium/j/d;->g:Landroid/content/Context;
    const/4 v3, 0
    const/4 v5, 1
    move-object v2, p1
    move v4, p4
    invoke-virtual/range { v0 .. v5 }, Lcom/baidu/bbalbscesium/j/d$g;->a(Landroid/content/Context;Landroid/net/Uri;III)I
    move-result p1
  :L3
    goto :L8
  :L4
    const-wide/16 v0, 5
  :L5
    invoke-static { v0, v1 }, Ljava/lang/Thread;->sleep(J)V
  :L6
    add-int/lit8 p3, p3, 1
    goto :L0
  :L7
    const/4 p1, -1
  :L8
    if-nez p1, :L9
    return v6
  :L9
    if-eqz p5, :L10
    iget p1, p5, Lcom/baidu/bbalbscesium/j/d$f;->b:I
    add-int/2addr p1, v6
    iput p1, p5, Lcom/baidu/bbalbscesium/j/d$f;->b:I
  :L10
    return p2
.end method

.method private a(Ljava/lang/String;Lcom/baidu/bbalbscesium/j/d$a;I)Z
  .catchall { :L1 .. :L2 } :L3
  .catch Ljava/lang/Exception; { :L4 .. :L5 } :L5
  .registers 11
    invoke-direct { p0, p1, p2 }, Lcom/baidu/bbalbscesium/j/d;->a(Ljava/lang/String;Lcom/baidu/bbalbscesium/j/d$a;)Ljava/lang/String;
    move-result-object p1
    invoke-static { p1 }, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;
    move-result-object p1
    const/4 p2, 0
    move v6, p2
  :L0
    const/4 v0, 2
    if-ge v6, v0, :L6
  :L1
    iget-object v0, p0, Lcom/baidu/bbalbscesium/j/d;->h:Lcom/baidu/bbalbscesium/j/d$g;
    iget-object v1, p0, Lcom/baidu/bbalbscesium/j/d;->g:Landroid/content/Context;
    const/4 v3, 0
    const/4 v5, 1
    move-object v2, p1
    move v4, p3
    invoke-virtual/range { v0 .. v5 }, Lcom/baidu/bbalbscesium/j/d$g;->a(Landroid/content/Context;Landroid/net/Uri;III)I
    move-result p1
  :L2
    goto :L7
  :L3
    const-wide/16 v0, 5
  :L4
    invoke-static { v0, v1 }, Ljava/lang/Thread;->sleep(J)V
  :L5
    add-int/lit8 v6, v6, 1
    goto :L0
  :L6
    const/4 p1, -1
  :L7
    if-nez p1, :L8
    const/4 p1, 1
    return p1
  :L8
    return p2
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
  .registers 23
    move-object/from16 v6, p0
    move-object/from16 v7, p1
    iget-object v0, v6, Lcom/baidu/bbalbscesium/j/d;->g:Landroid/content/Context;
    invoke-virtual { v0 }, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object v0
    const/4 v8, 0
  :L0
    invoke-virtual { v0, v7, v8 }, Landroid/content/pm/PackageManager;->getPackageUid(Ljava/lang/String;I)I
    move-result v0
  :L1
    move v9, v0
    goto :L3
  :L2
    const/4 v0, -1
    goto :L1
  :L3
    if-gez v9, :L4
    invoke-static { }, Lcom/baidu/bbalbscesium/j/a$h;->a()Lcom/baidu/bbalbscesium/j/a$h;
    move-result-object v0
    return-object v0
  :L4
    new-instance v10, Lcom/baidu/bbalbscesium/j/d$f;
    invoke-direct { v10 }, Lcom/baidu/bbalbscesium/j/d$f;-><init>()V
    new-instance v11, Lcom/baidu/bbalbscesium/j/d$c;
    invoke-direct { v11, v6 }, Lcom/baidu/bbalbscesium/j/d$c;-><init>(Lcom/baidu/bbalbscesium/j/d;)V
    new-instance v12, Lcom/baidu/bbalbscesium/j/d$d;
    invoke-direct { v12 }, Lcom/baidu/bbalbscesium/j/d$d;-><init>()V
    new-instance v13, Lcom/baidu/bbalbscesium/j/d$d;
    invoke-direct { v13 }, Lcom/baidu/bbalbscesium/j/d$d;-><init>()V
    move v0, v8
  :L5
    const/16 v1, 16
    if-ge v0, v1, :L8
    invoke-static { v0 }, Lcom/baidu/bbalbscesium/j/d$a;->a(I)Lcom/baidu/bbalbscesium/j/d$a;
    move-result-object v1
    invoke-direct { v6, v7, v1, v9 }, Lcom/baidu/bbalbscesium/j/d;->a(Ljava/lang/String;Lcom/baidu/bbalbscesium/j/d$a;I)Z
    move-result v2
    if-eqz v2, :L6
    invoke-virtual { v12, v1 }, Lcom/baidu/bbalbscesium/j/d$d;->a(Lcom/baidu/bbalbscesium/j/d$a;)V
    goto :L7
  :L6
    invoke-virtual { v13, v1 }, Lcom/baidu/bbalbscesium/j/d$d;->a(Lcom/baidu/bbalbscesium/j/d$a;)V
  :L7
    add-int/lit8 v0, v0, 1
    goto :L5
  :L8
    move v14, v8
  :L9
    const/16 v15, 32
    if-ge v14, v15, :L12
    invoke-virtual { v12 }, Lcom/baidu/bbalbscesium/j/d$d;->a()Ljava/util/List;
    move-result-object v3
    move-object/from16 v0, p0
    move-object/from16 v1, p1
    move v2, v14
    move v4, v9
    move-object v5, v10
    invoke-direct/range { v0 .. v5 }, Lcom/baidu/bbalbscesium/j/d;->a(Ljava/lang/String;ILjava/util/List;ILcom/baidu/bbalbscesium/j/d$f;)Lcom/baidu/bbalbscesium/j/d$a;
    move-result-object v0
    if-nez v0, :L10
    invoke-virtual { v13 }, Lcom/baidu/bbalbscesium/j/d$d;->a()Ljava/util/List;
    move-result-object v3
    move-object/from16 v0, p0
    move-object/from16 v1, p1
    move v2, v14
    move v4, v9
    move-object v5, v10
    invoke-direct/range { v0 .. v5 }, Lcom/baidu/bbalbscesium/j/d;->a(Ljava/lang/String;ILjava/util/List;ILcom/baidu/bbalbscesium/j/d$f;)Lcom/baidu/bbalbscesium/j/d$a;
    move-result-object v0
  :L10
    if-nez v0, :L11
    invoke-static { }, Lcom/baidu/bbalbscesium/j/a$h;->a()Lcom/baidu/bbalbscesium/j/a$h;
    move-result-object v0
    return-object v0
  :L11
    invoke-virtual { v11, v0 }, Lcom/baidu/bbalbscesium/j/d$c;->a(Lcom/baidu/bbalbscesium/j/d$a;)V
    add-int/lit8 v14, v14, 1
    goto :L9
  :L12
    invoke-virtual { v11 }, Lcom/baidu/bbalbscesium/j/d$c;->b()[B
    move-result-object v11
    const-string v0, "0"
    invoke-virtual { v0 }, Ljava/lang/String;->getBytes()[B
    move-result-object v0
    aget-byte v0, v0, v8
    const-string v1, "O"
    invoke-virtual { v1 }, Ljava/lang/String;->getBytes()[B
    move-result-object v1
    aget-byte v1, v1, v8
    const-string v2, "V"
    invoke-virtual { v2 }, Ljava/lang/String;->getBytes()[B
    move-result-object v2
    aget-byte v2, v2, v8
    const/4 v14, 3
    new-array v5, v14, [B
    aput-byte v0, v5, v8
    const/4 v4, 1
    aput-byte v1, v5, v4
    const/4 v0, 2
    aput-byte v2, v5, v0
    move v3, v8
  :L13
    const/16 v16, 0
    if-ge v3, v14, :L15
    aget-byte v2, v5, v3
    invoke-static { v2, v8 }, Lcom/baidu/bbalbscesium/j/d$a;->a(BZ)Lcom/baidu/bbalbscesium/j/d$a;
    move-result-object v1
    const/16 v17, 32
    move-object/from16 v0, p0
    move-object/from16 p2, v1
    move-object/from16 v1, p1
    move v14, v2
    move/from16 v2, v17
    move/from16 v17, v3
    move-object/from16 v3, p2
    move v15, v4
    move v4, v9
    move-object/from16 v19, v5
    move-object v5, v10
    invoke-direct/range { v0 .. v5 }, Lcom/baidu/bbalbscesium/j/d;->a(Ljava/lang/String;ILcom/baidu/bbalbscesium/j/d$a;ILcom/baidu/bbalbscesium/j/d$f;)Z
    move-result v0
    if-eqz v0, :L14
    invoke-static { v14, v15 }, Lcom/baidu/bbalbscesium/j/d$a;->a(BZ)Lcom/baidu/bbalbscesium/j/d$a;
    move-result-object v14
    const/16 v2, 33
    move-object/from16 v0, p0
    move-object/from16 v1, p1
    move-object v3, v14
    move v4, v9
    move-object v5, v10
    invoke-direct/range { v0 .. v5 }, Lcom/baidu/bbalbscesium/j/d;->a(Ljava/lang/String;ILcom/baidu/bbalbscesium/j/d$a;ILcom/baidu/bbalbscesium/j/d$f;)Z
    move-result v0
    if-eqz v0, :L14
    new-instance v0, Lcom/baidu/bbalbscesium/j/d$c;
    invoke-direct { v0, v6 }, Lcom/baidu/bbalbscesium/j/d$c;-><init>(Lcom/baidu/bbalbscesium/j/d;)V
    move-object/from16 v1, p2
    invoke-virtual { v0, v1 }, Lcom/baidu/bbalbscesium/j/d$c;->a(Lcom/baidu/bbalbscesium/j/d$a;)V
    invoke-virtual { v0, v14 }, Lcom/baidu/bbalbscesium/j/d$c;->a(Lcom/baidu/bbalbscesium/j/d$a;)V
    invoke-virtual { v0 }, Lcom/baidu/bbalbscesium/j/d$c;->b()[B
    move-result-object v0
    aget-byte v0, v0, v8
    invoke-static { v0 }, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;
    move-result-object v0
    goto :L16
  :L14
    add-int/lit8 v3, v17, 1
    move v4, v15
    move-object/from16 v5, v19
    const/4 v14, 3
    const/16 v15, 32
    goto :L13
  :L15
    move v15, v4
    move-object/from16 v0, v16
  :L16
    const/16 v14, 34
    if-nez v0, :L21
    new-instance v5, Lcom/baidu/bbalbscesium/j/d$c;
    invoke-direct { v5, v6 }, Lcom/baidu/bbalbscesium/j/d$c;-><init>(Lcom/baidu/bbalbscesium/j/d;)V
    const/16 v4, 32
  :L17
    if-ge v4, v14, :L20
    invoke-virtual { v12 }, Lcom/baidu/bbalbscesium/j/d$d;->a()Ljava/util/List;
    move-result-object v3
    move-object/from16 v0, p0
    move-object/from16 v1, p1
    move v2, v4
    move/from16 v18, v4
    move v4, v9
    move-object v14, v5
    move-object v5, v10
    invoke-direct/range { v0 .. v5 }, Lcom/baidu/bbalbscesium/j/d;->a(Ljava/lang/String;ILjava/util/List;ILcom/baidu/bbalbscesium/j/d$f;)Lcom/baidu/bbalbscesium/j/d$a;
    move-result-object v0
    if-nez v0, :L18
    invoke-virtual { v13 }, Lcom/baidu/bbalbscesium/j/d$d;->a()Ljava/util/List;
    move-result-object v3
    move-object/from16 v0, p0
    move-object/from16 v1, p1
    move/from16 v2, v18
    move v4, v9
    move-object v5, v10
    invoke-direct/range { v0 .. v5 }, Lcom/baidu/bbalbscesium/j/d;->a(Ljava/lang/String;ILjava/util/List;ILcom/baidu/bbalbscesium/j/d$f;)Lcom/baidu/bbalbscesium/j/d$a;
    move-result-object v0
  :L18
    if-nez v0, :L19
    invoke-static { }, Lcom/baidu/bbalbscesium/j/a$h;->a()Lcom/baidu/bbalbscesium/j/a$h;
    move-result-object v0
    return-object v0
  :L19
    invoke-virtual { v14, v0 }, Lcom/baidu/bbalbscesium/j/d$c;->a(Lcom/baidu/bbalbscesium/j/d$a;)V
    add-int/lit8 v4, v18, 1
    move-object v5, v14
    const/16 v14, 34
    goto :L17
  :L20
    move-object v14, v5
    invoke-virtual { v14 }, Lcom/baidu/bbalbscesium/j/d$c;->b()[B
    move-result-object v0
    aget-byte v0, v0, v8
    invoke-static { v0 }, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;
    move-result-object v0
    goto :L22
  :L21
    move v15, v8
  :L22
    move-object v8, v0
    if-eqz v15, :L27
    new-instance v14, Lcom/baidu/bbalbscesium/j/d$c;
    invoke-direct { v14, v6 }, Lcom/baidu/bbalbscesium/j/d$c;-><init>(Lcom/baidu/bbalbscesium/j/d;)V
    const/16 v15, 34
  :L23
    const/16 v0, 94
    if-ge v15, v0, :L26
    invoke-virtual { v12 }, Lcom/baidu/bbalbscesium/j/d$d;->a()Ljava/util/List;
    move-result-object v3
    move-object/from16 v0, p0
    move-object/from16 v1, p1
    move v2, v15
    move v4, v9
    move-object v5, v10
    invoke-direct/range { v0 .. v5 }, Lcom/baidu/bbalbscesium/j/d;->a(Ljava/lang/String;ILjava/util/List;ILcom/baidu/bbalbscesium/j/d$f;)Lcom/baidu/bbalbscesium/j/d$a;
    move-result-object v0
    if-nez v0, :L24
    invoke-virtual { v13 }, Lcom/baidu/bbalbscesium/j/d$d;->a()Ljava/util/List;
    move-result-object v3
    move-object/from16 v0, p0
    move-object/from16 v1, p1
    move v2, v15
    move v4, v9
    move-object v5, v10
    invoke-direct/range { v0 .. v5 }, Lcom/baidu/bbalbscesium/j/d;->a(Ljava/lang/String;ILjava/util/List;ILcom/baidu/bbalbscesium/j/d$f;)Lcom/baidu/bbalbscesium/j/d$a;
    move-result-object v0
  :L24
    if-nez v0, :L25
    goto :L26
  :L25
    invoke-virtual { v14, v0 }, Lcom/baidu/bbalbscesium/j/d$c;->a(Lcom/baidu/bbalbscesium/j/d$a;)V
    add-int/lit8 v15, v15, 1
    goto :L23
  :L26
    invoke-virtual { v14 }, Lcom/baidu/bbalbscesium/j/d$c;->a()I
    move-result v0
    if-lez v0, :L27
    invoke-virtual { v14 }, Lcom/baidu/bbalbscesium/j/d$c;->b()[B
    move-result-object v16
  :L27
    move-object/from16 v0, v16
    new-instance v1, Lcom/baidu/bbalbscesium/j/d$e;
    invoke-virtual { v8 }, Ljava/lang/Byte;->byteValue()B
    move-result v2
    invoke-direct { v1, v11, v2, v0 }, Lcom/baidu/bbalbscesium/j/d$e;-><init>([BB[B)V
    invoke-virtual { v1 }, Lcom/baidu/bbalbscesium/j/d$e;->a()Lcom/baidu/bbalbscesium/h$a;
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
