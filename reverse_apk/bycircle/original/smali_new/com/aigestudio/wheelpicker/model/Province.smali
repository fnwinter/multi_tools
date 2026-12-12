.class public final Lcom/aigestudio/wheelpicker/model/Province;
.super Ljava/lang/Object;
.implements Ljava/io/Serializable;
.source "Province.kt"

.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u000e\n\u0002\u0008\u0005\u0008\u0007\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002R \u0010\u0003\u001a\u0008\u0012\u0004\u0012\u00020\u00050\u0004X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007\"\u0004\u0008\u0008\u0010\tR\u001c\u0010\n\u001a\u0004\u0018\u00010\u000bX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000c\u0010\r\"\u0004\u0008\u000e\u0010\u000f\u00a8\u0006\u0010"
  }
  d2 = {
    "Lcom/aigestudio/wheelpicker/model/Province;",
    "Ljava/io/Serializable;",
    "()V",
    "city",
    "",
    "Lcom/aigestudio/wheelpicker/model/City;",
    "getCity",
    "()Ljava/util/List;",
    "setCity",
    "(Ljava/util/List;)V",
    "name",
    "",
    "getName",
    "()Ljava/lang/String;",
    "setName",
    "(Ljava/lang/String;)V",
    "WheelPicker_release"
  }
  k = 1
  mv = {
    1,
    9,
    0
  }
  xi = 48
.end annotation

.field public final static $stable:I = 8

.field private city:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Lcom/aigestudio/wheelpicker/model/City;",
      ">;"
    }
  .end annotation
.end field

.field private name:Ljava/lang/String;

.method static constructor <clinit>()V
  .registers 0
    return-void
.end method

.method public constructor <init>()V
  .registers 2
  .line 8
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 10
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    check-cast v0, Ljava/util/List;
    iput-object v0, p0, Lcom/aigestudio/wheelpicker/model/Province;->city:Ljava/util/List;
    return-void
.end method

.method public final getCity()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List<",
      "Lcom/aigestudio/wheelpicker/model/City;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 10
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/model/Province;->city:Ljava/util/List;
    return-object v0
.end method

.method public final getName()Ljava/lang/String;
  .registers 2
  .line 9
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/model/Province;->name:Ljava/lang/String;
    return-object v0
.end method

.method public final setCity(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lcom/aigestudio/wheelpicker/model/City;",
      ">;)V"
    }
  .end annotation
  .registers 3
    const-string v0, "<set-?>"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 10
    iput-object p1, p0, Lcom/aigestudio/wheelpicker/model/Province;->city:Ljava/util/List;
    return-void
.end method

.method public final setName(Ljava/lang/String;)V
  .registers 2
  .line 9
    iput-object p1, p0, Lcom/aigestudio/wheelpicker/model/Province;->name:Ljava/lang/String;
    return-void
.end method
