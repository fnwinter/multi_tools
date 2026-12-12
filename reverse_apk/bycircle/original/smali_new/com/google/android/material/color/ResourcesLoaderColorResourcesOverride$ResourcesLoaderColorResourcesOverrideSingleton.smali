.class Lcom/google/android/material/color/ResourcesLoaderColorResourcesOverride$ResourcesLoaderColorResourcesOverrideSingleton;
.super Ljava/lang/Object;
.source "ResourcesLoaderColorResourcesOverride.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/android/material/color/ResourcesLoaderColorResourcesOverride;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 10
  name = "ResourcesLoaderColorResourcesOverrideSingleton"
.end annotation

.field private final static INSTANCE:Lcom/google/android/material/color/ResourcesLoaderColorResourcesOverride;

.method static constructor <clinit>()V
  .registers 2
  .line 85
    new-instance v0, Lcom/google/android/material/color/ResourcesLoaderColorResourcesOverride;
    const/4 v1, 0
    invoke-direct { v0, v1 }, Lcom/google/android/material/color/ResourcesLoaderColorResourcesOverride;-><init>(Lcom/google/android/material/color/ResourcesLoaderColorResourcesOverride$1;)V
    sput-object v0, Lcom/google/android/material/color/ResourcesLoaderColorResourcesOverride$ResourcesLoaderColorResourcesOverrideSingleton;->INSTANCE:Lcom/google/android/material/color/ResourcesLoaderColorResourcesOverride;
    return-void
.end method

.method private constructor <init>()V
  .registers 1
  .line 84
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method static synthetic access$000()Lcom/google/android/material/color/ResourcesLoaderColorResourcesOverride;
  .registers 1
  .line 84
    sget-object v0, Lcom/google/android/material/color/ResourcesLoaderColorResourcesOverride$ResourcesLoaderColorResourcesOverrideSingleton;->INSTANCE:Lcom/google/android/material/color/ResourcesLoaderColorResourcesOverride;
    return-object v0
.end method
