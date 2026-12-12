.class public final Lcom/ltwoo/estep/utils/UriToFileConverter;
.super Ljava/lang/Object;
.source "UriToFileConverter.kt"

.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u00002\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0008\u00c6\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0018\u0010\u0004\u001a\u0004\u0018\u00010\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\tJ\u001a\u0010\n\u001a\u0004\u0018\u00010\u000b2\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\tH\u0002J\u001a\u0010\u000c\u001a\u00020\r2\u0008\u0010\u000e\u001a\u0004\u0018\u00010\u000f2\u0006\u0010\u0010\u001a\u00020\u0005H\u0002\u00a8\u0006\u0011"
  }
  d2 = {
    "Lcom/ltwoo/estep/utils/UriToFileConverter;",
    "",
    "<init>",
    "()V",
    "uriToFile",
    "Ljava/io/File;",
    "context",
    "Landroid/content/Context;",
    "uri",
    "Landroid/net/Uri;",
    "getFileName",
    "",
    "copyInputStreamToFile",
    "",
    "inputStream",
    "Ljava/io/InputStream;",
    "file",
    "app_ltwooGoogleRelease"
  }
  k = 1
  mv = {
    2,
    3,
    0
  }
  xi = 48
.end annotation

.field public final static INSTANCE:Lcom/ltwoo/estep/utils/UriToFileConverter;

.method static constructor <clinit>()V
  .registers 1
    new-instance v0, Lcom/ltwoo/estep/utils/UriToFileConverter;
    invoke-direct { v0 }, Lcom/ltwoo/estep/utils/UriToFileConverter;-><init>()V
    sput-object v0, Lcom/ltwoo/estep/utils/UriToFileConverter;->INSTANCE:Lcom/ltwoo/estep/utils/UriToFileConverter;
    return-void
.end method

.method private constructor <init>()V
  .registers 1
  .line 18
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method private final copyInputStreamToFile(Ljava/io/InputStream;Ljava/io/File;)V
  .catchall { :L0 .. :L1 } :L8
  .catchall { :L1 .. :L2 } :L4
  .catchall { :L2 .. :L3 } :L8
  .catchall { :L5 .. :L6 } :L6
  .catchall { :L7 .. :L8 } :L8
  .catchall { :L9 .. :L10 } :L10
  .registers 8
    if-eqz p1, :L11
  .line 41
    check-cast p1, Ljava/io/Closeable;
  :L0
    move-object v0, p1
    check-cast v0, Ljava/io/InputStream;
  .line 42
    new-instance v1, Ljava/io/FileOutputStream;
    invoke-direct { v1, p2 }, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    check-cast v1, Ljava/io/Closeable;
  :L1
    move-object p2, v1
    check-cast p2, Ljava/io/FileOutputStream;
  .line 43
    check-cast p2, Ljava/io/OutputStream;
    const/4 v2, 0
    const/4 v3, 2
    const/4 v4, 0
    invoke-static { v0, p2, v2, v3, v4 }, Lkotlin/io/ByteStreamsKt;->copyTo$default(Ljava/io/InputStream;Ljava/io/OutputStream;IILjava/lang/Object;)J
    move-result-wide v2
  :L2
  .line 42
    invoke-static { v1, v4 }, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
  .line 44
    invoke-static { v2, v3 }, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
  :L3
  .line 41
    invoke-static { p1, v4 }, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    return-void
  :L4
    move-exception p2
  :L5
  .line 42
    throw p2
  :L6
    move-exception v0
  :L7
    invoke-static { v1, p2 }, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    throw v0
  :L8
    move-exception p2
  :L9
  .line 41
    throw p2
  :L10
    move-exception v0
    invoke-static { p1, p2 }, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    throw v0
  :L11
    return-void
.end method

.method private final getFileName(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L3 .. :L4 } :L4
  .registers 9
  .line 33
    invoke-virtual { p1 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v0
    const/4 v4, 0
    const/4 v5, 0
    const/4 v2, 0
    const/4 v3, 0
    move-object v1, p2
    invoke-virtual/range { v0 .. v5 }, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    move-result-object p1
    const/4 p2, 0
    if-eqz p1, :L5
  .line 34
    check-cast p1, Ljava/io/Closeable;
  :L0
    move-object v0, p1
    check-cast v0, Landroid/database/Cursor;
  .line 35
    invoke-interface { v0 }, Landroid/database/Cursor;->moveToFirst()Z
  .line 36
    const-string v1, "_display_name"
    invoke-interface { v0, v1 }, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I
    move-result v1
    invoke-interface { v0, v1 }, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    move-result-object v0
  :L1
  .line 34
    invoke-static { p1, p2 }, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    return-object v0
  :L2
    move-exception v0
    move-object p2, v0
  :L3
    throw p2
  :L4
    move-exception v0
    invoke-static { p1, p2 }, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    throw v0
  :L5
    return-object p2
.end method

.method public final uriToFile(Landroid/content/Context;Landroid/net/Uri;)Ljava/io/File;
  .registers 7
    const-string v0, "context"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string/jumbo v0, "uri"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 20
    invoke-virtual { p2 }, Landroid/net/Uri;->getScheme()Ljava/lang/String;
    move-result-object v0
    const/4 v1, 0
    if-eqz v0, :L5
    invoke-virtual { v0 }, Ljava/lang/String;->hashCode()I
    move-result v2
    const v3, 3143036
    if-eq v2, v3, :L3
    const v3, 951530617
    if-eq v2, v3, :L0
    goto :L5
  :L0
    const-string v2, "content"
    invoke-virtual { v0, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L1
    goto :L5
  :L1
  .line 23
    invoke-direct { p0, p1, p2 }, Lcom/ltwoo/estep/utils/UriToFileConverter;->getFileName(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;
    move-result-object v0
    if-nez v0, :L2
    return-object v1
  :L2
  .line 24
    new-instance v1, Ljava/io/File;
    invoke-virtual { p1 }, Landroid/content/Context;->getCacheDir()Ljava/io/File;
    move-result-object v2
    invoke-direct { v1, v2, v0 }, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
  .line 25
    invoke-virtual { p1 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object p1
    invoke-virtual { p1, p2 }, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;
    move-result-object p1
    invoke-direct { p0, p1, v1 }, Lcom/ltwoo/estep/utils/UriToFileConverter;->copyInputStreamToFile(Ljava/io/InputStream;Ljava/io/File;)V
    return-object v1
  :L3
  .line 20
    const-string p1, "file"
    invoke-virtual { v0, p1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p1
    if-nez p1, :L4
    goto :L5
  :L4
  .line 21
    new-instance p1, Ljava/io/File;
    invoke-virtual { p2 }, Landroid/net/Uri;->getPath()Ljava/lang/String;
    move-result-object p2
    invoke-direct { p1, p2 }, Ljava/io/File;-><init>(Ljava/lang/String;)V
    return-object p1
  :L5
    return-object v1
.end method
