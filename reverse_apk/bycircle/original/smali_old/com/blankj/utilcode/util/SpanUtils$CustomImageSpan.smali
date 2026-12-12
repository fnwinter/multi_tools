.class Lcom/blankj/utilcode/util/SpanUtils$CustomImageSpan;
.super Lcom/blankj/utilcode/util/SpanUtils$CustomDynamicDrawableSpan;
.source "SpanUtils.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/blankj/utilcode/util/SpanUtils;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 8
  name = "CustomImageSpan"
.end annotation

.field private mContentUri:Landroid/net/Uri;

.field private mDrawable:Landroid/graphics/drawable/Drawable;

.field private mResourceId:I

.method private constructor <init>(II)V
  .registers 4
    const/4 v0, 0
  .line 1290
    invoke-direct { p0, p2, v0 }, Lcom/blankj/utilcode/util/SpanUtils$CustomDynamicDrawableSpan;-><init>(ILcom/blankj/utilcode/util/SpanUtils$1;)V
  .line 1291
    iput p1, p0, Lcom/blankj/utilcode/util/SpanUtils$CustomImageSpan;->mResourceId:I
    return-void
.end method

.method synthetic constructor <init>(IILcom/blankj/utilcode/util/SpanUtils$1;)V
  .registers 4
  .line 1263
    invoke-direct { p0, p1, p2 }, Lcom/blankj/utilcode/util/SpanUtils$CustomImageSpan;-><init>(II)V
    return-void
.end method

.method private constructor <init>(Landroid/graphics/Bitmap;I)V
  .registers 5
    const/4 v0, 0
  .line 1269
    invoke-direct { p0, p2, v0 }, Lcom/blankj/utilcode/util/SpanUtils$CustomDynamicDrawableSpan;-><init>(ILcom/blankj/utilcode/util/SpanUtils$1;)V
  .line 1270
    new-instance p2, Landroid/graphics/drawable/BitmapDrawable;
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/app/Application;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-direct { p2, v0, p1 }, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V
    iput-object p2, p0, Lcom/blankj/utilcode/util/SpanUtils$CustomImageSpan;->mDrawable:Landroid/graphics/drawable/Drawable;
  .line 1272
    invoke-virtual { p2 }, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I
    move-result p1
    iget-object v0, p0, Lcom/blankj/utilcode/util/SpanUtils$CustomImageSpan;->mDrawable:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v0 }, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I
    move-result v0
    const/4 v1, 0
  .line 1271
    invoke-virtual { p2, v1, v1, p1, v0 }, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V
    return-void
.end method

.method synthetic constructor <init>(Landroid/graphics/Bitmap;ILcom/blankj/utilcode/util/SpanUtils$1;)V
  .registers 4
  .line 1263
    invoke-direct { p0, p1, p2 }, Lcom/blankj/utilcode/util/SpanUtils$CustomImageSpan;-><init>(Landroid/graphics/Bitmap;I)V
    return-void
.end method

.method private constructor <init>(Landroid/graphics/drawable/Drawable;I)V
  .registers 5
    const/4 v0, 0
  .line 1277
    invoke-direct { p0, p2, v0 }, Lcom/blankj/utilcode/util/SpanUtils$CustomDynamicDrawableSpan;-><init>(ILcom/blankj/utilcode/util/SpanUtils$1;)V
  .line 1278
    iput-object p1, p0, Lcom/blankj/utilcode/util/SpanUtils$CustomImageSpan;->mDrawable:Landroid/graphics/drawable/Drawable;
  .line 1280
    invoke-virtual { p1 }, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I
    move-result p2
    iget-object v0, p0, Lcom/blankj/utilcode/util/SpanUtils$CustomImageSpan;->mDrawable:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v0 }, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I
    move-result v0
    const/4 v1, 0
  .line 1279
    invoke-virtual { p1, v1, v1, p2, v0 }, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V
    return-void
.end method

.method synthetic constructor <init>(Landroid/graphics/drawable/Drawable;ILcom/blankj/utilcode/util/SpanUtils$1;)V
  .registers 4
  .line 1263
    invoke-direct { p0, p1, p2 }, Lcom/blankj/utilcode/util/SpanUtils$CustomImageSpan;-><init>(Landroid/graphics/drawable/Drawable;I)V
    return-void
.end method

.method private constructor <init>(Landroid/net/Uri;I)V
  .registers 4
    const/4 v0, 0
  .line 1285
    invoke-direct { p0, p2, v0 }, Lcom/blankj/utilcode/util/SpanUtils$CustomDynamicDrawableSpan;-><init>(ILcom/blankj/utilcode/util/SpanUtils$1;)V
  .line 1286
    iput-object p1, p0, Lcom/blankj/utilcode/util/SpanUtils$CustomImageSpan;->mContentUri:Landroid/net/Uri;
    return-void
.end method

.method synthetic constructor <init>(Landroid/net/Uri;ILcom/blankj/utilcode/util/SpanUtils$1;)V
  .registers 4
  .line 1263
    invoke-direct { p0, p1, p2 }, Lcom/blankj/utilcode/util/SpanUtils$CustomImageSpan;-><init>(Landroid/net/Uri;I)V
    return-void
.end method

.method public getDrawable()Landroid/graphics/drawable/Drawable;
  .catch Ljava/lang/Exception; { :L1 .. :L2 } :L5
  .catch Ljava/lang/Exception; { :L2 .. :L3 } :L4
  .catch Ljava/lang/Exception; { :L7 .. :L8 } :L10
  .catch Ljava/lang/Exception; { :L8 .. :L9 } :L11
  .registers 8
  .line 1297
    iget-object v0, p0, Lcom/blankj/utilcode/util/SpanUtils$CustomImageSpan;->mDrawable:Landroid/graphics/drawable/Drawable;
    if-eqz v0, :L0
    goto/16 :L12
  :L0
  .line 1299
    iget-object v0, p0, Lcom/blankj/utilcode/util/SpanUtils$CustomImageSpan;->mContentUri:Landroid/net/Uri;
    const-string v1, "sms"
    const/4 v2, 0
    const/4 v3, 0
    if-eqz v0, :L7
  :L1
  .line 1303
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/app/Application;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v0
    iget-object v4, p0, Lcom/blankj/utilcode/util/SpanUtils$CustomImageSpan;->mContentUri:Landroid/net/Uri;
    invoke-virtual { v0, v4 }, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;
    move-result-object v0
  .line 1304
    invoke-static { v0 }, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;
    move-result-object v4
  .line 1305
    new-instance v5, Landroid/graphics/drawable/BitmapDrawable;
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v6
    invoke-virtual { v6 }, Landroid/app/Application;->getResources()Landroid/content/res/Resources;
    move-result-object v6
    invoke-direct { v5, v6, v4 }, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V
  :L2
  .line 1307
    invoke-virtual { v5 }, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I
    move-result v3
    invoke-virtual { v5 }, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I
    move-result v4
  .line 1306
    invoke-virtual { v5, v2, v2, v3, v4 }, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V
    if-eqz v0, :L3
  .line 1310
    invoke-virtual { v0 }, Ljava/io/InputStream;->close()V
  :L3
    move-object v0, v5
    goto :L12
  :L4
    move-exception v0
    move-object v3, v5
    goto :L6
  :L5
    move-exception v0
  :L6
  .line 1313
    new-instance v2, Ljava/lang/StringBuilder;
    const-string v4, "Failed to loaded content "
    invoke-direct { v2, v4 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-object v4, p0, Lcom/blankj/utilcode/util/SpanUtils$CustomImageSpan;->mContentUri:Landroid/net/Uri;
    invoke-virtual { v2, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-static { v1, v2, v0 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    move-object v0, v3
    goto :L12
  :L7
  .line 1317
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v0
    iget v4, p0, Lcom/blankj/utilcode/util/SpanUtils$CustomImageSpan;->mResourceId:I
    invoke-static { v0, v4 }, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;
    move-result-object v0
  :L8
  .line 1319
    invoke-virtual { v0 }, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I
    move-result v3
    invoke-virtual { v0 }, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I
    move-result v4
  .line 1318
    invoke-virtual { v0, v2, v2, v3, v4 }, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V
  :L9
    goto :L12
  :L10
    move-object v0, v3
  :L11
  .line 1322
    new-instance v2, Ljava/lang/StringBuilder;
    const-string v3, "Unable to find resource: "
    invoke-direct { v2, v3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget v3, p0, Lcom/blankj/utilcode/util/SpanUtils$CustomImageSpan;->mResourceId:I
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-static { v1, v2 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
  :L12
    return-object v0
.end method
