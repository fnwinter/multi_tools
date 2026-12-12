package com.luck.picture.lib.config;

import android.content.Intent;
import android.net.Uri;

public class Crop {
  public static final String EXTRA_ERROR = "com.yalantis.ucrop.Error";
  
  public static final String EXTRA_OUTPUT_CROP_ASPECT_RATIO = "com.yalantis.ucrop.CropAspectRatio";
  
  public static final String EXTRA_OUTPUT_IMAGE_HEIGHT = "com.yalantis.ucrop.ImageHeight";
  
  public static final String EXTRA_OUTPUT_IMAGE_WIDTH = "com.yalantis.ucrop.ImageWidth";
  
  public static final String EXTRA_OUTPUT_OFFSET_X = "com.yalantis.ucrop.OffsetX";
  
  public static final String EXTRA_OUTPUT_OFFSET_Y = "com.yalantis.ucrop.OffsetY";
  
  private static final String EXTRA_PREFIX = "com.yalantis.ucrop";
  
  public static final int REQUEST_CROP = 69;
  
  public static final int REQUEST_EDIT_CROP = 696;
  
  public static final int RESULT_CROP_ERROR = 96;
  
  public static Throwable getError(Intent paramIntent) {
    return (Throwable)paramIntent.getSerializableExtra("com.yalantis.ucrop.Error");
  }
  
  public static Uri getOutput(Intent paramIntent) {
    Uri uri2 = (Uri)paramIntent.getParcelableExtra("output");
    Uri uri1 = uri2;
    if (uri2 == null)
      uri1 = (Uri)paramIntent.getParcelableExtra("com.yalantis.ucrop.OutputUri"); 
    return uri1;
  }
  
  public static float getOutputCropAspectRatio(Intent paramIntent) {
    return paramIntent.getFloatExtra("com.yalantis.ucrop.CropAspectRatio", 0.0F);
  }
  
  public static String getOutputCustomExtraData(Intent paramIntent) {
    return paramIntent.getStringExtra("customExtraData");
  }
  
  public static int getOutputImageHeight(Intent paramIntent) {
    return paramIntent.getIntExtra("com.yalantis.ucrop.ImageHeight", -1);
  }
  
  public static int getOutputImageOffsetX(Intent paramIntent) {
    return paramIntent.getIntExtra("com.yalantis.ucrop.OffsetX", 0);
  }
  
  public static int getOutputImageOffsetY(Intent paramIntent) {
    return paramIntent.getIntExtra("com.yalantis.ucrop.OffsetY", 0);
  }
  
  public static int getOutputImageWidth(Intent paramIntent) {
    return paramIntent.getIntExtra("com.yalantis.ucrop.ImageWidth", -1);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\lib\config\Crop.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */