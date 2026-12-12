.class public Lcom/liulishuo/okdownload/core/Util;
.super Ljava/lang/Object;
.source "Util.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/liulishuo/okdownload/core/Util$EmptyLogger;,
    Lcom/liulishuo/okdownload/core/Util$Logger;
  }
.end annotation

.field public final static ACCEPT_RANGES:Ljava/lang/String; = "Accept-Ranges"

.field public final static CHUNKED_CONTENT_LENGTH:I = -1

.field public final static CONTENT_DISPOSITION:Ljava/lang/String; = "Content-Disposition"

.field public final static CONTENT_LENGTH:Ljava/lang/String; = "Content-Length"

.field public final static CONTENT_RANGE:Ljava/lang/String; = "Content-Range"

.field public final static ETAG:Ljava/lang/String; = "Etag"

.field public final static IF_MATCH:Ljava/lang/String; = "If-Match"

.field public final static METHOD_HEAD:Ljava/lang/String; = "HEAD"

.field public final static RANGE:Ljava/lang/String; = "Range"

.field public final static RANGE_NOT_SATISFIABLE:I = 416

.field public final static TRANSFER_ENCODING:Ljava/lang/String; = "Transfer-Encoding"

.field public final static USER_AGENT:Ljava/lang/String; = "User-Agent"

.field public final static VALUE_CHUNKED:Ljava/lang/String; = "chunked"

.field private static logger:Lcom/liulishuo/okdownload/core/Util$Logger;

.method static constructor <clinit>()V
  .registers 1
  .line 107
    new-instance v0, Lcom/liulishuo/okdownload/core/Util$EmptyLogger;
    invoke-direct { v0 }, Lcom/liulishuo/okdownload/core/Util$EmptyLogger;-><init>()V
    sput-object v0, Lcom/liulishuo/okdownload/core/Util;->logger:Lcom/liulishuo/okdownload/core/Util$Logger;
    return-void
.end method

.method public constructor <init>()V
  .registers 1
  .line 61
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static addDefaultUserAgent(Lcom/liulishuo/okdownload/core/connection/DownloadConnection;)V
  .registers 3
  .line 456
    const-string v0, "User-Agent"
    const-string v1, "OkDownload/1.0.7"
    invoke-interface { p0, v0, v1 }, Lcom/liulishuo/okdownload/core/connection/DownloadConnection;->addHeader(Ljava/lang/String;Ljava/lang/String;)V
    return-void
.end method

.method public static addRequestHeaderFields(Ljava/util/Map;Lcom/liulishuo/okdownload/core/connection/DownloadConnection;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/Map<",
      "Ljava/lang/String;",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;>;",
      "Lcom/liulishuo/okdownload/core/connection/DownloadConnection;",
      ")V"
    }
  .end annotation
  .registers 5
  .line 445
    invoke-interface { p0 }, Ljava/util/Map;->entrySet()Ljava/util/Set;
    move-result-object p0
    invoke-interface { p0 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object p0
  :L0
    invoke-interface { p0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L2
    invoke-interface { p0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/util/Map$Entry;
  .line 446
    invoke-interface { v0 }, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/String;
  .line 447
    invoke-interface { v0 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/util/List;
  .line 448
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L1
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L0
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/lang/String;
  .line 449
    invoke-interface { p1, v1, v2 }, Lcom/liulishuo/okdownload/core/connection/DownloadConnection;->addHeader(Ljava/lang/String;Ljava/lang/String;)V
    goto :L1
  :L2
    return-void
.end method

.method public static addUserRequestHeaderField(Ljava/util/Map;Lcom/liulishuo/okdownload/core/connection/DownloadConnection;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/Map<",
      "Ljava/lang/String;",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;>;",
      "Lcom/liulishuo/okdownload/core/connection/DownloadConnection;",
      ")V"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 2
  .line 438
    invoke-static { p0 }, Lcom/liulishuo/okdownload/core/Util;->inspectUserHeader(Ljava/util/Map;)V
  .line 439
    invoke-static { p0, p1 }, Lcom/liulishuo/okdownload/core/Util;->addRequestHeaderFields(Ljava/util/Map;Lcom/liulishuo/okdownload/core/connection/DownloadConnection;)V
    return-void
.end method

.method public static assembleBlock(Lcom/liulishuo/okdownload/DownloadTask;Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;JZ)V
  .registers 14
  .line 300
    invoke-static { }, Lcom/liulishuo/okdownload/OkDownload;->with()Lcom/liulishuo/okdownload/OkDownload;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/liulishuo/okdownload/OkDownload;->downloadStrategy()Lcom/liulishuo/okdownload/core/download/DownloadStrategy;
    move-result-object v0
    invoke-virtual { v0, p4 }, Lcom/liulishuo/okdownload/core/download/DownloadStrategy;->isUseMultiBlock(Z)Z
    move-result p4
    if-eqz p4, :L0
  .line 301
    invoke-static { }, Lcom/liulishuo/okdownload/OkDownload;->with()Lcom/liulishuo/okdownload/OkDownload;
    move-result-object p4
    invoke-virtual { p4 }, Lcom/liulishuo/okdownload/OkDownload;->downloadStrategy()Lcom/liulishuo/okdownload/core/download/DownloadStrategy;
    move-result-object p4
  .line 302
    invoke-virtual { p4, p0, p2, p3 }, Lcom/liulishuo/okdownload/core/download/DownloadStrategy;->determineBlockCount(Lcom/liulishuo/okdownload/DownloadTask;J)I
    move-result p0
    goto :L1
  :L0
    const/4 p0, 1
  :L1
  .line 307
    invoke-virtual { p1 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;->resetBlockInfos()V
    int-to-long v0, p0
  .line 308
    div-long v2, p2, v0
    const-wide/16 v4, 0
    const/4 p4, 0
    move-wide v6, v4
  :L2
    if-ge p4, p0, :L5
    add-long/2addr v4, v6
    if-nez p4, :L3
  .line 315
    rem-long v6, p2, v0
    add-long/2addr v6, v2
    goto :L4
  :L3
    move-wide v6, v2
  :L4
  .line 321
    new-instance v8, Lcom/liulishuo/okdownload/core/breakpoint/BlockInfo;
    invoke-direct { v8, v4, v5, v6, v7 }, Lcom/liulishuo/okdownload/core/breakpoint/BlockInfo;-><init>(JJ)V
  .line 322
    invoke-virtual { p1, v8 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;->addBlock(Lcom/liulishuo/okdownload/core/breakpoint/BlockInfo;)V
    add-int/lit8 p4, p4, 1
    goto :L2
  :L5
    return-void
.end method

.method public static checkPermission(Ljava/lang/String;)Z
  .registers 2
  .line 351
    invoke-static { }, Lcom/liulishuo/okdownload/OkDownload;->with()Lcom/liulishuo/okdownload/OkDownload;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/liulishuo/okdownload/OkDownload;->context()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { v0, p0 }, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I
    move-result p0
    if-nez p0, :L0
    const/4 p0, 1
    goto :L1
  :L0
    const/4 p0, 0
  :L1
    return p0
.end method

.method public static createDefaultConnectionFactory()Lcom/liulishuo/okdownload/core/connection/DownloadConnection$Factory;
  .catch Ljava/lang/ClassNotFoundException; { :L0 .. :L1 } :L2
  .catch Ljava/lang/InstantiationException; { :L0 .. :L1 } :L2
  .catch Ljava/lang/IllegalAccessException; { :L0 .. :L1 } :L2
  .catch Ljava/lang/NoSuchMethodException; { :L0 .. :L1 } :L2
  .catch Ljava/lang/reflect/InvocationTargetException; { :L0 .. :L1 } :L2
  .registers 3
  :L0
  .line 283
    const-string v0, "com.liulishuo.okdownload.core.connection.DownloadOkHttp3Connection$Factory"
    invoke-static { v0 }, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;
    move-result-object v0
    const/4 v1, 0
    new-array v2, v1, [Ljava/lang/Class;
  .line 284
    invoke-virtual { v0, v2 }, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;
    move-result-object v0
  .line 285
    new-array v1, v1, [Ljava/lang/Object;
    invoke-virtual { v0, v1 }, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/liulishuo/okdownload/core/connection/DownloadConnection$Factory;
  :L1
    return-object v0
  :L2
  .line 293
    new-instance v0, Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection$Factory;
    invoke-direct { v0 }, Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection$Factory;-><init>()V
    return-object v0
.end method

.method public static createDefaultDatabase(Landroid/content/Context;)Lcom/liulishuo/okdownload/core/breakpoint/DownloadStore;
  .catch Ljava/lang/ClassNotFoundException; { :L0 .. :L1 } :L2
  .catch Ljava/lang/InstantiationException; { :L0 .. :L1 } :L2
  .catch Ljava/lang/IllegalAccessException; { :L0 .. :L1 } :L2
  .catch Ljava/lang/NoSuchMethodException; { :L0 .. :L1 } :L2
  .catch Ljava/lang/reflect/InvocationTargetException; { :L0 .. :L1 } :L2
  .registers 5
  :L0
  .line 251
    const-string v0, "com.liulishuo.okdownload.core.breakpoint.BreakpointStoreOnSQLite"
    invoke-static { v0 }, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;
    move-result-object v0
    const/4 v1, 1
    new-array v1, v1, [Ljava/lang/Class;
    const-class v2, Landroid/content/Context;
    const/4 v3, 0
    aput-object v2, v1, v3
  .line 252
    invoke-virtual { v0, v1 }, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;
    move-result-object v0
  .line 253
    filled-new-array { p0 }, [Ljava/lang/Object;
    move-result-object p0
    invoke-virtual { v0, p0 }, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p0
    check-cast p0, Lcom/liulishuo/okdownload/core/breakpoint/DownloadStore;
  :L1
    return-object p0
  :L2
  .line 261
    new-instance p0, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointStoreOnCache;
    invoke-direct { p0 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointStoreOnCache;-><init>()V
    return-object p0
.end method

.method public static createRemitDatabase(Lcom/liulishuo/okdownload/core/breakpoint/DownloadStore;)Lcom/liulishuo/okdownload/core/breakpoint/DownloadStore;
  .catch Ljava/lang/IllegalAccessException; { :L0 .. :L1 } :L2
  .catch Ljava/lang/NoSuchMethodException; { :L0 .. :L1 } :L2
  .catch Ljava/lang/reflect/InvocationTargetException; { :L0 .. :L1 } :L2
  .registers 5
  :L0
  .line 267
    invoke-virtual { p0 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v0
    const-string v1, "createRemitSelf"
    const/4 v2, 0
    new-array v3, v2, [Ljava/lang/Class;
  .line 268
    invoke-virtual { v0, v1, v3 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v0
  .line 269
    new-array v1, v2, [Ljava/lang/Object;
    invoke-virtual { v0, p0, v1 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/liulishuo/okdownload/core/breakpoint/DownloadStore;
  :L1
    move-object p0, v0
  :L2
  .line 275
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "Get final download store is "
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    const-string v1, "Util"
    invoke-static { v1, v0 }, Lcom/liulishuo/okdownload/core/Util;->d(Ljava/lang/String;Ljava/lang/String;)V
    return-object p0
.end method

.method public static d(Ljava/lang/String;Ljava/lang/String;)V
  .registers 3
  .line 149
    sget-object v0, Lcom/liulishuo/okdownload/core/Util;->logger:Lcom/liulishuo/okdownload/core/Util$Logger;
    if-eqz v0, :L0
  .line 150
    invoke-interface { v0, p0, p1 }, Lcom/liulishuo/okdownload/core/Util$Logger;->d(Ljava/lang/String;Ljava/lang/String;)V
    return-void
  :L0
  .line 154
    invoke-static { p0, p1 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    return-void
.end method

.method public static e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Exception;)V
  .registers 4
  .line 131
    sget-object v0, Lcom/liulishuo/okdownload/core/Util;->logger:Lcom/liulishuo/okdownload/core/Util$Logger;
    if-eqz v0, :L0
  .line 132
    invoke-interface { v0, p0, p1, p2 }, Lcom/liulishuo/okdownload/core/Util$Logger;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Exception;)V
    return-void
  :L0
  .line 136
    invoke-static { p0, p1, p2 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    return-void
.end method

.method public static enableConsoleLog()V
  .registers 1
    const/4 v0, 0
  .line 113
    sput-object v0, Lcom/liulishuo/okdownload/core/Util;->logger:Lcom/liulishuo/okdownload/core/Util$Logger;
    return-void
.end method

.method public static getFilenameFromContentUri(Landroid/net/Uri;)Ljava/lang/String;
  .catchall { :L0 .. :L1 } :L2
  .registers 8
  .line 381
    invoke-static { }, Lcom/liulishuo/okdownload/OkDownload;->with()Lcom/liulishuo/okdownload/OkDownload;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/liulishuo/okdownload/OkDownload;->context()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v1
    const/4 v5, 0
    const/4 v6, 0
    const/4 v3, 0
    const/4 v4, 0
    move-object v2, p0
  .line 382
    invoke-virtual/range { v1 .. v6 }, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    move-result-object p0
    if-eqz p0, :L3
  :L0
  .line 385
    invoke-interface { p0 }, Landroid/database/Cursor;->moveToFirst()Z
  .line 386
    const-string v0, "_display_name"
  .line 387
    invoke-interface { p0, v0 }, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I
    move-result v0
    invoke-interface { p0, v0 }, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    move-result-object v0
  :L1
  .line 389
    invoke-interface { p0 }, Landroid/database/Cursor;->close()V
    return-object v0
  :L2
    move-exception v0
    invoke-interface { p0 }, Landroid/database/Cursor;->close()V
  .line 390
    throw v0
  :L3
    const/4 p0, 0
    return-object p0
.end method

.method public static getFreeSpaceBytes(Landroid/os/StatFs;)J
  .registers 3
  .line 225
    invoke-virtual { p0 }, Landroid/os/StatFs;->getAvailableBytes()J
    move-result-wide v0
    return-wide v0
.end method

.method public static getLogger()Lcom/liulishuo/okdownload/core/Util$Logger;
  .registers 1
  .line 127
    sget-object v0, Lcom/liulishuo/okdownload/core/Util;->logger:Lcom/liulishuo/okdownload/core/Util$Logger;
    return-object v0
.end method

.method public static getParentFile(Ljava/io/File;)Ljava/io/File;
  .registers 2
  .line 398
    invoke-virtual { p0 }, Ljava/io/File;->getParentFile()Ljava/io/File;
    move-result-object p0
    if-nez p0, :L0
  .line 399
    new-instance p0, Ljava/io/File;
    const-string v0, "/"
    invoke-direct { p0, v0 }, Ljava/io/File;-><init>(Ljava/lang/String;)V
  :L0
    return-object p0
.end method

.method public static getSizeFromContentUri(Landroid/net/Uri;)J
  .catchall { :L0 .. :L1 } :L2
  .registers 8
  .line 403
    invoke-static { }, Lcom/liulishuo/okdownload/OkDownload;->with()Lcom/liulishuo/okdownload/OkDownload;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/liulishuo/okdownload/OkDownload;->context()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v1
    const/4 v5, 0
    const/4 v6, 0
    const/4 v3, 0
    const/4 v4, 0
    move-object v2, p0
  .line 404
    invoke-virtual/range { v1 .. v6 }, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    move-result-object p0
    if-eqz p0, :L3
  :L0
  .line 407
    invoke-interface { p0 }, Landroid/database/Cursor;->moveToFirst()Z
  .line 408
    const-string v0, "_size"
  .line 409
    invoke-interface { p0, v0 }, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I
    move-result v0
    invoke-interface { p0, v0 }, Landroid/database/Cursor;->getLong(I)J
    move-result-wide v0
  :L1
  .line 411
    invoke-interface { p0 }, Landroid/database/Cursor;->close()V
    return-wide v0
  :L2
    move-exception v0
    invoke-interface { p0 }, Landroid/database/Cursor;->close()V
  .line 412
    throw v0
  :L3
    const-wide/16 v0, 0
    return-wide v0
.end method

.method public static humanReadableBytes(JZ)Ljava/lang/String;
  .registers 10
    if-eqz p2, :L0
    const/16 v0, 1000
    goto :L1
  :L0
    const/16 v0, 1024
  :L1
    int-to-long v1, v0
    cmp-long v1, p0, v1
    if-gez v1, :L2
  .line 239
    new-instance p2, Ljava/lang/StringBuilder;
    invoke-direct { p2 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { p2, p0, p1 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object p0
    const-string p1, " B"
    invoke-virtual { p0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L2
    long-to-double p0, p0
  .line 240
    invoke-static { p0, p1 }, Ljava/lang/Math;->log(D)D
    move-result-wide v1
    int-to-double v3, v0
    invoke-static { v3, v4 }, Ljava/lang/Math;->log(D)D
    move-result-wide v5
    div-double/2addr v1, v5
    double-to-int v0, v1
  .line 241
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    if-eqz p2, :L3
    const-string v2, "kMGTPE"
    goto :L4
  :L3
    const-string v2, "KMGTPE"
  :L4
    add-int/lit8 v5, v0, -1
    invoke-virtual { v2, v5 }, Ljava/lang/String;->charAt(I)C
    move-result v2
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object v1
    if-eqz p2, :L5
    const-string p2, ""
    goto :L6
  :L5
    const-string p2, "i"
  :L6
    invoke-virtual { v1, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p2
  .line 242
    sget-object v1, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;
    int-to-double v5, v0
    invoke-static { v3, v4, v5, v6 }, Ljava/lang/Math;->pow(DD)D
    move-result-wide v2
    div-double/2addr p0, v2
    invoke-static { p0, p1 }, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;
    move-result-object p0
    filled-new-array { p0, p2 }, [Ljava/lang/Object;
    move-result-object p0
    const-string p1, "%.1f %sB"
    invoke-static { v1, p1, p0 }, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method public static i(Ljava/lang/String;Ljava/lang/String;)V
  .registers 3
  .line 158
    sget-object v0, Lcom/liulishuo/okdownload/core/Util;->logger:Lcom/liulishuo/okdownload/core/Util$Logger;
    if-eqz v0, :L0
  .line 159
    invoke-interface { v0, p0, p1 }, Lcom/liulishuo/okdownload/core/Util$Logger;->i(Ljava/lang/String;Ljava/lang/String;)V
    return-void
  :L0
  .line 163
    invoke-static { p0, p1 }, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    return-void
.end method

.method public static inspectUserHeader(Ljava/util/Map;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/Map<",
      "Ljava/lang/String;",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;>;)V"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 2
  .line 430
    const-string v0, "If-Match"
    invoke-interface { p0, v0 }, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L0
    const-string v0, "Range"
    invoke-interface { p0, v0 }, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L0
    return-void
  :L0
  .line 431
    new-instance p0, Ljava/io/IOException;
    const-string v0, "If-Match and Range only can be handle by internal!"
    invoke-direct { p0, v0 }, Ljava/io/IOException;-><init>(Ljava/lang/String;)V
    throw p0
.end method

.method public static isCorrectFull(JJ)Z
  .registers 4
    cmp-long p0, p0, p2
    if-nez p0, :L0
    const/4 p0, 1
    goto :L1
  :L0
    const/4 p0, 0
  :L1
    return p0
.end method

.method public static isEmpty(Ljava/lang/CharSequence;)Z
  .registers 1
    if-eqz p0, :L1
  .line 168
    invoke-interface { p0 }, Ljava/lang/CharSequence;->length()I
    move-result p0
    if-nez p0, :L0
    goto :L1
  :L0
    const/4 p0, 0
    goto :L2
  :L1
    const/4 p0, 1
  :L2
    return p0
.end method

.method public static isNetworkAvailable(Landroid/net/ConnectivityManager;)Z
  .registers 3
    const/4 v0, 1
    if-nez p0, :L0
  .line 419
    const-string p0, "Util"
    const-string v1, "failed to get connectivity manager!"
    invoke-static { p0, v1 }, Lcom/liulishuo/okdownload/core/Util;->w(Ljava/lang/String;Ljava/lang/String;)V
    return v0
  :L0
  .line 424
    invoke-virtual { p0 }, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;
    move-result-object p0
    if-eqz p0, :L1
  .line 425
    invoke-virtual { p0 }, Landroid/net/NetworkInfo;->isConnected()Z
    move-result p0
    if-eqz p0, :L1
    goto :L2
  :L1
    const/4 v0, 0
  :L2
    return v0
.end method

.method public static isNetworkNotOnWifiType(Landroid/net/ConnectivityManager;)Z
  .registers 3
    const/4 v0, 1
    if-nez p0, :L0
  .line 340
    const-string p0, "Util"
    const-string v1, "failed to get connectivity manager!"
    invoke-static { p0, v1 }, Lcom/liulishuo/okdownload/core/Util;->w(Ljava/lang/String;Ljava/lang/String;)V
    return v0
  :L0
  .line 345
    invoke-virtual { p0 }, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;
    move-result-object p0
    if-eqz p0, :L2
  .line 347
    invoke-virtual { p0 }, Landroid/net/NetworkInfo;->getType()I
    move-result p0
    if-eq p0, v0, :L1
    goto :L2
  :L1
    const/4 v0, 0
  :L2
    return v0
.end method

.method public static isUriContentScheme(Landroid/net/Uri;)Z
  .registers 2
  .line 373
    invoke-virtual { p0 }, Landroid/net/Uri;->getScheme()Ljava/lang/String;
    move-result-object p0
    const-string v0, "content"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    return p0
.end method

.method public static isUriFileScheme(Landroid/net/Uri;)Z
  .registers 2
  .line 377
    invoke-virtual { p0 }, Landroid/net/Uri;->getScheme()Ljava/lang/String;
    move-result-object p0
    const-string v0, "file"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    return p0
.end method

.method public static md5(Ljava/lang/String;)Ljava/lang/String;
  .catch Ljava/security/NoSuchAlgorithmException; { :L0 .. :L1 } :L2
  .catch Ljava/io/UnsupportedEncodingException; { :L0 .. :L1 } :L2
  .registers 6
    const/4 v0, 0
  :L0
  .line 186
    const-string v1, "MD5"
    invoke-static { v1 }, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;
    move-result-object v1
    const-string v2, "UTF-8"
    invoke-virtual { p0, v2 }, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B
    move-result-object p0
    invoke-virtual { v1, p0 }, Ljava/security/MessageDigest;->digest([B)[B
    move-result-object p0
  :L1
    goto :L3
  :L2
    move-object p0, v0
  :L3
    if-eqz p0, :L7
  .line 191
    new-instance v0, Ljava/lang/StringBuilder;
    array-length v1, p0
    mul-int/lit8 v1, v1, 2
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(I)V
  .line 192
    array-length v1, p0
    const/4 v2, 0
  :L4
    if-ge v2, v1, :L6
    aget-byte v3, p0, v2
    and-int/lit16 v3, v3, 255
    const/16 v4, 16
    if-ge v3, v4, :L5
    const/16 v4, 48
  .line 193
    invoke-virtual { v0, v4 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  :L5
  .line 194
    invoke-static { v3 }, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    add-int/lit8 v2, v2, 1
    goto :L4
  :L6
  .line 196
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L7
    return-object v0
.end method

.method public static parseContentLength(Ljava/lang/String;)J
  .catch Ljava/lang/NumberFormatException; { :L0 .. :L1 } :L2
  .registers 5
    const-wide/16 v0, -1
    if-nez p0, :L0
    return-wide v0
  :L0
  .line 330
    invoke-static { p0 }, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J
    move-result-wide v0
  :L1
    return-wide v0
  :L2
  .line 332
    new-instance v2, Ljava/lang/StringBuilder;
    const-string v3, "parseContentLength failed parse for '"
    invoke-direct { v2, v3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v2, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    const-string v2, "'"
    invoke-virtual { p0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    const-string v2, "Util"
    invoke-static { v2, p0 }, Lcom/liulishuo/okdownload/core/Util;->d(Ljava/lang/String;Ljava/lang/String;)V
    return-wide v0
.end method

.method public static parseContentLengthFromContentRange(Ljava/lang/String;)J
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 6
    const-wide/16 v0, -1
    if-eqz p0, :L3
  .line 356
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result v2
    if-nez v2, :L0
    goto :L3
  :L0
  .line 359
    const-string v2, "bytes (\\d+)-(\\d+)/\\d+"
    invoke-static { v2 }, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object v2
  .line 360
    invoke-virtual { v2, p0 }, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;
    move-result-object p0
  .line 361
    invoke-virtual { p0 }, Ljava/util/regex/Matcher;->find()Z
    move-result v2
    if-eqz v2, :L3
    const/4 v2, 1
  .line 362
    invoke-virtual { p0, v2 }, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;
    move-result-object v2
    invoke-static { v2 }, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J
    move-result-wide v2
    const/4 v4, 2
  .line 363
    invoke-virtual { p0, v4 }, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;
    move-result-object p0
    invoke-static { p0 }, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J
    move-result-wide v0
  :L1
    sub-long/2addr v0, v2
    const-wide/16 v2, 1
    add-long/2addr v0, v2
    return-wide v0
  :L2
    move-exception p0
  .line 367
    new-instance v2, Ljava/lang/StringBuilder;
    const-string v3, "parse content-length from content-range failed "
    invoke-direct { v2, v3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v2, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    const-string v2, "Util"
    invoke-static { v2, p0 }, Lcom/liulishuo/okdownload/core/Util;->w(Ljava/lang/String;Ljava/lang/String;)V
  :L3
    return-wide v0
.end method

.method public static resetBlockIfDirty(Lcom/liulishuo/okdownload/core/breakpoint/BlockInfo;)V
  .registers 5
  .line 209
    invoke-virtual { p0 }, Lcom/liulishuo/okdownload/core/breakpoint/BlockInfo;->getCurrentOffset()J
    move-result-wide v0
    const-wide/16 v2, 0
    cmp-long v0, v0, v2
    if-gez v0, :L0
    goto :L1
  :L0
  .line 211
    invoke-virtual { p0 }, Lcom/liulishuo/okdownload/core/breakpoint/BlockInfo;->getCurrentOffset()J
    move-result-wide v0
    invoke-virtual { p0 }, Lcom/liulishuo/okdownload/core/breakpoint/BlockInfo;->getContentLength()J
    move-result-wide v2
    cmp-long v0, v0, v2
    if-lez v0, :L2
  :L1
  .line 216
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "block is dirty so have to reset: "
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    const-string v1, "resetBlockIfDirty"
    invoke-static { v1, v0 }, Lcom/liulishuo/okdownload/core/Util;->w(Ljava/lang/String;Ljava/lang/String;)V
  .line 217
    invoke-virtual { p0 }, Lcom/liulishuo/okdownload/core/breakpoint/BlockInfo;->resetBlock()V
  :L2
    return-void
.end method

.method public static setLogger(Lcom/liulishuo/okdownload/core/Util$Logger;)V
  .registers 1
  .line 123
    sput-object p0, Lcom/liulishuo/okdownload/core/Util;->logger:Lcom/liulishuo/okdownload/core/Util$Logger;
    return-void
.end method

.method public static threadFactory(Ljava/lang/String;Z)Ljava/util/concurrent/ThreadFactory;
  .registers 3
  .line 172
    new-instance v0, Lcom/liulishuo/okdownload/core/Util$1;
    invoke-direct { v0, p0, p1 }, Lcom/liulishuo/okdownload/core/Util$1;-><init>(Ljava/lang/String;Z)V
    return-object v0
.end method

.method public static w(Ljava/lang/String;Ljava/lang/String;)V
  .registers 3
  .line 140
    sget-object v0, Lcom/liulishuo/okdownload/core/Util;->logger:Lcom/liulishuo/okdownload/core/Util$Logger;
    if-eqz v0, :L0
  .line 141
    invoke-interface { v0, p0, p1 }, Lcom/liulishuo/okdownload/core/Util$Logger;->w(Ljava/lang/String;Ljava/lang/String;)V
    return-void
  :L0
  .line 145
    invoke-static { p0, p1 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    return-void
.end method
