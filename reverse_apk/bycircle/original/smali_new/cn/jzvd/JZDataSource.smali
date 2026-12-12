.class public Lcn/jzvd/JZDataSource;
.super Ljava/lang/Object;
.source "JZDataSource.java"

.field public final static URL_KEY_DEFAULT:Ljava/lang/String; = "URL_KEY_DEFAULT"

.field public currentUrlIndex:I

.field public headerMap:Ljava/util/HashMap;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/HashMap<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
.end field

.field public looping:Z

.field public objects:[Ljava/lang/Object;

.field public title:Ljava/lang/String;

.field public urlsMap:Ljava/util/LinkedHashMap;

.method public constructor <init>(Ljava/lang/Object;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "url"
    }
  .end annotation
  .registers 5
  .line 28
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 11
    new-instance v0, Ljava/util/LinkedHashMap;
    invoke-direct { v0 }, Ljava/util/LinkedHashMap;-><init>()V
    iput-object v0, p0, Lcn/jzvd/JZDataSource;->urlsMap:Ljava/util/LinkedHashMap;
  .line 12
    const-string v0, ""
    iput-object v0, p0, Lcn/jzvd/JZDataSource;->title:Ljava/lang/String;
  .line 13
    new-instance v0, Ljava/util/HashMap;
    invoke-direct { v0 }, Ljava/util/HashMap;-><init>()V
    iput-object v0, p0, Lcn/jzvd/JZDataSource;->headerMap:Ljava/util/HashMap;
    const/4 v0, 0
  .line 14
    iput-boolean v0, p0, Lcn/jzvd/JZDataSource;->looping:Z
  .line 29
    iget-object v1, p0, Lcn/jzvd/JZDataSource;->urlsMap:Ljava/util/LinkedHashMap;
    const-string v2, "URL_KEY_DEFAULT"
    invoke-virtual { v1, v2, p1 }, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 30
    iput v0, p0, Lcn/jzvd/JZDataSource;->currentUrlIndex:I
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "url"
    }
  .end annotation
  .registers 5
  .line 17
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 11
    new-instance v0, Ljava/util/LinkedHashMap;
    invoke-direct { v0 }, Ljava/util/LinkedHashMap;-><init>()V
    iput-object v0, p0, Lcn/jzvd/JZDataSource;->urlsMap:Ljava/util/LinkedHashMap;
  .line 12
    const-string v0, ""
    iput-object v0, p0, Lcn/jzvd/JZDataSource;->title:Ljava/lang/String;
  .line 13
    new-instance v0, Ljava/util/HashMap;
    invoke-direct { v0 }, Ljava/util/HashMap;-><init>()V
    iput-object v0, p0, Lcn/jzvd/JZDataSource;->headerMap:Ljava/util/HashMap;
    const/4 v0, 0
  .line 14
    iput-boolean v0, p0, Lcn/jzvd/JZDataSource;->looping:Z
  .line 18
    iget-object v1, p0, Lcn/jzvd/JZDataSource;->urlsMap:Ljava/util/LinkedHashMap;
    const-string v2, "URL_KEY_DEFAULT"
    invoke-virtual { v1, v2, p1 }, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 19
    iput v0, p0, Lcn/jzvd/JZDataSource;->currentUrlIndex:I
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "url",
      "title"
    }
  .end annotation
  .registers 6
  .line 22
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 11
    new-instance v0, Ljava/util/LinkedHashMap;
    invoke-direct { v0 }, Ljava/util/LinkedHashMap;-><init>()V
    iput-object v0, p0, Lcn/jzvd/JZDataSource;->urlsMap:Ljava/util/LinkedHashMap;
  .line 12
    const-string v0, ""
    iput-object v0, p0, Lcn/jzvd/JZDataSource;->title:Ljava/lang/String;
  .line 13
    new-instance v0, Ljava/util/HashMap;
    invoke-direct { v0 }, Ljava/util/HashMap;-><init>()V
    iput-object v0, p0, Lcn/jzvd/JZDataSource;->headerMap:Ljava/util/HashMap;
    const/4 v0, 0
  .line 14
    iput-boolean v0, p0, Lcn/jzvd/JZDataSource;->looping:Z
  .line 23
    iget-object v1, p0, Lcn/jzvd/JZDataSource;->urlsMap:Ljava/util/LinkedHashMap;
    const-string v2, "URL_KEY_DEFAULT"
    invoke-virtual { v1, v2, p1 }, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 24
    iput-object p2, p0, Lcn/jzvd/JZDataSource;->title:Ljava/lang/String;
  .line 25
    iput v0, p0, Lcn/jzvd/JZDataSource;->currentUrlIndex:I
    return-void
.end method

.method public constructor <init>(Ljava/util/LinkedHashMap;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "urlsMap"
    }
  .end annotation
  .registers 4
  .line 33
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 11
    new-instance v0, Ljava/util/LinkedHashMap;
    invoke-direct { v0 }, Ljava/util/LinkedHashMap;-><init>()V
    iput-object v0, p0, Lcn/jzvd/JZDataSource;->urlsMap:Ljava/util/LinkedHashMap;
  .line 12
    const-string v0, ""
    iput-object v0, p0, Lcn/jzvd/JZDataSource;->title:Ljava/lang/String;
  .line 13
    new-instance v0, Ljava/util/HashMap;
    invoke-direct { v0 }, Ljava/util/HashMap;-><init>()V
    iput-object v0, p0, Lcn/jzvd/JZDataSource;->headerMap:Ljava/util/HashMap;
    const/4 v0, 0
  .line 14
    iput-boolean v0, p0, Lcn/jzvd/JZDataSource;->looping:Z
  .line 34
    iget-object v1, p0, Lcn/jzvd/JZDataSource;->urlsMap:Ljava/util/LinkedHashMap;
    invoke-virtual { v1 }, Ljava/util/LinkedHashMap;->clear()V
  .line 35
    iget-object v1, p0, Lcn/jzvd/JZDataSource;->urlsMap:Ljava/util/LinkedHashMap;
    invoke-virtual { v1, p1 }, Ljava/util/LinkedHashMap;->putAll(Ljava/util/Map;)V
  .line 36
    iput v0, p0, Lcn/jzvd/JZDataSource;->currentUrlIndex:I
    return-void
.end method

.method public constructor <init>(Ljava/util/LinkedHashMap;Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "urlsMap",
      "title"
    }
  .end annotation
  .registers 5
  .line 39
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 11
    new-instance v0, Ljava/util/LinkedHashMap;
    invoke-direct { v0 }, Ljava/util/LinkedHashMap;-><init>()V
    iput-object v0, p0, Lcn/jzvd/JZDataSource;->urlsMap:Ljava/util/LinkedHashMap;
  .line 12
    const-string v0, ""
    iput-object v0, p0, Lcn/jzvd/JZDataSource;->title:Ljava/lang/String;
  .line 13
    new-instance v0, Ljava/util/HashMap;
    invoke-direct { v0 }, Ljava/util/HashMap;-><init>()V
    iput-object v0, p0, Lcn/jzvd/JZDataSource;->headerMap:Ljava/util/HashMap;
    const/4 v0, 0
  .line 14
    iput-boolean v0, p0, Lcn/jzvd/JZDataSource;->looping:Z
  .line 40
    iget-object v1, p0, Lcn/jzvd/JZDataSource;->urlsMap:Ljava/util/LinkedHashMap;
    invoke-virtual { v1 }, Ljava/util/LinkedHashMap;->clear()V
  .line 41
    iget-object v1, p0, Lcn/jzvd/JZDataSource;->urlsMap:Ljava/util/LinkedHashMap;
    invoke-virtual { v1, p1 }, Ljava/util/LinkedHashMap;->putAll(Ljava/util/Map;)V
  .line 42
    iput-object p2, p0, Lcn/jzvd/JZDataSource;->title:Ljava/lang/String;
  .line 43
    iput v0, p0, Lcn/jzvd/JZDataSource;->currentUrlIndex:I
    return-void
.end method

.method public cloneMe()Lcn/jzvd/JZDataSource;
  .registers 4
  .line 84
    new-instance v0, Ljava/util/LinkedHashMap;
    invoke-direct { v0 }, Ljava/util/LinkedHashMap;-><init>()V
  .line 85
    iget-object v1, p0, Lcn/jzvd/JZDataSource;->urlsMap:Ljava/util/LinkedHashMap;
    invoke-virtual { v0, v1 }, Ljava/util/LinkedHashMap;->putAll(Ljava/util/Map;)V
  .line 86
    new-instance v1, Lcn/jzvd/JZDataSource;
    iget-object v2, p0, Lcn/jzvd/JZDataSource;->title:Ljava/lang/String;
    invoke-direct { v1, v0, v2 }, Lcn/jzvd/JZDataSource;-><init>(Ljava/util/LinkedHashMap;Ljava/lang/String;)V
    return-object v1
.end method

.method public containsTheUrl(Ljava/lang/Object;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "object"
    }
  .end annotation
  .registers 3
    if-eqz p1, :L0
  .line 78
    iget-object v0, p0, Lcn/jzvd/JZDataSource;->urlsMap:Ljava/util/LinkedHashMap;
    invoke-virtual { v0, p1 }, Ljava/util/LinkedHashMap;->containsValue(Ljava/lang/Object;)Z
    move-result p1
    return p1
  :L0
    const/4 p1, 0
    return p1
.end method

.method public getCurrentKey()Ljava/lang/Object;
  .registers 2
  .line 51
    iget v0, p0, Lcn/jzvd/JZDataSource;->currentUrlIndex:I
    invoke-virtual { p0, v0 }, Lcn/jzvd/JZDataSource;->getKeyFromDataSource(I)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public getCurrentUrl()Ljava/lang/Object;
  .registers 2
  .line 47
    iget v0, p0, Lcn/jzvd/JZDataSource;->currentUrlIndex:I
    invoke-virtual { p0, v0 }, Lcn/jzvd/JZDataSource;->getValueFromLinkedMap(I)Ljava/lang/Object;
    move-result-object v0
    return-object v0
.end method

.method public getKeyFromDataSource(I)Ljava/lang/String;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "index"
    }
  .end annotation
  .registers 5
  .line 56
    iget-object v0, p0, Lcn/jzvd/JZDataSource;->urlsMap:Ljava/util/LinkedHashMap;
    invoke-virtual { v0 }, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object v0
    const/4 v1, 0
  :L0
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L2
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    if-ne v1, p1, :L1
  .line 58
    invoke-virtual { v2 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object p1
    return-object p1
  :L1
    add-int/lit8 v1, v1, 1
    goto :L0
  :L2
    const/4 p1, 0
    return-object p1
.end method

.method public getValueFromLinkedMap(I)Ljava/lang/Object;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "index"
    }
  .end annotation
  .registers 5
  .line 67
    iget-object v0, p0, Lcn/jzvd/JZDataSource;->urlsMap:Ljava/util/LinkedHashMap;
    invoke-virtual { v0 }, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object v0
    const/4 v1, 0
  :L0
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L2
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    if-ne v1, p1, :L1
  .line 69
    iget-object p1, p0, Lcn/jzvd/JZDataSource;->urlsMap:Ljava/util/LinkedHashMap;
    invoke-virtual { p1, v2 }, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    return-object p1
  :L1
    add-int/lit8 v1, v1, 1
    goto :L0
  :L2
    const/4 p1, 0
    return-object p1
.end method
