package com.google.android.material.color.utilities;

public final class DislikeAnalyzer {
  private DislikeAnalyzer() {
    throw new UnsupportedOperationException();
  }
  
  public static Hct fixIfDisliked(Hct paramHct) {
    Hct hct = paramHct;
    if (isDisliked(paramHct))
      hct = Hct.from(paramHct.getHue(), paramHct.getChroma(), 70.0D); 
    return hct;
  }
  
  public static boolean isDisliked(Hct paramHct) {
    boolean bool1;
    boolean bool2;
    boolean bool3;
    double d = Math.round(paramHct.getHue());
    boolean bool4 = true;
    if (d >= 90.0D && Math.round(paramHct.getHue()) <= 111.0D) {
      bool1 = true;
    } else {
      bool1 = false;
    } 
    if (Math.round(paramHct.getChroma()) > 16.0D) {
      bool2 = true;
    } else {
      bool2 = false;
    } 
    if (Math.round(paramHct.getTone()) < 65.0D) {
      bool3 = true;
    } else {
      bool3 = false;
    } 
    if (!bool1 || !bool2 || !bool3)
      bool4 = false; 
    return bool4;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\colo\\utilities\DislikeAnalyzer.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */