.class public final Lcom/bumptech/glide/load/model/LazyHeaders$Builder;
.super Ljava/lang/Object;
.source "LazyHeaders.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/bumptech/glide/load/model/LazyHeaders;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = "Builder"
.end annotation

.field private final static DEFAULT_HEADERS:Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Map<",
      "Ljava/lang/String;",
      "Ljava/util/List<",
      "Lcom/bumptech/glide/load/model/LazyHeaderFactory;",
      ">;>;"
    }
  .end annotation
.end field

.field private final static DEFAULT_USER_AGENT:Ljava/lang/String;

.field private final static USER_AGENT_HEADER:Ljava/lang/String; = "User-Agent"

.field private copyOnModify:Z

.field private headers:Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Map<",
      "Ljava/lang/String;",
      "Ljava/util/List<",
      "Lcom/bumptech/glide/load/model/LazyHeaderFactory;",
      ">;>;"
    }
  .end annotation
.end field

.field private isUserAgentDefault:Z

.method static constructor <clinit>()V
  .registers 3
  .line 105
    invoke-static { }, Lcom/bumptech/glide/load/model/LazyHeaders$Builder;->getSanitizedUserAgent()Ljava/lang/String;
    move-result-object v0
    sput-object v0, Lcom/bumptech/glide/load/model/LazyHeaders$Builder;->DEFAULT_USER_AGENT:Ljava/lang/String;
  .line 112
    new-instance v1, Ljava/util/HashMap;
    const/4 v2, 2
    invoke-direct { v1, v2 }, Ljava/util/HashMap;-><init>(I)V
  .line 113
    invoke-static { v0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v2
    if-nez v2, :L0
  .line 114
    new-instance v2, Lcom/bumptech/glide/load/model/LazyHeaders$StringHeaderFactory;
    invoke-direct { v2, v0 }, Lcom/bumptech/glide/load/model/LazyHeaders$StringHeaderFactory;-><init>(Ljava/lang/String;)V
  .line 116
    invoke-static { v2 }, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;
    move-result-object v0
  .line 114
    const-string v2, "User-Agent"
    invoke-interface { v1, v2, v0 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L0
  .line 119
    invoke-static { v1 }, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;
    move-result-object v0
    sput-object v0, Lcom/bumptech/glide/load/model/LazyHeaders$Builder;->DEFAULT_HEADERS:Ljava/util/Map;
    return-void
.end method

.method public constructor <init>()V
  .registers 3
  .line 103
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v0, 1
  .line 122
    iput-boolean v0, p0, Lcom/bumptech/glide/load/model/LazyHeaders$Builder;->copyOnModify:Z
  .line 123
    sget-object v1, Lcom/bumptech/glide/load/model/LazyHeaders$Builder;->DEFAULT_HEADERS:Ljava/util/Map;
    iput-object v1, p0, Lcom/bumptech/glide/load/model/LazyHeaders$Builder;->headers:Ljava/util/Map;
  .line 124
    iput-boolean v0, p0, Lcom/bumptech/glide/load/model/LazyHeaders$Builder;->isUserAgentDefault:Z
    return-void
.end method

.method private copyHeaders()Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/Map<",
      "Ljava/lang/String;",
      "Ljava/util/List<",
      "Lcom/bumptech/glide/load/model/LazyHeaderFactory;",
      ">;>;"
    }
  .end annotation
  .registers 6
  .line 217
    new-instance v0, Ljava/util/HashMap;
    iget-object v1, p0, Lcom/bumptech/glide/load/model/LazyHeaders$Builder;->headers:Ljava/util/Map;
    invoke-interface { v1 }, Ljava/util/Map;->size()I
    move-result v1
    invoke-direct { v0, v1 }, Ljava/util/HashMap;-><init>(I)V
  .line 218
    iget-object v1, p0, Lcom/bumptech/glide/load/model/LazyHeaders$Builder;->headers:Ljava/util/Map;
    invoke-interface { v1 }, Ljava/util/Map;->entrySet()Ljava/util/Set;
    move-result-object v1
    invoke-interface { v1 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L0
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L1
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/util/Map$Entry;
  .line 220
    new-instance v3, Ljava/util/ArrayList;
    invoke-interface { v2 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Ljava/util/Collection;
    invoke-direct { v3, v4 }, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V
  .line 221
    invoke-interface { v2 }, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;
    move-result-object v2
    invoke-interface { v0, v2, v3 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    goto :L0
  :L1
    return-object v0
.end method

.method private copyIfNecessary()V
  .registers 2
  .line 204
    iget-boolean v0, p0, Lcom/bumptech/glide/load/model/LazyHeaders$Builder;->copyOnModify:Z
    if-eqz v0, :L0
    const/4 v0, 0
  .line 205
    iput-boolean v0, p0, Lcom/bumptech/glide/load/model/LazyHeaders$Builder;->copyOnModify:Z
  .line 206
    invoke-direct { p0 }, Lcom/bumptech/glide/load/model/LazyHeaders$Builder;->copyHeaders()Ljava/util/Map;
    move-result-object v0
    iput-object v0, p0, Lcom/bumptech/glide/load/model/LazyHeaders$Builder;->headers:Ljava/util/Map;
  :L0
    return-void
.end method

.method private getFactories(Ljava/lang/String;)Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      ")",
      "Ljava/util/List<",
      "Lcom/bumptech/glide/load/model/LazyHeaderFactory;",
      ">;"
    }
  .end annotation
  .registers 4
  .line 195
    iget-object v0, p0, Lcom/bumptech/glide/load/model/LazyHeaders$Builder;->headers:Ljava/util/Map;
    invoke-interface { v0, p1 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/util/List;
    if-nez v0, :L0
  .line 197
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
  .line 198
    iget-object v1, p0, Lcom/bumptech/glide/load/model/LazyHeaders$Builder;->headers:Ljava/util/Map;
    invoke-interface { v1, p1, v0 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L0
    return-object v0
.end method

.method static getSanitizedUserAgent()Ljava/lang/String;
  .registers 6
  .line 233
    const-string v0, "http.agent"
    invoke-static { v0 }, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
  .line 234
    invoke-static { v0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v1
    if-eqz v1, :L0
    return-object v0
  :L0
  .line 238
    invoke-virtual { v0 }, Ljava/lang/String;->length()I
    move-result v1
  .line 239
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-virtual { v0 }, Ljava/lang/String;->length()I
    move-result v3
    invoke-direct { v2, v3 }, Ljava/lang/StringBuilder;-><init>(I)V
    const/4 v3, 0
  :L1
    if-ge v3, v1, :L5
  .line 241
    invoke-virtual { v0, v3 }, Ljava/lang/String;->charAt(I)C
    move-result v4
    const/16 v5, 31
    if-gt v4, v5, :L2
    const/16 v5, 9
    if-ne v4, v5, :L3
  :L2
    const/16 v5, 127
    if-ge v4, v5, :L3
  .line 243
    invoke-virtual { v2, v4 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    goto :L4
  :L3
    const/16 v4, 63
  .line 245
    invoke-virtual { v2, v4 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  :L4
    add-int/lit8 v3, v3, 1
    goto :L1
  :L5
  .line 248
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public addHeader(Ljava/lang/String;Lcom/bumptech/glide/load/model/LazyHeaderFactory;)Lcom/bumptech/glide/load/model/LazyHeaders$Builder;
  .registers 4
  .line 148
    iget-boolean v0, p0, Lcom/bumptech/glide/load/model/LazyHeaders$Builder;->isUserAgentDefault:Z
    if-eqz v0, :L0
    const-string v0, "User-Agent"
    invoke-virtual { v0, p1 }, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L0
  .line 149
    invoke-virtual { p0, p1, p2 }, Lcom/bumptech/glide/load/model/LazyHeaders$Builder;->setHeader(Ljava/lang/String;Lcom/bumptech/glide/load/model/LazyHeaderFactory;)Lcom/bumptech/glide/load/model/LazyHeaders$Builder;
    move-result-object p1
    return-object p1
  :L0
  .line 152
    invoke-direct { p0 }, Lcom/bumptech/glide/load/model/LazyHeaders$Builder;->copyIfNecessary()V
  .line 153
    invoke-direct { p0, p1 }, Lcom/bumptech/glide/load/model/LazyHeaders$Builder;->getFactories(Ljava/lang/String;)Ljava/util/List;
    move-result-object p1
    invoke-interface { p1, p2 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    return-object p0
.end method

.method public addHeader(Ljava/lang/String;Ljava/lang/String;)Lcom/bumptech/glide/load/model/LazyHeaders$Builder;
  .registers 4
  .line 135
    new-instance v0, Lcom/bumptech/glide/load/model/LazyHeaders$StringHeaderFactory;
    invoke-direct { v0, p2 }, Lcom/bumptech/glide/load/model/LazyHeaders$StringHeaderFactory;-><init>(Ljava/lang/String;)V
    invoke-virtual { p0, p1, v0 }, Lcom/bumptech/glide/load/model/LazyHeaders$Builder;->addHeader(Ljava/lang/String;Lcom/bumptech/glide/load/model/LazyHeaderFactory;)Lcom/bumptech/glide/load/model/LazyHeaders$Builder;
    move-result-object p1
    return-object p1
.end method

.method public build()Lcom/bumptech/glide/load/model/LazyHeaders;
  .registers 3
    const/4 v0, 1
  .line 212
    iput-boolean v0, p0, Lcom/bumptech/glide/load/model/LazyHeaders$Builder;->copyOnModify:Z
  .line 213
    new-instance v0, Lcom/bumptech/glide/load/model/LazyHeaders;
    iget-object v1, p0, Lcom/bumptech/glide/load/model/LazyHeaders$Builder;->headers:Ljava/util/Map;
    invoke-direct { v0, v1 }, Lcom/bumptech/glide/load/model/LazyHeaders;-><init>(Ljava/util/Map;)V
    return-object v0
.end method

.method public setHeader(Ljava/lang/String;Lcom/bumptech/glide/load/model/LazyHeaderFactory;)Lcom/bumptech/glide/load/model/LazyHeaders$Builder;
  .registers 4
  .line 178
    invoke-direct { p0 }, Lcom/bumptech/glide/load/model/LazyHeaders$Builder;->copyIfNecessary()V
    if-nez p2, :L0
  .line 180
    iget-object p2, p0, Lcom/bumptech/glide/load/model/LazyHeaders$Builder;->headers:Ljava/util/Map;
    invoke-interface { p2, p1 }, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    goto :L1
  :L0
  .line 182
    invoke-direct { p0, p1 }, Lcom/bumptech/glide/load/model/LazyHeaders$Builder;->getFactories(Ljava/lang/String;)Ljava/util/List;
    move-result-object v0
  .line 183
    invoke-interface { v0 }, Ljava/util/List;->clear()V
  .line 184
    invoke-interface { v0, p2 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L1
  .line 187
    iget-boolean p2, p0, Lcom/bumptech/glide/load/model/LazyHeaders$Builder;->isUserAgentDefault:Z
    if-eqz p2, :L2
    const-string p2, "User-Agent"
    invoke-virtual { p2, p1 }, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result p1
    if-eqz p1, :L2
    const/4 p1, 0
  .line 188
    iput-boolean p1, p0, Lcom/bumptech/glide/load/model/LazyHeaders$Builder;->isUserAgentDefault:Z
  :L2
    return-object p0
.end method

.method public setHeader(Ljava/lang/String;Ljava/lang/String;)Lcom/bumptech/glide/load/model/LazyHeaders$Builder;
  .registers 4
    if-nez p2, :L0
    const/4 p2, 0
    goto :L1
  :L0
  .line 168
    new-instance v0, Lcom/bumptech/glide/load/model/LazyHeaders$StringHeaderFactory;
    invoke-direct { v0, p2 }, Lcom/bumptech/glide/load/model/LazyHeaders$StringHeaderFactory;-><init>(Ljava/lang/String;)V
    move-object p2, v0
  :L1
    invoke-virtual { p0, p1, p2 }, Lcom/bumptech/glide/load/model/LazyHeaders$Builder;->setHeader(Ljava/lang/String;Lcom/bumptech/glide/load/model/LazyHeaderFactory;)Lcom/bumptech/glide/load/model/LazyHeaders$Builder;
    move-result-object p1
    return-object p1
.end method
