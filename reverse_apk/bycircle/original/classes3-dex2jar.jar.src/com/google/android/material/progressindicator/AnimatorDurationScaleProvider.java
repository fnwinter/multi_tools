package com.google.android.material.progressindicator;

import android.content.ContentResolver;
import android.provider.Settings;

public class AnimatorDurationScaleProvider {
  public float getSystemAnimatorDurationScale(ContentResolver paramContentResolver) {
    return Settings.Global.getFloat(paramContentResolver, "animator_duration_scale", 1.0F);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\progressindicator\AnimatorDurationScaleProvider.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */