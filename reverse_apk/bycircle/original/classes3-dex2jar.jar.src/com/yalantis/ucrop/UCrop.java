package com.yalantis.ucrop;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.graphics.Bitmap;
import android.net.Uri;
import android.os.Bundle;
import android.os.Parcelable;
import androidx.fragment.app.Fragment;
import com.yalantis.ucrop.model.AspectRatio;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Locale;

public class UCrop {
  public static final String EXTRA_ASPECT_RATIO_X = "com.yalantis.ucrop.AspectRatioX";
  
  public static final String EXTRA_ASPECT_RATIO_Y = "com.yalantis.ucrop.AspectRatioY";
  
  public static final String EXTRA_CROP_INPUT_ORIGINAL = "com.yalantis.ucrop.CropInputOriginal";
  
  public static final String EXTRA_CROP_TOTAL_DATA_SOURCE = "com.yalantis.ucrop.CropTotalDataSource";
  
  public static final String EXTRA_ERROR = "com.yalantis.ucrop.Error";
  
  public static final String EXTRA_INPUT_URI = "com.yalantis.ucrop.InputUri";
  
  public static final String EXTRA_MAX_SIZE_X = "com.yalantis.ucrop.MaxSizeX";
  
  public static final String EXTRA_MAX_SIZE_Y = "com.yalantis.ucrop.MaxSizeY";
  
  public static final String EXTRA_OUTPUT_CROP_ASPECT_RATIO = "com.yalantis.ucrop.CropAspectRatio";
  
  public static final String EXTRA_OUTPUT_IMAGE_HEIGHT = "com.yalantis.ucrop.ImageHeight";
  
  public static final String EXTRA_OUTPUT_IMAGE_WIDTH = "com.yalantis.ucrop.ImageWidth";
  
  public static final String EXTRA_OUTPUT_OFFSET_X = "com.yalantis.ucrop.OffsetX";
  
  public static final String EXTRA_OUTPUT_OFFSET_Y = "com.yalantis.ucrop.OffsetY";
  
  public static final String EXTRA_OUTPUT_URI = "com.yalantis.ucrop.OutputUri";
  
  private static final String EXTRA_PREFIX = "com.yalantis.ucrop";
  
  public static final int MIN_SIZE = 10;
  
  public static final int REQUEST_CROP = 69;
  
  public static final int RESULT_ERROR = 96;
  
  private Intent mCropIntent = new Intent();
  
  private Bundle mCropOptionsBundle;
  
  private UCrop(Uri paramUri1, Uri paramUri2) {
    Bundle bundle = new Bundle();
    this.mCropOptionsBundle = bundle;
    bundle.putParcelable("com.yalantis.ucrop.InputUri", (Parcelable)paramUri1);
    this.mCropOptionsBundle.putParcelable("com.yalantis.ucrop.OutputUri", (Parcelable)paramUri2);
  }
  
  private UCrop(Uri paramUri1, Uri paramUri2, ArrayList<String> paramArrayList) {
    Bundle bundle = new Bundle();
    this.mCropOptionsBundle = bundle;
    bundle.putParcelable("com.yalantis.ucrop.InputUri", (Parcelable)paramUri1);
    this.mCropOptionsBundle.putParcelable("com.yalantis.ucrop.OutputUri", (Parcelable)paramUri2);
    this.mCropOptionsBundle.putStringArrayList("com.yalantis.ucrop.CropTotalDataSource", paramArrayList);
  }
  
  public static Throwable getError(Intent paramIntent) {
    return (Throwable)paramIntent.getSerializableExtra("com.yalantis.ucrop.Error");
  }
  
  public static Uri getOutput(Intent paramIntent) {
    return (Uri)paramIntent.getParcelableExtra("com.yalantis.ucrop.OutputUri");
  }
  
  public static float getOutputCropAspectRatio(Intent paramIntent) {
    return paramIntent.getFloatExtra("com.yalantis.ucrop.CropAspectRatio", 0.0F);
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
  
  public static <T> UCrop of(Uri paramUri1, Uri paramUri2) {
    return new UCrop(paramUri1, paramUri2);
  }
  
  public static UCrop of(Uri paramUri1, Uri paramUri2, ArrayList<String> paramArrayList) {
    if (paramArrayList != null && paramArrayList.size() > 0)
      return (paramArrayList.size() == 1) ? new UCrop(paramUri1, paramUri2) : new UCrop(paramUri1, paramUri2, paramArrayList); 
    throw new IllegalArgumentException("Missing required parameters, count cannot be less than 1");
  }
  
  public UCropFragment getFragment() {
    return UCropFragment.newInstance(this.mCropOptionsBundle);
  }
  
  public UCropFragment getFragment(Bundle paramBundle) {
    this.mCropOptionsBundle = paramBundle;
    return getFragment();
  }
  
  public Intent getIntent(Context paramContext) {
    ArrayList arrayList = this.mCropOptionsBundle.getStringArrayList("com.yalantis.ucrop.CropTotalDataSource");
    if (arrayList != null && arrayList.size() > 1) {
      this.mCropIntent.setClass(paramContext, UCropMultipleActivity.class);
    } else {
      this.mCropIntent.setClass(paramContext, UCropActivity.class);
    } 
    this.mCropIntent.putExtras(this.mCropOptionsBundle);
    return this.mCropIntent;
  }
  
  public void setImageEngine(UCropImageEngine paramUCropImageEngine) {
    ArrayList arrayList = this.mCropOptionsBundle.getStringArrayList("com.yalantis.ucrop.CropTotalDataSource");
    boolean bool = this.mCropOptionsBundle.getBoolean("com.yalantis.ucrop.CustomLoaderCropBitmap", false);
    if (((arrayList == null || arrayList.size() <= 1) && !bool) || paramUCropImageEngine != null) {
      UCropDevelopConfig.imageEngine = paramUCropImageEngine;
      return;
    } 
    throw new NullPointerException("Missing ImageEngine,please implement UCrop.setImageEngine");
  }
  
  public void start(Activity paramActivity) {
    start(paramActivity, 69);
  }
  
  public void start(Activity paramActivity, int paramInt) {
    paramActivity.startActivityForResult(getIntent((Context)paramActivity), paramInt);
  }
  
  public void start(Context paramContext, Fragment paramFragment) {
    start(paramContext, paramFragment, 69);
  }
  
  public void start(Context paramContext, Fragment paramFragment, int paramInt) {
    paramFragment.startActivityForResult(getIntent(paramContext), paramInt);
  }
  
  public void startEdit(Context paramContext, Fragment paramFragment, int paramInt) {
    paramFragment.startActivityForResult(getIntent(paramContext), paramInt);
  }
  
  public UCrop useSourceImageAspectRatio() {
    this.mCropOptionsBundle.putFloat("com.yalantis.ucrop.AspectRatioX", 0.0F);
    this.mCropOptionsBundle.putFloat("com.yalantis.ucrop.AspectRatioY", 0.0F);
    return this;
  }
  
  public UCrop withAspectRatio(float paramFloat1, float paramFloat2) {
    this.mCropOptionsBundle.putFloat("com.yalantis.ucrop.AspectRatioX", paramFloat1);
    this.mCropOptionsBundle.putFloat("com.yalantis.ucrop.AspectRatioY", paramFloat2);
    return this;
  }
  
  public UCrop withMaxResultSize(int paramInt1, int paramInt2) {
    int i = paramInt1;
    if (paramInt1 < 10)
      i = 10; 
    paramInt1 = paramInt2;
    if (paramInt2 < 10)
      paramInt1 = 10; 
    this.mCropOptionsBundle.putInt("com.yalantis.ucrop.MaxSizeX", i);
    this.mCropOptionsBundle.putInt("com.yalantis.ucrop.MaxSizeY", paramInt1);
    return this;
  }
  
  public UCrop withOptions(Options paramOptions) {
    this.mCropOptionsBundle.putAll(paramOptions.getOptionBundle());
    return this;
  }
  
  public static class Options {
    public static final String EXTRA_ALLOWED_GESTURES = "com.yalantis.ucrop.AllowedGestures";
    
    public static final String EXTRA_ASPECT_RATIO_OPTIONS = "com.yalantis.ucrop.AspectRatioOptions";
    
    public static final String EXTRA_ASPECT_RATIO_SELECTED_BY_DEFAULT = "com.yalantis.ucrop.AspectRatioSelectedByDefault";
    
    public static final String EXTRA_CIRCLE_DIMMED_LAYER = "com.yalantis.ucrop.CircleDimmedLayer";
    
    public static final String EXTRA_CIRCLE_STROKE_COLOR = "com.yalantis.ucrop.CircleStrokeColor";
    
    public static final String EXTRA_CIRCLE_STROKE_WIDTH_LAYER = "com.yalantis.ucrop.CircleStrokeWidth";
    
    public static final String EXTRA_COMPRESSION_FORMAT_NAME = "com.yalantis.ucrop.CompressionFormatName";
    
    public static final String EXTRA_COMPRESSION_QUALITY = "com.yalantis.ucrop.CompressionQuality";
    
    public static final String EXTRA_CROP_CUSTOM_LOADER_BITMAP = "com.yalantis.ucrop.CustomLoaderCropBitmap";
    
    public static final String EXTRA_CROP_DRAG_CENTER = "com.yalantis.ucrop.DragSmoothToCenter";
    
    public static final String EXTRA_CROP_FORBID_GIF_WEBP = "com.yalantis.ucrop.ForbidCropGifWebp";
    
    public static final String EXTRA_CROP_FORBID_SKIP = "com.yalantis.ucrop.ForbidSkipCrop";
    
    public static final String EXTRA_CROP_FRAME_COLOR = "com.yalantis.ucrop.CropFrameColor";
    
    public static final String EXTRA_CROP_FRAME_STROKE_WIDTH = "com.yalantis.ucrop.CropFrameStrokeWidth";
    
    public static final String EXTRA_CROP_GRID_COLOR = "com.yalantis.ucrop.CropGridColor";
    
    public static final String EXTRA_CROP_GRID_COLUMN_COUNT = "com.yalantis.ucrop.CropGridColumnCount";
    
    public static final String EXTRA_CROP_GRID_ROW_COUNT = "com.yalantis.ucrop.CropGridRowCount";
    
    public static final String EXTRA_CROP_GRID_STROKE_WIDTH = "com.yalantis.ucrop.CropGridStrokeWidth";
    
    public static final String EXTRA_CROP_OUTPUT_DIR = "com.yalantis.ucrop.CropOutputDir";
    
    public static final String EXTRA_CROP_OUTPUT_FILE_NAME = "com.yalantis.ucrop.CropOutputFileName";
    
    public static final String EXTRA_DARK_STATUS_BAR_BLACK = "com.yalantis.ucrop.isDarkStatusBarBlack";
    
    public static final String EXTRA_DIMMED_LAYER_COLOR = "com.yalantis.ucrop.DimmedLayerColor";
    
    public static final String EXTRA_DRAG_IMAGES = "com.yalantis.ucrop.isDragImages";
    
    public static final String EXTRA_FREE_STYLE_CROP = "com.yalantis.ucrop.FreeStyleCrop";
    
    public static final String EXTRA_GALLERY_BAR_BACKGROUND = "com.yalantis.ucrop.GalleryBarBackground";
    
    public static final String EXTRA_HIDE_BOTTOM_CONTROLS = "com.yalantis.ucrop.HideBottomControls";
    
    public static final String EXTRA_IMAGE_TO_CROP_BOUNDS_ANIM_DURATION = "com.yalantis.ucrop.ImageToCropBoundsAnimDuration";
    
    public static final String EXTRA_MAX_BITMAP_SIZE = "com.yalantis.ucrop.MaxBitmapSize";
    
    public static final String EXTRA_MAX_SCALE_MULTIPLIER = "com.yalantis.ucrop.MaxScaleMultiplier";
    
    public static final String EXTRA_MULTIPLE_ASPECT_RATIO = "com.yalantis.ucrop.MultipleAspectRatio";
    
    public static final String EXTRA_SHOW_CROP_FRAME = "com.yalantis.ucrop.ShowCropFrame";
    
    public static final String EXTRA_SHOW_CROP_GRID = "com.yalantis.ucrop.ShowCropGrid";
    
    public static final String EXTRA_SKIP_CROP_MIME_TYPE = "com.yalantis.ucrop.SkipCropMimeType";
    
    public static final String EXTRA_STATUS_BAR_COLOR = "com.yalantis.ucrop.StatusBarColor";
    
    public static final String EXTRA_TOOL_BAR_COLOR = "com.yalantis.ucrop.ToolbarColor";
    
    public static final String EXTRA_UCROP_COLOR_CONTROLS_WIDGET_ACTIVE = "com.yalantis.ucrop.UcropColorControlsWidgetActive";
    
    public static final String EXTRA_UCROP_LOGO_COLOR = "com.yalantis.ucrop.UcropLogoColor";
    
    public static final String EXTRA_UCROP_ROOT_VIEW_BACKGROUND_COLOR = "com.yalantis.ucrop.UcropRootViewBackgroundColor";
    
    public static final String EXTRA_UCROP_TITLE_TEXT_SIZE_TOOLBAR = "com.yalantis.ucrop.UcropToolbarTitleTextSize";
    
    public static final String EXTRA_UCROP_TITLE_TEXT_TOOLBAR = "com.yalantis.ucrop.UcropToolbarTitleText";
    
    public static final String EXTRA_UCROP_WIDGET_CANCEL_DRAWABLE = "com.yalantis.ucrop.UcropToolbarCancelDrawable";
    
    public static final String EXTRA_UCROP_WIDGET_COLOR_TOOLBAR = "com.yalantis.ucrop.UcropToolbarWidgetColor";
    
    public static final String EXTRA_UCROP_WIDGET_CROP_DRAWABLE = "com.yalantis.ucrop.UcropToolbarCropDrawable";
    
    private final Bundle mOptionBundle = new Bundle();
    
    public Bundle getOptionBundle() {
      return this.mOptionBundle;
    }
    
    public void isCropDragSmoothToCenter(boolean param1Boolean) {
      this.mOptionBundle.putBoolean("com.yalantis.ucrop.DragSmoothToCenter", param1Boolean);
    }
    
    public void isDarkStatusBarBlack(boolean param1Boolean) {
      this.mOptionBundle.putBoolean("com.yalantis.ucrop.isDarkStatusBarBlack", param1Boolean);
    }
    
    public void isDragCropImages(boolean param1Boolean) {
      this.mOptionBundle.putBoolean("com.yalantis.ucrop.isDragImages", param1Boolean);
    }
    
    public void isForbidCropGifWebp(boolean param1Boolean) {
      this.mOptionBundle.putBoolean("com.yalantis.ucrop.ForbidCropGifWebp", param1Boolean);
    }
    
    public void isForbidSkipMultipleCrop(boolean param1Boolean) {
      this.mOptionBundle.putBoolean("com.yalantis.ucrop.ForbidSkipCrop", param1Boolean);
    }
    
    public void isUseCustomLoaderBitmap(boolean param1Boolean) {
      this.mOptionBundle.putBoolean("com.yalantis.ucrop.CustomLoaderCropBitmap", param1Boolean);
    }
    
    public void setActiveControlsWidgetColor(int param1Int) {
      this.mOptionBundle.putInt("com.yalantis.ucrop.UcropColorControlsWidgetActive", param1Int);
    }
    
    public void setAllowedGestures(int param1Int1, int param1Int2, int param1Int3) {
      this.mOptionBundle.putIntArray("com.yalantis.ucrop.AllowedGestures", new int[] { param1Int1, param1Int2, param1Int3 });
    }
    
    public void setAspectRatioOptions(int param1Int, AspectRatio... param1VarArgs) {
      if (param1Int < param1VarArgs.length) {
        this.mOptionBundle.putInt("com.yalantis.ucrop.AspectRatioSelectedByDefault", param1Int);
        this.mOptionBundle.putParcelableArrayList("com.yalantis.ucrop.AspectRatioOptions", new ArrayList(Arrays.asList((Object[])param1VarArgs)));
        return;
      } 
      throw new IllegalArgumentException(String.format(Locale.US, "Index [selectedByDefault = %d] (0-based) cannot be higher or equal than aspect ratio options count [count = %d].", new Object[] { Integer.valueOf(param1Int), Integer.valueOf(param1VarArgs.length) }));
    }
    
    public void setCircleDimmedLayer(boolean param1Boolean) {
      this.mOptionBundle.putBoolean("com.yalantis.ucrop.CircleDimmedLayer", param1Boolean);
    }
    
    public void setCircleStrokeColor(int param1Int) {
      this.mOptionBundle.putInt("com.yalantis.ucrop.CircleStrokeColor", param1Int);
    }
    
    public void setCircleStrokeWidth(int param1Int) {
      this.mOptionBundle.putInt("com.yalantis.ucrop.CircleStrokeWidth", param1Int);
    }
    
    public void setCompressionFormat(Bitmap.CompressFormat param1CompressFormat) {
      this.mOptionBundle.putString("com.yalantis.ucrop.CompressionFormatName", param1CompressFormat.name());
    }
    
    public void setCompressionQuality(int param1Int) {
      this.mOptionBundle.putInt("com.yalantis.ucrop.CompressionQuality", param1Int);
    }
    
    public void setCropFrameColor(int param1Int) {
      this.mOptionBundle.putInt("com.yalantis.ucrop.CropFrameColor", param1Int);
    }
    
    public void setCropFrameStrokeWidth(int param1Int) {
      this.mOptionBundle.putInt("com.yalantis.ucrop.CropFrameStrokeWidth", param1Int);
    }
    
    public void setCropGalleryBarBackgroundResources(int param1Int) {
      this.mOptionBundle.putInt("com.yalantis.ucrop.GalleryBarBackground", param1Int);
    }
    
    public void setCropGridColor(int param1Int) {
      this.mOptionBundle.putInt("com.yalantis.ucrop.CropGridColor", param1Int);
    }
    
    public void setCropGridColumnCount(int param1Int) {
      this.mOptionBundle.putInt("com.yalantis.ucrop.CropGridColumnCount", param1Int);
    }
    
    public void setCropGridRowCount(int param1Int) {
      this.mOptionBundle.putInt("com.yalantis.ucrop.CropGridRowCount", param1Int);
    }
    
    public void setCropGridStrokeWidth(int param1Int) {
      this.mOptionBundle.putInt("com.yalantis.ucrop.CropGridStrokeWidth", param1Int);
    }
    
    public void setCropOutputFileName(String param1String) {
      this.mOptionBundle.putString("com.yalantis.ucrop.CropOutputFileName", param1String);
    }
    
    public void setCropOutputPathDir(String param1String) {
      this.mOptionBundle.putString("com.yalantis.ucrop.CropOutputDir", param1String);
    }
    
    public void setDimmedLayerColor(int param1Int) {
      this.mOptionBundle.putInt("com.yalantis.ucrop.DimmedLayerColor", param1Int);
    }
    
    public void setFreeStyleCropEnabled(boolean param1Boolean) {
      this.mOptionBundle.putBoolean("com.yalantis.ucrop.FreeStyleCrop", param1Boolean);
    }
    
    public void setHideBottomControls(boolean param1Boolean) {
      this.mOptionBundle.putBoolean("com.yalantis.ucrop.HideBottomControls", param1Boolean);
    }
    
    public void setImageToCropBoundsAnimDuration(int param1Int) {
      this.mOptionBundle.putInt("com.yalantis.ucrop.ImageToCropBoundsAnimDuration", param1Int);
    }
    
    public void setLogoColor(int param1Int) {
      this.mOptionBundle.putInt("com.yalantis.ucrop.UcropLogoColor", param1Int);
    }
    
    public void setMaxBitmapSize(int param1Int) {
      this.mOptionBundle.putInt("com.yalantis.ucrop.MaxBitmapSize", param1Int);
    }
    
    public void setMaxScaleMultiplier(float param1Float) {
      this.mOptionBundle.putFloat("com.yalantis.ucrop.MaxScaleMultiplier", param1Float);
    }
    
    public void setMultipleCropAspectRatio(AspectRatio... param1VarArgs) {
      float f1 = this.mOptionBundle.getFloat("com.yalantis.ucrop.AspectRatioX", 0.0F);
      float f2 = this.mOptionBundle.getFloat("com.yalantis.ucrop.AspectRatioY", 0.0F);
      if (param1VarArgs.length > 0 && f1 <= 0.0F && f2 <= 0.0F)
        withAspectRatio(param1VarArgs[0].getAspectRatioX(), param1VarArgs[0].getAspectRatioY()); 
      this.mOptionBundle.putParcelableArrayList("com.yalantis.ucrop.MultipleAspectRatio", new ArrayList(Arrays.asList((Object[])param1VarArgs)));
    }
    
    public void setRootViewBackgroundColor(int param1Int) {
      this.mOptionBundle.putInt("com.yalantis.ucrop.UcropRootViewBackgroundColor", param1Int);
    }
    
    public void setShowCropFrame(boolean param1Boolean) {
      this.mOptionBundle.putBoolean("com.yalantis.ucrop.ShowCropFrame", param1Boolean);
    }
    
    public void setShowCropGrid(boolean param1Boolean) {
      this.mOptionBundle.putBoolean("com.yalantis.ucrop.ShowCropGrid", param1Boolean);
    }
    
    public void setSkipCropMimeType(String... param1VarArgs) {
      if (param1VarArgs != null && param1VarArgs.length > 0)
        this.mOptionBundle.putStringArrayList("com.yalantis.ucrop.SkipCropMimeType", new ArrayList(Arrays.asList((Object[])param1VarArgs))); 
    }
    
    public void setStatusBarColor(int param1Int) {
      this.mOptionBundle.putInt("com.yalantis.ucrop.StatusBarColor", param1Int);
    }
    
    public void setToolbarCancelDrawable(int param1Int) {
      this.mOptionBundle.putInt("com.yalantis.ucrop.UcropToolbarCancelDrawable", param1Int);
    }
    
    public void setToolbarColor(int param1Int) {
      this.mOptionBundle.putInt("com.yalantis.ucrop.ToolbarColor", param1Int);
    }
    
    public void setToolbarCropDrawable(int param1Int) {
      this.mOptionBundle.putInt("com.yalantis.ucrop.UcropToolbarCropDrawable", param1Int);
    }
    
    public void setToolbarTitle(String param1String) {
      this.mOptionBundle.putString("com.yalantis.ucrop.UcropToolbarTitleText", param1String);
    }
    
    public void setToolbarTitleSize(int param1Int) {
      if (param1Int > 0)
        this.mOptionBundle.putInt("com.yalantis.ucrop.UcropToolbarTitleTextSize", param1Int); 
    }
    
    public void setToolbarWidgetColor(int param1Int) {
      this.mOptionBundle.putInt("com.yalantis.ucrop.UcropToolbarWidgetColor", param1Int);
    }
    
    public void useSourceImageAspectRatio() {
      this.mOptionBundle.putFloat("com.yalantis.ucrop.AspectRatioX", 0.0F);
      this.mOptionBundle.putFloat("com.yalantis.ucrop.AspectRatioY", 0.0F);
    }
    
    public void withAspectRatio(float param1Float1, float param1Float2) {
      this.mOptionBundle.putFloat("com.yalantis.ucrop.AspectRatioX", param1Float1);
      this.mOptionBundle.putFloat("com.yalantis.ucrop.AspectRatioY", param1Float2);
    }
    
    public void withMaxResultSize(int param1Int1, int param1Int2) {
      this.mOptionBundle.putInt("com.yalantis.ucrop.MaxSizeX", param1Int1);
      this.mOptionBundle.putInt("com.yalantis.ucrop.MaxSizeY", param1Int2);
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\yalanti\\ucrop\UCrop.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */