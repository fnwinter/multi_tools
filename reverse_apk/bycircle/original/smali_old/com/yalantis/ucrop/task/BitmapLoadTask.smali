.class public Lcom/yalantis/ucrop/task/BitmapLoadTask;
.super Landroid/os/AsyncTask;
.source "BitmapLoadTask.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/yalantis/ucrop/task/BitmapLoadTask$BitmapWorkerResult;
  }
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Landroid/os/AsyncTask<",
    "Ljava/lang/Void;",
    "Ljava/lang/Void;",
    "Lcom/yalantis/ucrop/task/BitmapLoadTask$BitmapWorkerResult;",
    ">;"
  }
.end annotation

.field private final static TAG:Ljava/lang/String; = "BitmapWorkerTask"

.field private final mBitmapLoadCallback:Lcom/yalantis/ucrop/callback/BitmapLoadCallback;

.field private final mContext:Ljava/lang/ref/WeakReference;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/lang/ref/WeakReference<",
      "Landroid/content/Context;",
      ">;"
    }
  .end annotation
.end field

.field private mInputUri:Landroid/net/Uri;

.field private mOutputUri:Landroid/net/Uri;

.field private final mRequiredHeight:I

.field private final mRequiredWidth:I

.method public constructor <init>(Landroid/content/Context;Landroid/net/Uri;Landroid/net/Uri;IILcom/yalantis/ucrop/callback/BitmapLoadCallback;)V
  .registers 8
  .line 68
    invoke-direct { p0 }, Landroid/os/AsyncTask;-><init>()V
  .line 69
    new-instance v0, Ljava/lang/ref/WeakReference;
    invoke-direct { v0, p1 }, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V
    iput-object v0, p0, Lcom/yalantis/ucrop/task/BitmapLoadTask;->mContext:Ljava/lang/ref/WeakReference;
  .line 70
    iput-object p2, p0, Lcom/yalantis/ucrop/task/BitmapLoadTask;->mInputUri:Landroid/net/Uri;
  .line 71
    iput-object p3, p0, Lcom/yalantis/ucrop/task/BitmapLoadTask;->mOutputUri:Landroid/net/Uri;
  .line 72
    iput p4, p0, Lcom/yalantis/ucrop/task/BitmapLoadTask;->mRequiredWidth:I
  .line 73
    iput p5, p0, Lcom/yalantis/ucrop/task/BitmapLoadTask;->mRequiredHeight:I
  .line 74
    iput-object p6, p0, Lcom/yalantis/ucrop/task/BitmapLoadTask;->mBitmapLoadCallback:Lcom/yalantis/ucrop/callback/BitmapLoadCallback;
    return-void
.end method

.method private downloadFile(Landroid/net/Uri;Landroid/net/Uri;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/NullPointerException;,
      Ljava/io/IOException;
    }
  .end annotation
  .catchall { :L0 .. :L1 } :L8
  .catchall { :L1 .. :L2 } :L7
  .catchall { :L2 .. :L3 } :L6
  .catchall { :L5 .. :L6 } :L6
  .registers 7
  .line 173
    const-string v0, "BitmapWorkerTask"
    const-string v1, "downloadFile"
    invoke-static { v0, v1 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    if-eqz p2, :L12
  .line 179
    iget-object v0, p0, Lcom/yalantis/ucrop/task/BitmapLoadTask;->mContext:Ljava/lang/ref/WeakReference;
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/content/Context;
    if-eqz v0, :L11
  .line 184
    sget-object v1, Lcom/yalantis/ucrop/OkHttpClientStore;->INSTANCE:Lcom/yalantis/ucrop/OkHttpClientStore;
    invoke-virtual { v1 }, Lcom/yalantis/ucrop/OkHttpClientStore;->getClient()Lokhttp3/OkHttpClient;
    move-result-object v1
    const/4 v2, 0
  :L0
  .line 190
    new-instance v3, Lokhttp3/Request$Builder;
    invoke-direct { v3 }, Lokhttp3/Request$Builder;-><init>()V
  .line 191
    invoke-virtual { p1 }, Landroid/net/Uri;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { v3, p1 }, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;
    move-result-object p1
  .line 192
    invoke-virtual { p1 }, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;
    move-result-object p1
  .line 193
    invoke-virtual { v1, p1 }, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;
    move-result-object p1
    invoke-interface { p1 }, Lokhttp3/Call;->execute()Lokhttp3/Response;
    move-result-object p1
  :L1
  .line 194
    invoke-virtual { p1 }, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;
    move-result-object v3
    invoke-virtual { v3 }, Lokhttp3/ResponseBody;->source()Lokio/BufferedSource;
    move-result-object v3
  :L2
  .line 196
    invoke-virtual { v0 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v0
    invoke-virtual { v0, p2 }, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;)Ljava/io/OutputStream;
    move-result-object p2
    if-eqz p2, :L5
  .line 198
    invoke-static { p2 }, Lokio/Okio;->sink(Ljava/io/OutputStream;)Lokio/Sink;
    move-result-object v2
  .line 199
    invoke-interface { v3, v2 }, Lokio/BufferedSource;->readAll(Lokio/Sink;)J
  :L3
  .line 204
    invoke-static { v3 }, Lcom/yalantis/ucrop/util/BitmapLoadUtils;->close(Ljava/io/Closeable;)V
  .line 205
    invoke-static { v2 }, Lcom/yalantis/ucrop/util/BitmapLoadUtils;->close(Ljava/io/Closeable;)V
    if-eqz p1, :L4
  .line 207
    invoke-virtual { p1 }, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;
    move-result-object p1
    invoke-static { p1 }, Lcom/yalantis/ucrop/util/BitmapLoadUtils;->close(Ljava/io/Closeable;)V
  :L4
  .line 209
    invoke-virtual { v1 }, Lokhttp3/OkHttpClient;->dispatcher()Lokhttp3/Dispatcher;
    move-result-object p1
    invoke-virtual { p1 }, Lokhttp3/Dispatcher;->cancelAll()V
  .line 213
    iget-object p1, p0, Lcom/yalantis/ucrop/task/BitmapLoadTask;->mOutputUri:Landroid/net/Uri;
    iput-object p1, p0, Lcom/yalantis/ucrop/task/BitmapLoadTask;->mInputUri:Landroid/net/Uri;
    return-void
  :L5
  .line 201
    new-instance p2, Ljava/lang/NullPointerException;
    const-string v0, "OutputStream for given output Uri is null"
    invoke-direct { p2, v0 }, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V
    throw p2
  :L6
    move-exception p2
    move-object v0, p1
    move-object p1, v2
    move-object v2, v3
    goto :L9
  :L7
    move-exception p2
    move-object v0, p1
    move-object p1, v2
    goto :L9
  :L8
    move-exception p2
    move-object p1, v2
    move-object v0, p1
  :L9
  .line 204
    invoke-static { v2 }, Lcom/yalantis/ucrop/util/BitmapLoadUtils;->close(Ljava/io/Closeable;)V
  .line 205
    invoke-static { p1 }, Lcom/yalantis/ucrop/util/BitmapLoadUtils;->close(Ljava/io/Closeable;)V
    if-eqz v0, :L10
  .line 207
    invoke-virtual { v0 }, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;
    move-result-object p1
    invoke-static { p1 }, Lcom/yalantis/ucrop/util/BitmapLoadUtils;->close(Ljava/io/Closeable;)V
  :L10
  .line 209
    invoke-virtual { v1 }, Lokhttp3/OkHttpClient;->dispatcher()Lokhttp3/Dispatcher;
    move-result-object p1
    invoke-virtual { p1 }, Lokhttp3/Dispatcher;->cancelAll()V
  .line 213
    iget-object p1, p0, Lcom/yalantis/ucrop/task/BitmapLoadTask;->mOutputUri:Landroid/net/Uri;
    iput-object p1, p0, Lcom/yalantis/ucrop/task/BitmapLoadTask;->mInputUri:Landroid/net/Uri;
  .line 214
    throw p2
  :L11
  .line 181
    new-instance p1, Ljava/lang/NullPointerException;
    const-string p2, "Context is null"
    invoke-direct { p1, p2 }, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V
    throw p1
  :L12
  .line 176
    new-instance p1, Ljava/lang/NullPointerException;
    const-string p2, "Output Uri is null - cannot download image"
    invoke-direct { p1, p2 }, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method private processInputUri()V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/NullPointerException;,
      Ljava/io/IOException;
    }
  .end annotation
  .catch Ljava/lang/NullPointerException; { :L2 .. :L3 } :L5
  .catch Ljava/io/IOException; { :L2 .. :L3 } :L4
  .registers 5
  .line 157
    iget-object v0, p0, Lcom/yalantis/ucrop/task/BitmapLoadTask;->mInputUri:Landroid/net/Uri;
    invoke-virtual { v0 }, Landroid/net/Uri;->getScheme()Ljava/lang/String;
    move-result-object v0
  .line 158
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "Uri scheme: "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    const-string v2, "BitmapWorkerTask"
    invoke-static { v2, v1 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  .line 159
    const-string v1, "http"
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L2
    const-string v1, "https"
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L0
    goto :L2
  :L0
  .line 166
    const-string v1, "file"
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L3
    const-string v1, "content"
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L1
    goto :L3
  :L1
  .line 167
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v3, "Invalid Uri scheme "
    invoke-direct { v1, v3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static { v2, v1 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
  .line 168
    new-instance v1, Ljava/lang/IllegalArgumentException;
    new-instance v2, Ljava/lang/StringBuilder;
    const-string v3, "Invalid Uri scheme"
    invoke-direct { v2, v3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-direct { v1, v0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v1
  :L2
  .line 161
    iget-object v0, p0, Lcom/yalantis/ucrop/task/BitmapLoadTask;->mInputUri:Landroid/net/Uri;
    iget-object v1, p0, Lcom/yalantis/ucrop/task/BitmapLoadTask;->mOutputUri:Landroid/net/Uri;
    invoke-direct { p0, v0, v1 }, Lcom/yalantis/ucrop/task/BitmapLoadTask;->downloadFile(Landroid/net/Uri;Landroid/net/Uri;)V
  :L3
    return-void
  :L4
    move-exception v0
    goto :L6
  :L5
    move-exception v0
  :L6
  .line 163
    const-string v1, "Downloading failed"
    invoke-static { v2, v1, v0 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
  .line 164
    throw v0
.end method

.method protected varargs doInBackground([Ljava/lang/Void;)Lcom/yalantis/ucrop/task/BitmapLoadTask$BitmapWorkerResult;
  .catch Ljava/lang/NullPointerException; { :L1 .. :L2 } :L25
  .catch Ljava/io/IOException; { :L1 .. :L2 } :L24
  .catch Ljava/lang/Exception; { :L3 .. :L4 } :L5
  .catch Ljava/lang/OutOfMemoryError; { :L8 .. :L9 } :L18
  .catch Ljava/io/IOException; { :L8 .. :L9 } :L17
  .catchall { :L9 .. :L10 } :L16
  .catch Ljava/lang/OutOfMemoryError; { :L11 .. :L12 } :L18
  .catch Ljava/io/IOException; { :L11 .. :L12 } :L17
  .catchall { :L14 .. :L15 } :L16
  .catch Ljava/lang/OutOfMemoryError; { :L15 .. :L17 } :L18
  .catch Ljava/io/IOException; { :L15 .. :L17 } :L17
  .registers 15
  .line 81
    const-string p1, "BitmapWorkerTask"
    iget-object v0, p0, Lcom/yalantis/ucrop/task/BitmapLoadTask;->mContext:Ljava/lang/ref/WeakReference;
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/content/Context;
    if-nez v0, :L0
  .line 83
    new-instance p1, Lcom/yalantis/ucrop/task/BitmapLoadTask$BitmapWorkerResult;
    new-instance v0, Ljava/lang/NullPointerException;
    const-string v1, "context is null"
    invoke-direct { v0, v1 }, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V
    invoke-direct { p1, v0 }, Lcom/yalantis/ucrop/task/BitmapLoadTask$BitmapWorkerResult;-><init>(Ljava/lang/Exception;)V
    return-object p1
  :L0
  .line 86
    iget-object v1, p0, Lcom/yalantis/ucrop/task/BitmapLoadTask;->mInputUri:Landroid/net/Uri;
    if-nez v1, :L1
  .line 87
    new-instance p1, Lcom/yalantis/ucrop/task/BitmapLoadTask$BitmapWorkerResult;
    new-instance v0, Ljava/lang/NullPointerException;
    const-string v1, "Input Uri cannot be null"
    invoke-direct { v0, v1 }, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V
    invoke-direct { p1, v0 }, Lcom/yalantis/ucrop/task/BitmapLoadTask$BitmapWorkerResult;-><init>(Ljava/lang/Exception;)V
    return-object p1
  :L1
  .line 91
    invoke-direct { p0 }, Lcom/yalantis/ucrop/task/BitmapLoadTask;->processInputUri()V
  :L2
  .line 96
    new-instance v1, Landroid/graphics/BitmapFactory$Options;
    invoke-direct { v1 }, Landroid/graphics/BitmapFactory$Options;-><init>()V
    const/4 v2, 1
  .line 97
    iput-boolean v2, v1, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z
    const/4 v3, 0
  :L3
  .line 99
    invoke-virtual { v0 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v4
    iget-object v5, p0, Lcom/yalantis/ucrop/task/BitmapLoadTask;->mInputUri:Landroid/net/Uri;
    invoke-virtual { v4, v5 }, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;
    move-result-object v4
  .line 100
    invoke-static { v4, v3, v1 }, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
  .line 101
    iget v4, v1, Landroid/graphics/BitmapFactory$Options;->outWidth:I
    iget v5, v1, Landroid/graphics/BitmapFactory$Options;->outHeight:I
    invoke-static { v4, v5 }, Lcom/yalantis/ucrop/util/BitmapLoadUtils;->computeSize(II)I
    move-result v4
    iput v4, v1, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I
  :L4
    goto :L6
  :L5
    move-exception v4
  .line 103
    invoke-virtual { v4 }, Ljava/lang/Exception;->printStackTrace()V
  :L6
    const/4 v4, 0
  .line 105
    iput-boolean v4, v1, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z
    move-object v5, v3
  :L7
  .line 110
    const-string v6, "Bitmap could not be decoded from the Uri: ["
    const-string v7, "]"
    if-nez v4, :L19
  :L8
  .line 112
    invoke-virtual { v0 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v8
    iget-object v9, p0, Lcom/yalantis/ucrop/task/BitmapLoadTask;->mInputUri:Landroid/net/Uri;
    invoke-virtual { v8, v9 }, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;
    move-result-object v8
  :L9
  .line 114
    invoke-static { v8, v3, v1 }, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
    move-result-object v5
  .line 115
    iget v9, v1, Landroid/graphics/BitmapFactory$Options;->outWidth:I
    const/4 v10, -1
    if-eq v9, v10, :L14
    iget v9, v1, Landroid/graphics/BitmapFactory$Options;->outHeight:I
  :L10
    if-ne v9, v10, :L11
    goto :L14
  :L11
  .line 119
    invoke-static { v8 }, Lcom/yalantis/ucrop/util/BitmapLoadUtils;->close(Ljava/io/Closeable;)V
  .line 121
    invoke-static { v5, v1 }, Lcom/yalantis/ucrop/util/BitmapLoadUtils;->checkSize(Landroid/graphics/Bitmap;Landroid/graphics/BitmapFactory$Options;)Z
    move-result v6
  :L12
    if-eqz v6, :L13
    goto :L7
  :L13
    move v4, v2
    goto :L7
  :L14
  .line 116
    new-instance v9, Lcom/yalantis/ucrop/task/BitmapLoadTask$BitmapWorkerResult;
    new-instance v10, Ljava/lang/IllegalArgumentException;
    new-instance v11, Ljava/lang/StringBuilder;
    invoke-direct { v11 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v12, "Bounds for bitmap could not be retrieved from the Uri: ["
    invoke-virtual { v11, v12 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v11
    iget-object v12, p0, Lcom/yalantis/ucrop/task/BitmapLoadTask;->mInputUri:Landroid/net/Uri;
    invoke-virtual { v11, v12 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v11
    invoke-virtual { v11, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v11
    invoke-virtual { v11 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v11
    invoke-direct { v10, v11 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    invoke-direct { v9, v10 }, Lcom/yalantis/ucrop/task/BitmapLoadTask$BitmapWorkerResult;-><init>(Ljava/lang/Exception;)V
  :L15
  .line 119
    invoke-static { v8 }, Lcom/yalantis/ucrop/util/BitmapLoadUtils;->close(Ljava/io/Closeable;)V
    return-object v9
  :L16
    move-exception v9
    invoke-static { v8 }, Lcom/yalantis/ucrop/util/BitmapLoadUtils;->close(Ljava/io/Closeable;)V
  .line 120
    throw v9
  :L17
    move-exception v0
  .line 127
    const-string v1, "doInBackground: ImageDecoder.createSource: "
    invoke-static { p1, v1, v0 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
  .line 128
    new-instance p1, Lcom/yalantis/ucrop/task/BitmapLoadTask$BitmapWorkerResult;
    new-instance v1, Ljava/lang/IllegalArgumentException;
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2, v6 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-object v3, p0, Lcom/yalantis/ucrop/task/BitmapLoadTask;->mInputUri:Landroid/net/Uri;
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-direct { v1, v2, v0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    invoke-direct { p1, v1 }, Lcom/yalantis/ucrop/task/BitmapLoadTask$BitmapWorkerResult;-><init>(Ljava/lang/Exception;)V
    return-object p1
  :L18
    move-exception v6
  .line 124
    const-string v7, "doInBackground: BitmapFactory.decodeFileDescriptor: "
    invoke-static { p1, v7, v6 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
  .line 125
    iget v6, v1, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I
    mul-int/lit8 v6, v6, 2
    iput v6, v1, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I
    goto/16 :L7
  :L19
    if-nez v5, :L20
  .line 133
    new-instance p1, Lcom/yalantis/ucrop/task/BitmapLoadTask$BitmapWorkerResult;
    new-instance v0, Ljava/lang/IllegalArgumentException;
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1, v6 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-object v2, p0, Lcom/yalantis/ucrop/task/BitmapLoadTask;->mInputUri:Landroid/net/Uri;
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-direct { v0, v1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    invoke-direct { p1, v0 }, Lcom/yalantis/ucrop/task/BitmapLoadTask$BitmapWorkerResult;-><init>(Ljava/lang/Exception;)V
    return-object p1
  :L20
  .line 136
    iget-object p1, p0, Lcom/yalantis/ucrop/task/BitmapLoadTask;->mInputUri:Landroid/net/Uri;
    invoke-static { v0, p1 }, Lcom/yalantis/ucrop/util/BitmapLoadUtils;->getExifOrientation(Landroid/content/Context;Landroid/net/Uri;)I
    move-result p1
  .line 137
    invoke-static { p1 }, Lcom/yalantis/ucrop/util/BitmapLoadUtils;->exifToDegrees(I)I
    move-result v0
  .line 138
    invoke-static { p1 }, Lcom/yalantis/ucrop/util/BitmapLoadUtils;->exifToTranslation(I)I
    move-result v1
  .line 140
    new-instance v3, Lcom/yalantis/ucrop/model/ExifInfo;
    invoke-direct { v3, p1, v0, v1 }, Lcom/yalantis/ucrop/model/ExifInfo;-><init>(III)V
  .line 142
    new-instance p1, Landroid/graphics/Matrix;
    invoke-direct { p1 }, Landroid/graphics/Matrix;-><init>()V
    if-eqz v0, :L21
    int-to-float v0, v0
  .line 144
    invoke-virtual { p1, v0 }, Landroid/graphics/Matrix;->preRotate(F)Z
  :L21
    if-eq v1, v2, :L22
    int-to-float v0, v1
    const/high16 v1, 16256
  .line 147
    invoke-virtual { p1, v0, v1 }, Landroid/graphics/Matrix;->postScale(FF)Z
  :L22
  .line 149
    invoke-virtual { p1 }, Landroid/graphics/Matrix;->isIdentity()Z
    move-result v0
    if-nez v0, :L23
  .line 150
    new-instance v0, Lcom/yalantis/ucrop/task/BitmapLoadTask$BitmapWorkerResult;
    invoke-static { v5, p1 }, Lcom/yalantis/ucrop/util/BitmapLoadUtils;->transformBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;)Landroid/graphics/Bitmap;
    move-result-object p1
    invoke-direct { v0, p1, v3 }, Lcom/yalantis/ucrop/task/BitmapLoadTask$BitmapWorkerResult;-><init>(Landroid/graphics/Bitmap;Lcom/yalantis/ucrop/model/ExifInfo;)V
    return-object v0
  :L23
  .line 153
    new-instance p1, Lcom/yalantis/ucrop/task/BitmapLoadTask$BitmapWorkerResult;
    invoke-direct { p1, v5, v3 }, Lcom/yalantis/ucrop/task/BitmapLoadTask$BitmapWorkerResult;-><init>(Landroid/graphics/Bitmap;Lcom/yalantis/ucrop/model/ExifInfo;)V
    return-object p1
  :L24
    move-exception p1
    goto :L26
  :L25
    move-exception p1
  :L26
  .line 93
    new-instance v0, Lcom/yalantis/ucrop/task/BitmapLoadTask$BitmapWorkerResult;
    invoke-direct { v0, p1 }, Lcom/yalantis/ucrop/task/BitmapLoadTask$BitmapWorkerResult;-><init>(Ljava/lang/Exception;)V
    return-object v0
.end method

.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
  .registers 2
  .line 36
    check-cast p1, [Ljava/lang/Void;
    invoke-virtual { p0, p1 }, Lcom/yalantis/ucrop/task/BitmapLoadTask;->doInBackground([Ljava/lang/Void;)Lcom/yalantis/ucrop/task/BitmapLoadTask$BitmapWorkerResult;
    move-result-object p1
    return-object p1
.end method

.method protected onPostExecute(Lcom/yalantis/ucrop/task/BitmapLoadTask$BitmapWorkerResult;)V
  .registers 6
  .line 219
    iget-object v0, p1, Lcom/yalantis/ucrop/task/BitmapLoadTask$BitmapWorkerResult;->mBitmapWorkerException:Ljava/lang/Exception;
    if-nez v0, :L0
  .line 220
    iget-object v0, p0, Lcom/yalantis/ucrop/task/BitmapLoadTask;->mBitmapLoadCallback:Lcom/yalantis/ucrop/callback/BitmapLoadCallback;
    iget-object v1, p1, Lcom/yalantis/ucrop/task/BitmapLoadTask$BitmapWorkerResult;->mBitmapResult:Landroid/graphics/Bitmap;
    iget-object p1, p1, Lcom/yalantis/ucrop/task/BitmapLoadTask$BitmapWorkerResult;->mExifInfo:Lcom/yalantis/ucrop/model/ExifInfo;
    iget-object v2, p0, Lcom/yalantis/ucrop/task/BitmapLoadTask;->mInputUri:Landroid/net/Uri;
    iget-object v3, p0, Lcom/yalantis/ucrop/task/BitmapLoadTask;->mOutputUri:Landroid/net/Uri;
    invoke-interface { v0, v1, p1, v2, v3 }, Lcom/yalantis/ucrop/callback/BitmapLoadCallback;->onBitmapLoaded(Landroid/graphics/Bitmap;Lcom/yalantis/ucrop/model/ExifInfo;Landroid/net/Uri;Landroid/net/Uri;)V
    goto :L1
  :L0
  .line 222
    iget-object v0, p0, Lcom/yalantis/ucrop/task/BitmapLoadTask;->mBitmapLoadCallback:Lcom/yalantis/ucrop/callback/BitmapLoadCallback;
    iget-object p1, p1, Lcom/yalantis/ucrop/task/BitmapLoadTask$BitmapWorkerResult;->mBitmapWorkerException:Ljava/lang/Exception;
    invoke-interface { v0, p1 }, Lcom/yalantis/ucrop/callback/BitmapLoadCallback;->onFailure(Ljava/lang/Exception;)V
  :L1
    return-void
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
  .registers 2
  .line 36
    check-cast p1, Lcom/yalantis/ucrop/task/BitmapLoadTask$BitmapWorkerResult;
    invoke-virtual { p0, p1 }, Lcom/yalantis/ucrop/task/BitmapLoadTask;->onPostExecute(Lcom/yalantis/ucrop/task/BitmapLoadTask$BitmapWorkerResult;)V
    return-void
.end method
