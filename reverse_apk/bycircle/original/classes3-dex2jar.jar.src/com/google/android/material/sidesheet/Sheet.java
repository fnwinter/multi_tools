package com.google.android.material.sidesheet;

import com.google.android.material.motion.MaterialBackHandler;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;

interface Sheet<C extends SheetCallback> extends MaterialBackHandler {
  public static final int EDGE_LEFT = 1;
  
  public static final int EDGE_RIGHT = 0;
  
  public static final int STATE_DRAGGING = 1;
  
  public static final int STATE_EXPANDED = 3;
  
  public static final int STATE_HIDDEN = 5;
  
  public static final int STATE_SETTLING = 2;
  
  void addCallback(C paramC);
  
  int getState();
  
  void removeCallback(C paramC);
  
  void setState(int paramInt);
  
  @Retention(RetentionPolicy.SOURCE)
  public static @interface SheetEdge {}
  
  @Retention(RetentionPolicy.SOURCE)
  public static @interface SheetState {}
  
  @Retention(RetentionPolicy.SOURCE)
  public static @interface StableSheetState {}
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\sidesheet\Sheet.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */