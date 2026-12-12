package com.ltwoo.estep.utils;

import android.content.Context;
import android.location.Location;
import android.location.LocationListener;
import android.location.LocationManager;
import android.os.Bundle;
import android.os.Looper;
import androidx.core.app.ActivityCompat;
import kotlin.Lazy;
import kotlin.LazyKt;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.Intrinsics;

@Metadata(d1 = {"\000,\n\002\030\002\n\002\020\000\n\002\b\003\n\002\030\002\n\000\n\002\030\002\n\002\b\005\n\002\020\002\n\002\b\002\n\002\030\002\n\002\030\002\n\000\bÆ\002\030\0002\0020\001B\t\b\002¢\006\004\b\002\020\003J$\020\f\032\0020\r2\006\020\016\032\0020\0052\024\020\017\032\020\022\006\022\004\030\0010\021\022\004\022\0020\r0\020R\016\020\004\032\0020\005X.¢\006\002\n\000R\033\020\006\032\0020\0078BX\002¢\006\f\n\004\b\n\020\013\032\004\b\b\020\t¨\006\022"}, d2 = {"Lcom/ltwoo/estep/utils/LocationHelper;", "", "<init>", "()V", "appContext", "Landroid/content/Context;", "locationManager", "Landroid/location/LocationManager;", "getLocationManager", "()Landroid/location/LocationManager;", "locationManager$delegate", "Lkotlin/Lazy;", "getLocation", "", "context", "callback", "Lkotlin/Function1;", "Landroid/location/Location;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class LocationHelper {
  public static final LocationHelper INSTANCE = new LocationHelper();
  
  private static Context appContext;
  
  private static final Lazy locationManager$delegate = LazyKt.lazy(new LocationHelper$$ExternalSyntheticLambda0());
  
  private final LocationManager getLocationManager() {
    return (LocationManager)locationManager$delegate.getValue();
  }
  
  private static final LocationManager locationManager_delegate$lambda$0() {
    Context context2 = appContext;
    Context context1 = context2;
    if (context2 == null) {
      Intrinsics.throwUninitializedPropertyAccessException("appContext");
      context1 = null;
    } 
    Object object = context1.getSystemService("location");
    Intrinsics.checkNotNull(object, "null cannot be cast to non-null type android.location.LocationManager");
    return (LocationManager)object;
  }
  
  public final void getLocation(Context paramContext, Function1<? super Location, Unit> paramFunction1) {
    Intrinsics.checkNotNullParameter(paramContext, "context");
    Intrinsics.checkNotNullParameter(paramFunction1, "callback");
    Context context = paramContext.getApplicationContext();
    appContext = context;
    if (context == null) {
      paramFunction1.invoke(null);
      return;
    } 
    paramContext = context;
    if (context == null) {
      Intrinsics.throwUninitializedPropertyAccessException("appContext");
      paramContext = null;
    } 
    if (ActivityCompat.checkSelfPermission(paramContext, "android.permission.ACCESS_FINE_LOCATION") != 0) {
      context = appContext;
      paramContext = context;
      if (context == null) {
        Intrinsics.throwUninitializedPropertyAccessException("appContext");
        paramContext = null;
      } 
      if (ActivityCompat.checkSelfPermission(paramContext, "android.permission.ACCESS_COARSE_LOCATION") != 0) {
        paramFunction1.invoke(null);
        return;
      } 
    } 
    Location location = getLocationManager().getLastKnownLocation("gps");
    if (location != null) {
      paramFunction1.invoke(location);
      return;
    } 
    LocationHelper$getLocation$listener$1 locationHelper$getLocation$listener$1 = new LocationHelper$getLocation$listener$1(paramFunction1);
    try {
      String str;
      if (getLocationManager().isProviderEnabled("gps")) {
        str = "gps";
      } else if (getLocationManager().isProviderEnabled("network")) {
        str = "network";
      } else {
        paramFunction1.invoke(null);
        return;
      } 
      getLocationManager().requestLocationUpdates(str, 0L, 0.0F, locationHelper$getLocation$listener$1, Looper.getMainLooper());
    } catch (Exception exception) {
      paramFunction1.invoke(null);
    } 
  }
  
  @Metadata(d1 = {"\000-\n\000\n\002\030\002\n\000\n\002\020\002\n\000\n\002\030\002\n\002\b\002\n\002\020\016\n\002\b\003\n\002\020\b\n\000\n\002\030\002\n\000*\001\000\b\n\030\0002\0020\001J\020\020\002\032\0020\0032\006\020\004\032\0020\005H\026J\020\020\006\032\0020\0032\006\020\007\032\0020\bH\026J\020\020\t\032\0020\0032\006\020\007\032\0020\bH\026J$\020\n\032\0020\0032\b\020\007\032\004\030\0010\b2\006\020\013\032\0020\f2\b\020\r\032\004\030\0010\016H\026¨\006\017"}, d2 = {"com/ltwoo/estep/utils/LocationHelper$getLocation$listener$1", "Landroid/location/LocationListener;", "onLocationChanged", "", "location", "Landroid/location/Location;", "onProviderDisabled", "provider", "", "onProviderEnabled", "onStatusChanged", "status", "", "extras", "Landroid/os/Bundle;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class LocationHelper$getLocation$listener$1 implements LocationListener {
    final Function1<Location, Unit> $callback;
    
    LocationHelper$getLocation$listener$1(Function1<? super Location, Unit> param1Function1) {}
    
    public void onLocationChanged(Location param1Location) {
      Intrinsics.checkNotNullParameter(param1Location, "location");
      this.$callback.invoke(param1Location);
      LocationHelper.INSTANCE.getLocationManager().removeUpdates(this);
    }
    
    public void onProviderDisabled(String param1String) {
      Intrinsics.checkNotNullParameter(param1String, "provider");
      this.$callback.invoke(null);
      LocationHelper.INSTANCE.getLocationManager().removeUpdates(this);
    }
    
    public void onProviderEnabled(String param1String) {
      Intrinsics.checkNotNullParameter(param1String, "provider");
    }
    
    public void onStatusChanged(String param1String, int param1Int, Bundle param1Bundle) {}
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\este\\utils\LocationHelper.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */