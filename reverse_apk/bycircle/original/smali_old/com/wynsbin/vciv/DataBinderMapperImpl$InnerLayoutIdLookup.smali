.class Lcom/wynsbin/vciv/DataBinderMapperImpl$InnerLayoutIdLookup;
.super Ljava/lang/Object;
.source "DataBinderMapperImpl.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/wynsbin/vciv/DataBinderMapperImpl;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 10
  name = "InnerLayoutIdLookup"
.end annotation

.field final static sKeys:Ljava/util/HashMap;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/HashMap<",
      "Ljava/lang/String;",
      "Ljava/lang/Integer;",
      ">;"
    }
  .end annotation
.end field

.method static constructor <clinit>()V
  .registers 2
  .line 84
    new-instance v0, Ljava/util/HashMap;
    const/4 v1, 0
    invoke-direct { v0, v1 }, Ljava/util/HashMap;-><init>(I)V
    sput-object v0, Lcom/wynsbin/vciv/DataBinderMapperImpl$InnerLayoutIdLookup;->sKeys:Ljava/util/HashMap;
    return-void
.end method

.method private constructor <init>()V
  .registers 1
  .line 83
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method
