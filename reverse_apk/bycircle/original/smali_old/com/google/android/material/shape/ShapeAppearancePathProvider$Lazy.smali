.class Lcom/google/android/material/shape/ShapeAppearancePathProvider$Lazy;
.super Ljava/lang/Object;
.source "ShapeAppearancePathProvider.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/android/material/shape/ShapeAppearancePathProvider;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 10
  name = "Lazy"
.end annotation

.field final static INSTANCE:Lcom/google/android/material/shape/ShapeAppearancePathProvider;

.method static constructor <clinit>()V
  .registers 1
  .line 42
    new-instance v0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;
    invoke-direct { v0 }, Lcom/google/android/material/shape/ShapeAppearancePathProvider;-><init>()V
    sput-object v0, Lcom/google/android/material/shape/ShapeAppearancePathProvider$Lazy;->INSTANCE:Lcom/google/android/material/shape/ShapeAppearancePathProvider;
    return-void
.end method

.method private constructor <init>()V
  .registers 1
  .line 41
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method
