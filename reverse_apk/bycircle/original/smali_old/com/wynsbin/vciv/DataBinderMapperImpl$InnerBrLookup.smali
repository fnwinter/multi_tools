.class Lcom/wynsbin/vciv/DataBinderMapperImpl$InnerBrLookup;
.super Ljava/lang/Object;
.source "DataBinderMapperImpl.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/wynsbin/vciv/DataBinderMapperImpl;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 10
  name = "InnerBrLookup"
.end annotation

.field final static sKeys:Landroid/util/SparseArray;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Landroid/util/SparseArray<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
.end field

.method static constructor <clinit>()V
  .registers 3
  .line 76
    new-instance v0, Landroid/util/SparseArray;
    const/4 v1, 2
    invoke-direct { v0, v1 }, Landroid/util/SparseArray;-><init>(I)V
    sput-object v0, Lcom/wynsbin/vciv/DataBinderMapperImpl$InnerBrLookup;->sKeys:Landroid/util/SparseArray;
    const/4 v1, 0
  .line 79
    const-string v2, "_all"
    invoke-virtual { v0, v1, v2 }, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V
    return-void
.end method

.method private constructor <init>()V
  .registers 1
  .line 75
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method
