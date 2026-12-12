package com.king.camera.scan.manager;

import android.content.Context;
import android.hardware.Sensor;
import android.hardware.SensorEvent;
import android.hardware.SensorEventListener;
import android.hardware.SensorManager;

public class AmbientLightManager implements SensorEventListener {
  protected static final float BRIGHT_LUX = 100.0F;
  
  protected static final float DARK_LUX = 45.0F;
  
  private static final int INTERVAL_DURATION = 150;
  
  private float brightLightLux = 100.0F;
  
  private float darkLightLux = 45.0F;
  
  private boolean isLightSensorEnabled;
  
  private long lastTime;
  
  private final Sensor lightSensor;
  
  private OnLightSensorEventListener mOnLightSensorEventListener;
  
  private final SensorManager sensorManager;
  
  public AmbientLightManager(Context paramContext) {
    SensorManager sensorManager = (SensorManager)paramContext.getSystemService("sensor");
    this.sensorManager = sensorManager;
    this.lightSensor = sensorManager.getDefaultSensor(5);
    this.isLightSensorEnabled = true;
  }
  
  public boolean isLightSensorEnabled() {
    return this.isLightSensorEnabled;
  }
  
  public void onAccuracyChanged(Sensor paramSensor, int paramInt) {}
  
  public void onSensorChanged(SensorEvent paramSensorEvent) {
    if (this.isLightSensorEnabled) {
      long l = System.currentTimeMillis();
      if (l - this.lastTime < 150L)
        return; 
      this.lastTime = l;
      if (this.mOnLightSensorEventListener != null) {
        float f = paramSensorEvent.values[0];
        this.mOnLightSensorEventListener.onSensorChanged(f);
        if (f <= this.darkLightLux) {
          this.mOnLightSensorEventListener.onSensorChanged(true, f);
        } else if (f >= this.brightLightLux) {
          this.mOnLightSensorEventListener.onSensorChanged(false, f);
        } 
      } 
    } 
  }
  
  public void register() {
    SensorManager sensorManager = this.sensorManager;
    if (sensorManager != null) {
      Sensor sensor = this.lightSensor;
      if (sensor != null)
        sensorManager.registerListener(this, sensor, 3); 
    } 
  }
  
  public void setBrightLightLux(float paramFloat) {
    this.brightLightLux = paramFloat;
  }
  
  public void setDarkLightLux(float paramFloat) {
    this.darkLightLux = paramFloat;
  }
  
  public void setLightSensorEnabled(boolean paramBoolean) {
    this.isLightSensorEnabled = paramBoolean;
  }
  
  public void setOnLightSensorEventListener(OnLightSensorEventListener paramOnLightSensorEventListener) {
    this.mOnLightSensorEventListener = paramOnLightSensorEventListener;
  }
  
  public void unregister() {
    SensorManager sensorManager = this.sensorManager;
    if (sensorManager != null && this.lightSensor != null)
      sensorManager.unregisterListener(this); 
  }
  
  public static interface OnLightSensorEventListener {
    default void onSensorChanged(float param1Float) {}
    
    void onSensorChanged(boolean param1Boolean, float param1Float);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\king\camera\scan\manager\AmbientLightManager.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */