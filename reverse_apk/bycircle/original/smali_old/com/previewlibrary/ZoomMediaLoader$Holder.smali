.class Lcom/previewlibrary/ZoomMediaLoader$Holder;
.super Ljava/lang/Object;
.source "ZoomMediaLoader.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/previewlibrary/ZoomMediaLoader;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 10
  name = "Holder"
.end annotation

.field static holder:Lcom/previewlibrary/ZoomMediaLoader;

.method static constructor <clinit>()V
  .registers 2
  .line 22
    new-instance v0, Lcom/previewlibrary/ZoomMediaLoader;
    const/4 v1, 0
    invoke-direct { v0, v1 }, Lcom/previewlibrary/ZoomMediaLoader;-><init>(Lcom/previewlibrary/ZoomMediaLoader$1;)V
    sput-object v0, Lcom/previewlibrary/ZoomMediaLoader$Holder;->holder:Lcom/previewlibrary/ZoomMediaLoader;
    return-void
.end method

.method private constructor <init>()V
  .registers 1
  .line 21
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method
