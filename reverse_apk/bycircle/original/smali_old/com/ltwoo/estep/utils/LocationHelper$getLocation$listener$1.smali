.class public final Lcom/ltwoo/estep/utils/LocationHelper$getLocation$listener$1;
.super Ljava/lang/Object;
.implements Landroid/location/LocationListener;
.source "LocationHelper.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/utils/LocationHelper;->getLocation(Landroid/content/Context;Lkotlin/jvm/functions/Function1;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = null
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000-\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016J\u0010\u0010\u0006\u001a\u00020\u00032\u0006\u0010\u0007\u001a\u00020\u0008H\u0016J\u0010\u0010\t\u001a\u00020\u00032\u0006\u0010\u0007\u001a\u00020\u0008H\u0016J$\u0010\n\u001a\u00020\u00032\u0008\u0010\u0007\u001a\u0004\u0018\u00010\u00082\u0006\u0010\u000b\u001a\u00020\u000c2\u0008\u0010\r\u001a\u0004\u0018\u00010\u000eH\u0016\u00a8\u0006\u000f"
  }
  d2 = {
    "com/ltwoo/estep/utils/LocationHelper$getLocation$listener$1",
    "Landroid/location/LocationListener;",
    "onLocationChanged",
    "",
    "location",
    "Landroid/location/Location;",
    "onProviderDisabled",
    "provider",
    "",
    "onProviderEnabled",
    "onStatusChanged",
    "status",
    "",
    "extras",
    "Landroid/os/Bundle;",
    "app_ltwooGoogleRelease"
  }
  k = 1
  mv = {
    2,
    1,
    0
  }
  xi = 48
.end annotation

.field final synthetic $callback:Lkotlin/jvm/functions/Function1;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lkotlin/jvm/functions/Function1<",
      "Landroid/location/Location;",
      "Lkotlin/Unit;",
      ">;"
    }
  .end annotation
.end field

.method constructor <init>(Lkotlin/jvm/functions/Function1;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lkotlin/jvm/functions/Function1<",
      "-",
      "Landroid/location/Location;",
      "Lkotlin/Unit;",
      ">;)V"
    }
  .end annotation
  .registers 2
    iput-object p1, p0, Lcom/ltwoo/estep/utils/LocationHelper$getLocation$listener$1;->$callback:Lkotlin/jvm/functions/Function1;
  .line 45
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onLocationChanged(Landroid/location/Location;)V
  .registers 3
    const-string v0, "location"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 47
    iget-object v0, p0, Lcom/ltwoo/estep/utils/LocationHelper$getLocation$listener$1;->$callback:Lkotlin/jvm/functions/Function1;
    invoke-interface { v0, p1 }, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
  .line 48
    sget-object p1, Lcom/ltwoo/estep/utils/LocationHelper;->INSTANCE:Lcom/ltwoo/estep/utils/LocationHelper;
    invoke-static { p1 }, Lcom/ltwoo/estep/utils/LocationHelper;->access$getLocationManager(Lcom/ltwoo/estep/utils/LocationHelper;)Landroid/location/LocationManager;
    move-result-object p1
    move-object v0, p0
    check-cast v0, Landroid/location/LocationListener;
    invoke-virtual { p1, v0 }, Landroid/location/LocationManager;->removeUpdates(Landroid/location/LocationListener;)V
    return-void
.end method

.method public onProviderDisabled(Ljava/lang/String;)V
  .registers 3
    const-string v0, "provider"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 52
    iget-object p1, p0, Lcom/ltwoo/estep/utils/LocationHelper$getLocation$listener$1;->$callback:Lkotlin/jvm/functions/Function1;
    const/4 v0, 0
    invoke-interface { p1, v0 }, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
  .line 53
    sget-object p1, Lcom/ltwoo/estep/utils/LocationHelper;->INSTANCE:Lcom/ltwoo/estep/utils/LocationHelper;
    invoke-static { p1 }, Lcom/ltwoo/estep/utils/LocationHelper;->access$getLocationManager(Lcom/ltwoo/estep/utils/LocationHelper;)Landroid/location/LocationManager;
    move-result-object p1
    move-object v0, p0
    check-cast v0, Landroid/location/LocationListener;
    invoke-virtual { p1, v0 }, Landroid/location/LocationManager;->removeUpdates(Landroid/location/LocationListener;)V
    return-void
.end method

.method public onProviderEnabled(Ljava/lang/String;)V
  .registers 3
    const-string v0, "provider"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    return-void
.end method

.method public onStatusChanged(Ljava/lang/String;ILandroid/os/Bundle;)V
  .registers 4
    return-void
.end method
