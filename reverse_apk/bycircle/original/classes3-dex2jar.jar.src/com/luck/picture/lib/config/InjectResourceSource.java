package com.luck.picture.lib.config;

import android.content.Context;

public final class InjectResourceSource {
  public static final int ALBUM_ITEM_LAYOUT_RESOURCE = 6;
  
  public static final int DEFAULT_LAYOUT_RESOURCE = 0;
  
  public static final int MAIN_ITEM_AUDIO_LAYOUT_RESOURCE = 5;
  
  public static final int MAIN_ITEM_IMAGE_LAYOUT_RESOURCE = 3;
  
  public static final int MAIN_ITEM_VIDEO_LAYOUT_RESOURCE = 4;
  
  public static final int MAIN_SELECTOR_LAYOUT_RESOURCE = 1;
  
  public static final int PREVIEW_GALLERY_ITEM_LAYOUT_RESOURCE = 9;
  
  public static final int PREVIEW_ITEM_AUDIO_LAYOUT_RESOURCE = 10;
  
  public static final int PREVIEW_ITEM_IMAGE_LAYOUT_RESOURCE = 7;
  
  public static final int PREVIEW_ITEM_VIDEO_LAYOUT_RESOURCE = 8;
  
  public static final int PREVIEW_LAYOUT_RESOURCE = 2;
  
  public static int getLayoutResource(Context paramContext, int paramInt, SelectorConfig paramSelectorConfig) {
    return (paramSelectorConfig != null && paramSelectorConfig.onLayoutResourceListener != null) ? paramSelectorConfig.onLayoutResourceListener.getLayoutResourceId(paramContext, paramInt) : 0;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\lib\config\InjectResourceSource.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */