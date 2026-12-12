package com.kongzue.dialogx.interfaces;

import android.content.Context;

public abstract class DialogXStyle {
  public static final int BUTTON_CANCEL = 2;
  
  public static final int BUTTON_OK = 1;
  
  public static final int BUTTON_OTHER = 3;
  
  public static final int SPACE = 4;
  
  public static final int SPLIT = 5;
  
  public static final int styleVer = 5;
  
  public int enterAnimResId() {
    return 0;
  }
  
  public int exitAnimResId() {
    return 0;
  }
  
  public int[] horizontalButtonOrder() {
    return new int[] { 3, 2, 1 };
  }
  
  public int layout(boolean paramBoolean) {
    return 0;
  }
  
  public BlurBackgroundSetting messageDialogBlurSettings() {
    return null;
  }
  
  public BottomDialogRes overrideBottomDialogRes() {
    return null;
  }
  
  public HorizontalButtonRes overrideHorizontalButtonRes() {
    return null;
  }
  
  public VerticalButtonRes overrideVerticalButtonRes() {
    return null;
  }
  
  public WaitTipRes overrideWaitTipRes() {
    return null;
  }
  
  public PopMenuSettings popMenuSettings() {
    return null;
  }
  
  public PopNotificationSettings popNotificationSettings() {
    return null;
  }
  
  public PopTipSettings popTipSettings() {
    return null;
  }
  
  public int splitColorRes(boolean paramBoolean) {
    return 436207616;
  }
  
  public int splitWidthPx() {
    return 1;
  }
  
  public int[] verticalButtonOrder() {
    return new int[] { 3, 5, 2, 1 };
  }
  
  public abstract class BlurBackgroundSetting {
    final DialogXStyle this$0;
    
    public boolean blurBackground() {
      return false;
    }
    
    public int blurBackgroundRoundRadiusPx() {
      return 0;
    }
    
    public int blurForwardColorRes(boolean param1Boolean) {
      return 0;
    }
  }
  
  public abstract class BottomDialogRes {
    final DialogXStyle this$0;
    
    public float overrideBottomDialogMaxHeight() {
      return 0.0F;
    }
    
    public int overrideDialogLayout(boolean param1Boolean) {
      return 0;
    }
    
    public int overrideMenuDividerDrawableRes(boolean param1Boolean) {
      return 0;
    }
    
    public int overrideMenuDividerHeight(boolean param1Boolean) {
      return 0;
    }
    
    public int overrideMenuItemLayout(boolean param1Boolean1, int param1Int1, int param1Int2, boolean param1Boolean2) {
      return 0;
    }
    
    public int overrideMenuTextColor(boolean param1Boolean) {
      return 0;
    }
    
    public int overrideMultiSelectionImage(boolean param1Boolean1, boolean param1Boolean2) {
      return 0;
    }
    
    public int overrideSelectionImage(boolean param1Boolean1, boolean param1Boolean2) {
      return 0;
    }
    
    public int overrideSelectionMenuBackgroundColor(boolean param1Boolean) {
      return 0;
    }
    
    public boolean selectionImageTint(boolean param1Boolean) {
      return false;
    }
    
    public boolean touchSlide() {
      return false;
    }
  }
  
  public abstract class HorizontalButtonRes {
    final DialogXStyle this$0;
    
    public int overrideHorizontalCancelButtonBackgroundRes(int param1Int, boolean param1Boolean) {
      return 0;
    }
    
    public int overrideHorizontalOkButtonBackgroundRes(int param1Int, boolean param1Boolean) {
      return 0;
    }
    
    public int overrideHorizontalOtherButtonBackgroundRes(int param1Int, boolean param1Boolean) {
      return 0;
    }
  }
  
  public abstract class PopMenuSettings {
    final DialogXStyle this$0;
    
    public int backgroundMaskColorRes() {
      return 0;
    }
    
    public DialogXStyle.BlurBackgroundSetting blurBackgroundSettings() {
      return null;
    }
    
    public int layout(boolean param1Boolean) {
      return 0;
    }
    
    public int overrideMenuDividerDrawableRes(boolean param1Boolean) {
      return 0;
    }
    
    public int overrideMenuDividerHeight(boolean param1Boolean) {
      return 0;
    }
    
    public int overrideMenuItemBackgroundRes(boolean param1Boolean1, int param1Int1, int param1Int2, boolean param1Boolean2) {
      return 0;
    }
    
    public int overrideMenuItemLayoutRes(boolean param1Boolean) {
      return 0;
    }
    
    public int overrideMenuTextColor(boolean param1Boolean) {
      return 0;
    }
    
    public int overrideSelectionMenuBackgroundColor(boolean param1Boolean) {
      return 0;
    }
    
    public int paddingVertical() {
      return 0;
    }
    
    public boolean selectionImageTint(boolean param1Boolean) {
      return false;
    }
  }
  
  public static abstract class PopNotificationSettings {
    public ALIGN align() {
      return ALIGN.CENTER;
    }
    
    public DialogXStyle.BlurBackgroundSetting blurBackgroundSettings() {
      return null;
    }
    
    public int defaultIconError() {
      return 0;
    }
    
    public int defaultIconSuccess() {
      return 0;
    }
    
    public int defaultIconWarning() {
      return 0;
    }
    
    public int enterAnimResId(boolean param1Boolean) {
      return 0;
    }
    
    public int exitAnimResId(boolean param1Boolean) {
      return 0;
    }
    
    public int layout(boolean param1Boolean) {
      return 0;
    }
    
    public boolean tintIcon() {
      return true;
    }
    
    public enum ALIGN {
      BOTTOM, BOTTOM_INSIDE, CENTER, TOP, TOP_INSIDE;
      
      private static final ALIGN[] $VALUES;
      
      static {
        ALIGN aLIGN1 = new ALIGN("CENTER", 0);
        CENTER = aLIGN1;
        ALIGN aLIGN2 = new ALIGN("TOP", 1);
        TOP = aLIGN2;
        ALIGN aLIGN3 = new ALIGN("BOTTOM", 2);
        BOTTOM = aLIGN3;
        ALIGN aLIGN5 = new ALIGN("TOP_INSIDE", 3);
        TOP_INSIDE = aLIGN5;
        ALIGN aLIGN4 = new ALIGN("BOTTOM_INSIDE", 4);
        BOTTOM_INSIDE = aLIGN4;
        $VALUES = new ALIGN[] { aLIGN1, aLIGN2, aLIGN3, aLIGN5, aLIGN4 };
      }
    }
  }
  
  public enum ALIGN {
    BOTTOM, BOTTOM_INSIDE, CENTER, TOP, TOP_INSIDE;
    
    private static final ALIGN[] $VALUES;
    
    static {
      ALIGN aLIGN1 = new ALIGN("CENTER", 0);
      CENTER = aLIGN1;
      ALIGN aLIGN2 = new ALIGN("TOP", 1);
      TOP = aLIGN2;
      ALIGN aLIGN3 = new ALIGN("BOTTOM", 2);
      BOTTOM = aLIGN3;
      ALIGN aLIGN5 = new ALIGN("TOP_INSIDE", 3);
      TOP_INSIDE = aLIGN5;
      ALIGN aLIGN4 = new ALIGN("BOTTOM_INSIDE", 4);
      BOTTOM_INSIDE = aLIGN4;
      $VALUES = new ALIGN[] { aLIGN1, aLIGN2, aLIGN3, aLIGN5, aLIGN4 };
    }
  }
  
  public static abstract class PopTipSettings {
    public ALIGN align() {
      return ALIGN.CENTER;
    }
    
    public int defaultIconError() {
      return 0;
    }
    
    public int defaultIconSuccess() {
      return 0;
    }
    
    public int defaultIconWarning() {
      return 0;
    }
    
    public int enterAnimResId(boolean param1Boolean) {
      return 0;
    }
    
    public int exitAnimResId(boolean param1Boolean) {
      return 0;
    }
    
    public int layout(boolean param1Boolean) {
      return 0;
    }
    
    public boolean tintIcon() {
      return true;
    }
    
    public enum ALIGN {
      BOTTOM, BOTTOM_INSIDE, CENTER, TOP, TOP_INSIDE;
      
      private static final ALIGN[] $VALUES;
      
      static {
        ALIGN aLIGN3 = new ALIGN("CENTER", 0);
        CENTER = aLIGN3;
        ALIGN aLIGN4 = new ALIGN("TOP", 1);
        TOP = aLIGN4;
        ALIGN aLIGN1 = new ALIGN("BOTTOM", 2);
        BOTTOM = aLIGN1;
        ALIGN aLIGN5 = new ALIGN("TOP_INSIDE", 3);
        TOP_INSIDE = aLIGN5;
        ALIGN aLIGN2 = new ALIGN("BOTTOM_INSIDE", 4);
        BOTTOM_INSIDE = aLIGN2;
        $VALUES = new ALIGN[] { aLIGN3, aLIGN4, aLIGN1, aLIGN5, aLIGN2 };
      }
    }
  }
  
  public enum ALIGN {
    BOTTOM, BOTTOM_INSIDE, CENTER, TOP, TOP_INSIDE;
    
    private static final ALIGN[] $VALUES;
    
    static {
      ALIGN aLIGN3 = new ALIGN("CENTER", 0);
      CENTER = aLIGN3;
      ALIGN aLIGN4 = new ALIGN("TOP", 1);
      TOP = aLIGN4;
      ALIGN aLIGN1 = new ALIGN("BOTTOM", 2);
      BOTTOM = aLIGN1;
      ALIGN aLIGN5 = new ALIGN("TOP_INSIDE", 3);
      TOP_INSIDE = aLIGN5;
      ALIGN aLIGN2 = new ALIGN("BOTTOM_INSIDE", 4);
      BOTTOM_INSIDE = aLIGN2;
      $VALUES = new ALIGN[] { aLIGN3, aLIGN4, aLIGN1, aLIGN5, aLIGN2 };
    }
  }
  
  public abstract class VerticalButtonRes {
    final DialogXStyle this$0;
    
    public int overrideVerticalCancelButtonBackgroundRes(int param1Int, boolean param1Boolean) {
      return 0;
    }
    
    public int overrideVerticalOkButtonBackgroundRes(int param1Int, boolean param1Boolean) {
      return 0;
    }
    
    public int overrideVerticalOtherButtonBackgroundRes(int param1Int, boolean param1Boolean) {
      return 0;
    }
  }
  
  public abstract class WaitTipRes {
    final DialogXStyle this$0;
    
    public boolean blurBackground() {
      return false;
    }
    
    public int overrideBackgroundColorRes(boolean param1Boolean) {
      return 0;
    }
    
    public int overrideRadiusPx() {
      return 0;
    }
    
    public int overrideTextColorRes(boolean param1Boolean) {
      return 0;
    }
    
    public int overrideWaitLayout(boolean param1Boolean) {
      return 0;
    }
    
    public ProgressViewInterface overrideWaitView(Context param1Context, boolean param1Boolean) {
      return null;
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\kongzue\dialogx\interfaces\DialogXStyle.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */