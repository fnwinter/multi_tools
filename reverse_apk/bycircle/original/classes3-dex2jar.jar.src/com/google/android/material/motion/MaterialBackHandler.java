package com.google.android.material.motion;

import androidx.activity.BackEventCompat;

public interface MaterialBackHandler {
  void cancelBackProgress();
  
  void handleBackInvoked();
  
  void startBackProgress(BackEventCompat paramBackEventCompat);
  
  void updateBackProgress(BackEventCompat paramBackEventCompat);
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\motion\MaterialBackHandler.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */