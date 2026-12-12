package com.yalantis.ucrop;

import android.animation.TimeInterpolator;
import android.content.Context;
import android.content.Intent;
import android.graphics.Bitmap;
import android.graphics.PorterDuff;
import android.graphics.drawable.Animatable;
import android.graphics.drawable.Drawable;
import android.net.Uri;
import android.os.Bundle;
import android.os.Parcelable;
import android.text.TextUtils;
import android.util.Log;
import android.view.LayoutInflater;
import android.view.Menu;
import android.view.MenuItem;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.view.animation.AccelerateInterpolator;
import android.widget.ImageView;
import android.widget.RelativeLayout;
import android.widget.TextView;
import androidx.appcompat.app.ActionBar;
import androidx.appcompat.app.AppCompatActivity;
import androidx.appcompat.app.AppCompatDelegate;
import androidx.appcompat.content.res.AppCompatResources;
import androidx.appcompat.widget.Toolbar;
import androidx.core.content.ContextCompat;
import androidx.core.graphics.BlendModeColorFilterCompat;
import androidx.core.graphics.BlendModeCompat;
import androidx.transition.AutoTransition;
import androidx.transition.Transition;
import androidx.transition.TransitionManager;
import com.yalantis.ucrop.callback.BitmapCropCallback;
import com.yalantis.ucrop.model.AspectRatio;
import com.yalantis.ucrop.statusbar.ImmersiveManager;
import com.yalantis.ucrop.util.FileUtils;
import com.yalantis.ucrop.util.SelectedStateListDrawable;
import com.yalantis.ucrop.view.GestureCropImageView;
import com.yalantis.ucrop.view.OverlayView;
import com.yalantis.ucrop.view.TransformImageView;
import com.yalantis.ucrop.view.UCropView;
import com.yalantis.ucrop.view.widget.AspectRatioTextView;
import com.yalantis.ucrop.view.widget.HorizontalProgressWheelView;
import java.io.File;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;

public class UCropActivity extends AppCompatActivity {
  public static final int ALL = 3;
  
  private static final long CONTROLS_ANIMATION_DURATION = 50L;
  
  public static final Bitmap.CompressFormat DEFAULT_COMPRESS_FORMAT = Bitmap.CompressFormat.JPEG;
  
  public static final int DEFAULT_COMPRESS_QUALITY = 90;
  
  public static final int NONE = 0;
  
  public static final int ROTATE = 2;
  
  private static final int ROTATE_WIDGET_SENSITIVITY_COEFFICIENT = 42;
  
  public static final int SCALE = 1;
  
  private static final int SCALE_WIDGET_SENSITIVITY_COEFFICIENT = 15000;
  
  private static final int TABS_COUNT = 3;
  
  private static final String TAG = "UCropActivity";
  
  private boolean isForbidCropGifWebp;
  
  private boolean isUseCustomBitmap;
  
  private int mActiveControlsWidgetColor;
  
  private int[] mAllowedGestures = new int[] { 1, 2, 3 };
  
  private View mBlockingView;
  
  private Bitmap.CompressFormat mCompressFormat = DEFAULT_COMPRESS_FORMAT;
  
  private int mCompressQuality = 90;
  
  private Transition mControlsTransition;
  
  private List<ViewGroup> mCropAspectRatioViews = new ArrayList<>();
  
  private GestureCropImageView mGestureCropImageView;
  
  private TransformImageView.TransformImageListener mImageListener = new TransformImageView.TransformImageListener() {
      final UCropActivity this$0;
      
      public void onLoadComplete() {
        UCropActivity.this.mUCropView.animate().alpha(1.0F).setDuration(300L).setInterpolator((TimeInterpolator)new AccelerateInterpolator());
        UCropActivity.this.mBlockingView.setClickable(false);
        if (UCropActivity.this.getIntent().getBooleanExtra("com.yalantis.ucrop.ForbidCropGifWebp", false)) {
          Uri uri = (Uri)UCropActivity.this.getIntent().getParcelableExtra("com.yalantis.ucrop.InputUri");
          String str = FileUtils.getMimeTypeFromMediaContentUri((Context)UCropActivity.this, uri);
          if (FileUtils.isGif(str) || FileUtils.isWebp(str))
            UCropActivity.this.mBlockingView.setClickable(true); 
        } 
        UCropActivity.access$402(UCropActivity.this, false);
        UCropActivity.this.supportInvalidateOptionsMenu();
      }
      
      public void onLoadFailure(Exception param1Exception) {
        UCropActivity.this.setResultError(param1Exception);
        UCropActivity.this.finish();
      }
      
      public void onRotate(float param1Float) {
        UCropActivity.this.setAngleText(param1Float);
      }
      
      public void onScale(float param1Float) {
        UCropActivity.this.setScaleText(param1Float);
      }
    };
  
  private ViewGroup mLayoutAspectRatio;
  
  private ViewGroup mLayoutRotate;
  
  private ViewGroup mLayoutScale;
  
  private int mLogoColor;
  
  private OverlayView mOverlayView;
  
  private int mRootViewBackgroundColor;
  
  private boolean mShowBottomControls;
  
  private boolean mShowLoader = true;
  
  private final View.OnClickListener mStateClickListener = new View.OnClickListener() {
      final UCropActivity this$0;
      
      public void onClick(View param1View) {
        if (!param1View.isSelected())
          UCropActivity.this.setWidgetState(param1View.getId()); 
      }
    };
  
  private int mStatusBarColor;
  
  private TextView mTextViewRotateAngle;
  
  private TextView mTextViewScalePercent;
  
  private int mToolbarCancelDrawable;
  
  private int mToolbarColor;
  
  private int mToolbarCropDrawable;
  
  private String mToolbarTitle;
  
  private int mToolbarTitleSize;
  
  private int mToolbarWidgetColor;
  
  private UCropView mUCropView;
  
  private ViewGroup mWrapperStateAspectRatio;
  
  private ViewGroup mWrapperStateRotate;
  
  private ViewGroup mWrapperStateScale;
  
  static {
    AppCompatDelegate.setCompatVectorFromResourcesEnabled(true);
  }
  
  private void addBlockingView() {
    if (this.mBlockingView == null) {
      this.mBlockingView = new View((Context)this);
      RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams(-1, -1);
      layoutParams.addRule(3, R.id.toolbar);
      this.mBlockingView.setLayoutParams((ViewGroup.LayoutParams)layoutParams);
      this.mBlockingView.setClickable(true);
    } 
    ((RelativeLayout)findViewById(R.id.ucrop_photobox)).addView(this.mBlockingView);
  }
  
  private void changeSelectedTab(int paramInt) {
    TransitionManager.beginDelayedTransition((ViewGroup)findViewById(R.id.ucrop_photobox), this.mControlsTransition);
    View view = this.mWrapperStateScale.findViewById(R.id.text_view_scale);
    int i = R.id.state_scale;
    boolean bool = false;
    if (paramInt == i) {
      i = 0;
    } else {
      i = 8;
    } 
    view.setVisibility(i);
    view = this.mWrapperStateAspectRatio.findViewById(R.id.text_view_crop);
    if (paramInt == R.id.state_aspect_ratio) {
      i = 0;
    } else {
      i = 8;
    } 
    view.setVisibility(i);
    view = this.mWrapperStateRotate.findViewById(R.id.text_view_rotate);
    if (paramInt == R.id.state_rotate) {
      paramInt = bool;
    } else {
      paramInt = 8;
    } 
    view.setVisibility(paramInt);
  }
  
  private void immersive() {
    Intent intent = getIntent();
    boolean bool = intent.getBooleanExtra("com.yalantis.ucrop.isDarkStatusBarBlack", false);
    int i = intent.getIntExtra("com.yalantis.ucrop.StatusBarColor", ContextCompat.getColor((Context)this, R.color.ucrop_color_statusbar));
    this.mStatusBarColor = i;
    ImmersiveManager.immersiveAboveAPI23(this, i, i, bool);
  }
  
  private void initiateRootViews() {
    UCropView uCropView = (UCropView)findViewById(R.id.ucrop);
    this.mUCropView = uCropView;
    this.mGestureCropImageView = uCropView.getCropImageView();
    this.mOverlayView = this.mUCropView.getOverlayView();
    this.mGestureCropImageView.setTransformImageListener(this.mImageListener);
    ((ImageView)findViewById(R.id.image_view_logo)).setColorFilter(this.mLogoColor, PorterDuff.Mode.SRC_ATOP);
    findViewById(R.id.ucrop_frame).setBackgroundColor(this.mRootViewBackgroundColor);
    if (!this.mShowBottomControls) {
      ((RelativeLayout.LayoutParams)findViewById(R.id.ucrop_frame).getLayoutParams()).bottomMargin = 0;
      findViewById(R.id.ucrop_frame).requestLayout();
    } 
  }
  
  private void processOptions(Intent paramIntent) {
    GestureCropImageView<AspectRatio> gestureCropImageView;
    Bitmap.CompressFormat compressFormat;
    String str1 = paramIntent.getStringExtra("com.yalantis.ucrop.CompressionFormatName");
    if (!TextUtils.isEmpty(str1)) {
      Bitmap.CompressFormat compressFormat1 = Bitmap.CompressFormat.valueOf(str1);
    } else {
      str1 = null;
    } 
    String str2 = str1;
    if (str1 == null)
      compressFormat = DEFAULT_COMPRESS_FORMAT; 
    this.mCompressFormat = compressFormat;
    this.mCompressQuality = paramIntent.getIntExtra("com.yalantis.ucrop.CompressionQuality", 90);
    int[] arrayOfInt = paramIntent.getIntArrayExtra("com.yalantis.ucrop.AllowedGestures");
    if (arrayOfInt != null && arrayOfInt.length == 3)
      this.mAllowedGestures = arrayOfInt; 
    this.isUseCustomBitmap = paramIntent.getBooleanExtra("com.yalantis.ucrop.CustomLoaderCropBitmap", false);
    this.mGestureCropImageView.setMaxBitmapSize(paramIntent.getIntExtra("com.yalantis.ucrop.MaxBitmapSize", 0));
    this.mGestureCropImageView.setMaxScaleMultiplier(paramIntent.getFloatExtra("com.yalantis.ucrop.MaxScaleMultiplier", 10.0F));
    this.mGestureCropImageView.setImageToWrapCropBoundsAnimDuration(paramIntent.getIntExtra("com.yalantis.ucrop.ImageToCropBoundsAnimDuration", 500));
    this.mOverlayView.setFreestyleCropEnabled(paramIntent.getBooleanExtra("com.yalantis.ucrop.FreeStyleCrop", false));
    this.mOverlayView.setDragSmoothToCenter(paramIntent.getBooleanExtra("com.yalantis.ucrop.DragSmoothToCenter", false));
    this.mOverlayView.setDimmedColor(paramIntent.getIntExtra("com.yalantis.ucrop.DimmedLayerColor", getResources().getColor(R.color.ucrop_color_default_dimmed)));
    this.mOverlayView.setCircleStrokeColor(paramIntent.getIntExtra("com.yalantis.ucrop.CircleStrokeColor", getResources().getColor(R.color.ucrop_color_default_dimmed)));
    this.mOverlayView.setCircleDimmedLayer(paramIntent.getBooleanExtra("com.yalantis.ucrop.CircleDimmedLayer", false));
    this.mOverlayView.setShowCropFrame(paramIntent.getBooleanExtra("com.yalantis.ucrop.ShowCropFrame", true));
    this.mOverlayView.setCropFrameColor(paramIntent.getIntExtra("com.yalantis.ucrop.CropFrameColor", getResources().getColor(R.color.ucrop_color_default_crop_frame)));
    this.mOverlayView.setCropFrameStrokeWidth(paramIntent.getIntExtra("com.yalantis.ucrop.CropFrameStrokeWidth", getResources().getDimensionPixelSize(R.dimen.ucrop_default_crop_frame_stoke_width)));
    this.mOverlayView.setShowCropGrid(paramIntent.getBooleanExtra("com.yalantis.ucrop.ShowCropGrid", true));
    this.mOverlayView.setCropGridRowCount(paramIntent.getIntExtra("com.yalantis.ucrop.CropGridRowCount", 2));
    this.mOverlayView.setCropGridColumnCount(paramIntent.getIntExtra("com.yalantis.ucrop.CropGridColumnCount", 2));
    this.mOverlayView.setCropGridColor(paramIntent.getIntExtra("com.yalantis.ucrop.CropGridColor", getResources().getColor(R.color.ucrop_color_default_crop_grid)));
    this.mOverlayView.setCropGridStrokeWidth(paramIntent.getIntExtra("com.yalantis.ucrop.CropGridStrokeWidth", getResources().getDimensionPixelSize(R.dimen.ucrop_default_crop_grid_stoke_width)));
    this.mOverlayView.setDimmedStrokeWidth(paramIntent.getIntExtra("com.yalantis.ucrop.CircleStrokeWidth", getResources().getDimensionPixelSize(R.dimen.ucrop_default_crop_grid_stoke_width)));
    float f3 = paramIntent.getFloatExtra("com.yalantis.ucrop.AspectRatioX", -1.0F);
    float f4 = paramIntent.getFloatExtra("com.yalantis.ucrop.AspectRatioY", -1.0F);
    int i = paramIntent.getIntExtra("com.yalantis.ucrop.AspectRatioSelectedByDefault", 0);
    ArrayList arrayList = paramIntent.getParcelableArrayListExtra("com.yalantis.ucrop.AspectRatioOptions");
    float f1 = 0.0F;
    float f2 = 0.0F;
    if (f3 >= 0.0F && f4 >= 0.0F) {
      ViewGroup viewGroup = this.mWrapperStateAspectRatio;
      if (viewGroup != null)
        viewGroup.setVisibility(8); 
      f1 = f3 / f4;
      gestureCropImageView = this.mGestureCropImageView;
      if (Float.isNaN(f1))
        f1 = f2; 
      gestureCropImageView.setTargetAspectRatio(f1);
    } else if (gestureCropImageView != null && i < gestureCropImageView.size()) {
      f2 = ((AspectRatio)gestureCropImageView.get(i)).getAspectRatioX() / ((AspectRatio)gestureCropImageView.get(i)).getAspectRatioY();
      gestureCropImageView = this.mGestureCropImageView;
      if (!Float.isNaN(f2))
        f1 = f2; 
      gestureCropImageView.setTargetAspectRatio(f1);
    } else {
      this.mGestureCropImageView.setTargetAspectRatio(0.0F);
    } 
    i = paramIntent.getIntExtra("com.yalantis.ucrop.MaxSizeX", 0);
    int j = paramIntent.getIntExtra("com.yalantis.ucrop.MaxSizeY", 0);
    if (i > 0 && j > 0) {
      this.mGestureCropImageView.setMaxResultImageSizeX(i);
      this.mGestureCropImageView.setMaxResultImageSizeY(j);
    } 
  }
  
  private void resetRotation() {
    GestureCropImageView gestureCropImageView = this.mGestureCropImageView;
    gestureCropImageView.postRotate(-gestureCropImageView.getCurrentAngle());
    this.mGestureCropImageView.setImageToWrapCropBounds();
  }
  
  private void rotateByAngle(int paramInt) {
    this.mGestureCropImageView.postRotate(paramInt);
    this.mGestureCropImageView.setImageToWrapCropBounds();
  }
  
  private void setAllowedGestures(int paramInt) {
    // Byte code:
    //   0: aload_0
    //   1: getfield mGestureCropImageView : Lcom/yalantis/ucrop/view/GestureCropImageView;
    //   4: astore #5
    //   6: aload_0
    //   7: getfield mAllowedGestures : [I
    //   10: iload_1
    //   11: iaload
    //   12: istore_2
    //   13: iconst_0
    //   14: istore #4
    //   16: iload_2
    //   17: iconst_3
    //   18: if_icmpeq -> 34
    //   21: iload_2
    //   22: iconst_1
    //   23: if_icmpne -> 29
    //   26: goto -> 34
    //   29: iconst_0
    //   30: istore_3
    //   31: goto -> 36
    //   34: iconst_1
    //   35: istore_3
    //   36: aload #5
    //   38: iload_3
    //   39: invokevirtual setScaleEnabled : (Z)V
    //   42: aload_0
    //   43: getfield mGestureCropImageView : Lcom/yalantis/ucrop/view/GestureCropImageView;
    //   46: astore #5
    //   48: aload_0
    //   49: getfield mAllowedGestures : [I
    //   52: iload_1
    //   53: iaload
    //   54: istore_1
    //   55: iload_1
    //   56: iconst_3
    //   57: if_icmpeq -> 68
    //   60: iload #4
    //   62: istore_3
    //   63: iload_1
    //   64: iconst_2
    //   65: if_icmpne -> 70
    //   68: iconst_1
    //   69: istore_3
    //   70: aload #5
    //   72: iload_3
    //   73: invokevirtual setRotateEnabled : (Z)V
    //   76: aload_0
    //   77: getfield mGestureCropImageView : Lcom/yalantis/ucrop/view/GestureCropImageView;
    //   80: aload_0
    //   81: invokevirtual getIntent : ()Landroid/content/Intent;
    //   84: ldc_w 'com.yalantis.ucrop.isDragImages'
    //   87: iconst_1
    //   88: invokevirtual getBooleanExtra : (Ljava/lang/String;Z)Z
    //   91: invokevirtual setGestureEnabled : (Z)V
    //   94: return
  }
  
  private void setAngleText(float paramFloat) {
    TextView textView = this.mTextViewRotateAngle;
    if (textView != null)
      textView.setText(String.format(Locale.getDefault(), "%.1f°", new Object[] { Float.valueOf(paramFloat) })); 
  }
  
  private void setAngleTextColor(int paramInt) {
    TextView textView = this.mTextViewRotateAngle;
    if (textView != null)
      textView.setTextColor(paramInt); 
  }
  
  private void setImageData(Intent paramIntent) {
    Uri uri2 = (Uri)paramIntent.getParcelableExtra("com.yalantis.ucrop.InputUri");
    Uri uri1 = (Uri)paramIntent.getParcelableExtra("com.yalantis.ucrop.OutputUri");
    processOptions(paramIntent);
    if (uri2 != null && uri1 != null) {
      try {
        String str = getIntent().getStringExtra("com.yalantis.ucrop.CropOutputDir");
        Uri uri = uri1;
        if (!TextUtils.isEmpty(str)) {
          uri = uri1;
          if ("file".equalsIgnoreCase(uri1.getScheme())) {
            File file1 = new File();
            this(uri1.getPath());
            File file2 = new File();
            this(str, file1.getName());
            uri = Uri.fromFile(file2);
          } 
        } 
        uri = FileUtils.replaceOutputUri((Context)this, this.isForbidCropGifWebp, uri2, uri);
        this.mGestureCropImageView.setImageUri(uri2, uri, this.isUseCustomBitmap);
      } catch (Exception exception) {
        setResultError(exception);
        finish();
      } 
    } else {
      setResultError(new NullPointerException(getString(R.string.ucrop_error_input_data_is_absent)));
      finish();
    } 
  }
  
  private void setInitialState() {
    if (this.mShowBottomControls) {
      if (this.mWrapperStateAspectRatio.getVisibility() == 0) {
        setWidgetState(R.id.state_aspect_ratio);
      } else {
        setWidgetState(R.id.state_scale);
      } 
    } else {
      setAllowedGestures(0);
    } 
  }
  
  private void setScaleText(float paramFloat) {
    TextView textView = this.mTextViewScalePercent;
    if (textView != null)
      textView.setText(String.format(Locale.getDefault(), "%d%%", new Object[] { Integer.valueOf((int)(paramFloat * 100.0F)) })); 
  }
  
  private void setScaleTextColor(int paramInt) {
    TextView textView = this.mTextViewScalePercent;
    if (textView != null)
      textView.setTextColor(paramInt); 
  }
  
  private void setStatusBarColor(int paramInt) {
    Window window = getWindow();
    if (window != null) {
      window.addFlags(-2147483648);
      window.setStatusBarColor(paramInt);
    } 
  }
  
  private void setWidgetState(int paramInt) {
    boolean bool;
    if (!this.mShowBottomControls)
      return; 
    ViewGroup viewGroup = this.mWrapperStateAspectRatio;
    if (paramInt == R.id.state_aspect_ratio) {
      bool = true;
    } else {
      bool = false;
    } 
    viewGroup.setSelected(bool);
    viewGroup = this.mWrapperStateRotate;
    if (paramInt == R.id.state_rotate) {
      bool = true;
    } else {
      bool = false;
    } 
    viewGroup.setSelected(bool);
    viewGroup = this.mWrapperStateScale;
    if (paramInt == R.id.state_scale) {
      bool = true;
    } else {
      bool = false;
    } 
    viewGroup.setSelected(bool);
    viewGroup = this.mLayoutAspectRatio;
    int i = R.id.state_aspect_ratio;
    byte b = 8;
    if (paramInt == i) {
      i = 0;
    } else {
      i = 8;
    } 
    viewGroup.setVisibility(i);
    viewGroup = this.mLayoutRotate;
    if (paramInt == R.id.state_rotate) {
      i = 0;
    } else {
      i = 8;
    } 
    viewGroup.setVisibility(i);
    viewGroup = this.mLayoutScale;
    i = b;
    if (paramInt == R.id.state_scale)
      i = 0; 
    viewGroup.setVisibility(i);
    changeSelectedTab(paramInt);
    if (paramInt == R.id.state_scale) {
      setAllowedGestures(0);
    } else if (paramInt == R.id.state_rotate) {
      setAllowedGestures(1);
    } else {
      setAllowedGestures(2);
    } 
  }
  
  private void setupAppBar() {
    setStatusBarColor(this.mStatusBarColor);
    Toolbar toolbar = (Toolbar)findViewById(R.id.toolbar);
    toolbar.setBackgroundColor(this.mToolbarColor);
    toolbar.setTitleTextColor(this.mToolbarWidgetColor);
    TextView textView = (TextView)toolbar.findViewById(R.id.toolbar_title);
    textView.setTextColor(this.mToolbarWidgetColor);
    textView.setText(this.mToolbarTitle);
    textView.setTextSize(this.mToolbarTitleSize);
    Drawable drawable = AppCompatResources.getDrawable((Context)this, this.mToolbarCancelDrawable).mutate();
    drawable.setColorFilter(BlendModeColorFilterCompat.createBlendModeColorFilterCompat(this.mToolbarWidgetColor, BlendModeCompat.SRC_ATOP));
    toolbar.setNavigationIcon(drawable);
    setSupportActionBar(toolbar);
    ActionBar actionBar = getSupportActionBar();
    if (actionBar != null)
      actionBar.setDisplayShowTitleEnabled(false); 
  }
  
  private void setupAspectRatioWidget(Intent paramIntent) {
    // Byte code:
    //   0: aload_1
    //   1: ldc_w 'com.yalantis.ucrop.AspectRatioSelectedByDefault'
    //   4: iconst_0
    //   5: invokevirtual getIntExtra : (Ljava/lang/String;I)I
    //   8: istore_2
    //   9: aload_1
    //   10: ldc_w 'com.yalantis.ucrop.AspectRatioOptions'
    //   13: invokevirtual getParcelableArrayListExtra : (Ljava/lang/String;)Ljava/util/ArrayList;
    //   16: astore_3
    //   17: aload_3
    //   18: ifnull -> 30
    //   21: aload_3
    //   22: astore_1
    //   23: aload_3
    //   24: invokevirtual isEmpty : ()Z
    //   27: ifeq -> 134
    //   30: new java/util/ArrayList
    //   33: dup
    //   34: invokespecial <init> : ()V
    //   37: astore_1
    //   38: aload_1
    //   39: new com/yalantis/ucrop/model/AspectRatio
    //   42: dup
    //   43: aconst_null
    //   44: fconst_1
    //   45: fconst_1
    //   46: invokespecial <init> : (Ljava/lang/String;FF)V
    //   49: invokevirtual add : (Ljava/lang/Object;)Z
    //   52: pop
    //   53: aload_1
    //   54: new com/yalantis/ucrop/model/AspectRatio
    //   57: dup
    //   58: aconst_null
    //   59: ldc_w 3.0
    //   62: ldc_w 4.0
    //   65: invokespecial <init> : (Ljava/lang/String;FF)V
    //   68: invokevirtual add : (Ljava/lang/Object;)Z
    //   71: pop
    //   72: aload_1
    //   73: new com/yalantis/ucrop/model/AspectRatio
    //   76: dup
    //   77: aload_0
    //   78: getstatic com/yalantis/ucrop/R$string.ucrop_label_original : I
    //   81: invokevirtual getString : (I)Ljava/lang/String;
    //   84: invokevirtual toUpperCase : ()Ljava/lang/String;
    //   87: fconst_0
    //   88: fconst_0
    //   89: invokespecial <init> : (Ljava/lang/String;FF)V
    //   92: invokevirtual add : (Ljava/lang/Object;)Z
    //   95: pop
    //   96: aload_1
    //   97: new com/yalantis/ucrop/model/AspectRatio
    //   100: dup
    //   101: aconst_null
    //   102: ldc_w 3.0
    //   105: fconst_2
    //   106: invokespecial <init> : (Ljava/lang/String;FF)V
    //   109: invokevirtual add : (Ljava/lang/Object;)Z
    //   112: pop
    //   113: aload_1
    //   114: new com/yalantis/ucrop/model/AspectRatio
    //   117: dup
    //   118: aconst_null
    //   119: ldc_w 16.0
    //   122: ldc_w 9.0
    //   125: invokespecial <init> : (Ljava/lang/String;FF)V
    //   128: invokevirtual add : (Ljava/lang/Object;)Z
    //   131: pop
    //   132: iconst_2
    //   133: istore_2
    //   134: aload_0
    //   135: getstatic com/yalantis/ucrop/R$id.layout_aspect_ratio : I
    //   138: invokevirtual findViewById : (I)Landroid/view/View;
    //   141: checkcast android/widget/LinearLayout
    //   144: astore_3
    //   145: new android/widget/LinearLayout$LayoutParams
    //   148: dup
    //   149: iconst_0
    //   150: iconst_m1
    //   151: invokespecial <init> : (II)V
    //   154: astore #4
    //   156: aload #4
    //   158: fconst_1
    //   159: putfield weight : F
    //   162: aload_1
    //   163: invokevirtual iterator : ()Ljava/util/Iterator;
    //   166: astore #7
    //   168: aload #7
    //   170: invokeinterface hasNext : ()Z
    //   175: ifeq -> 256
    //   178: aload #7
    //   180: invokeinterface next : ()Ljava/lang/Object;
    //   185: checkcast com/yalantis/ucrop/model/AspectRatio
    //   188: astore #5
    //   190: aload_0
    //   191: invokevirtual getLayoutInflater : ()Landroid/view/LayoutInflater;
    //   194: getstatic com/yalantis/ucrop/R$layout.ucrop_aspect_ratio : I
    //   197: aconst_null
    //   198: invokevirtual inflate : (ILandroid/view/ViewGroup;)Landroid/view/View;
    //   201: checkcast android/widget/FrameLayout
    //   204: astore_1
    //   205: aload_1
    //   206: aload #4
    //   208: invokevirtual setLayoutParams : (Landroid/view/ViewGroup$LayoutParams;)V
    //   211: aload_1
    //   212: iconst_0
    //   213: invokevirtual getChildAt : (I)Landroid/view/View;
    //   216: checkcast com/yalantis/ucrop/view/widget/AspectRatioTextView
    //   219: astore #6
    //   221: aload #6
    //   223: aload_0
    //   224: getfield mActiveControlsWidgetColor : I
    //   227: invokevirtual setActiveColor : (I)V
    //   230: aload #6
    //   232: aload #5
    //   234: invokevirtual setAspectRatio : (Lcom/yalantis/ucrop/model/AspectRatio;)V
    //   237: aload_3
    //   238: aload_1
    //   239: invokevirtual addView : (Landroid/view/View;)V
    //   242: aload_0
    //   243: getfield mCropAspectRatioViews : Ljava/util/List;
    //   246: aload_1
    //   247: invokeinterface add : (Ljava/lang/Object;)Z
    //   252: pop
    //   253: goto -> 168
    //   256: aload_0
    //   257: getfield mCropAspectRatioViews : Ljava/util/List;
    //   260: iload_2
    //   261: invokeinterface get : (I)Ljava/lang/Object;
    //   266: checkcast android/view/ViewGroup
    //   269: iconst_1
    //   270: invokevirtual setSelected : (Z)V
    //   273: aload_0
    //   274: getfield mCropAspectRatioViews : Ljava/util/List;
    //   277: invokeinterface iterator : ()Ljava/util/Iterator;
    //   282: astore_1
    //   283: aload_1
    //   284: invokeinterface hasNext : ()Z
    //   289: ifeq -> 315
    //   292: aload_1
    //   293: invokeinterface next : ()Ljava/lang/Object;
    //   298: checkcast android/view/ViewGroup
    //   301: new com/yalantis/ucrop/UCropActivity$2
    //   304: dup
    //   305: aload_0
    //   306: invokespecial <init> : (Lcom/yalantis/ucrop/UCropActivity;)V
    //   309: invokevirtual setOnClickListener : (Landroid/view/View$OnClickListener;)V
    //   312: goto -> 283
    //   315: return
  }
  
  private void setupRotateWidget() {
    this.mTextViewRotateAngle = (TextView)findViewById(R.id.text_view_rotate);
    ((HorizontalProgressWheelView)findViewById(R.id.rotate_scroll_wheel)).setScrollingListener(new HorizontalProgressWheelView.ScrollingListener() {
          final UCropActivity this$0;
          
          public void onScroll(float param1Float1, float param1Float2) {
            UCropActivity.this.mGestureCropImageView.postRotate(param1Float1 / 42.0F);
          }
          
          public void onScrollEnd() {
            UCropActivity.this.mGestureCropImageView.setImageToWrapCropBounds();
          }
          
          public void onScrollStart() {
            UCropActivity.this.mGestureCropImageView.cancelAllAnimations();
          }
        });
    ((HorizontalProgressWheelView)findViewById(R.id.rotate_scroll_wheel)).setMiddleLineColor(this.mActiveControlsWidgetColor);
    findViewById(R.id.wrapper_reset_rotate).setOnClickListener(new View.OnClickListener() {
          final UCropActivity this$0;
          
          public void onClick(View param1View) {
            UCropActivity.this.resetRotation();
          }
        });
    findViewById(R.id.wrapper_rotate_by_angle).setOnClickListener(new View.OnClickListener() {
          final UCropActivity this$0;
          
          public void onClick(View param1View) {
            UCropActivity.this.rotateByAngle(90);
          }
        });
    setAngleTextColor(this.mActiveControlsWidgetColor);
  }
  
  private void setupScaleWidget() {
    this.mTextViewScalePercent = (TextView)findViewById(R.id.text_view_scale);
    ((HorizontalProgressWheelView)findViewById(R.id.scale_scroll_wheel)).setScrollingListener(new HorizontalProgressWheelView.ScrollingListener() {
          final UCropActivity this$0;
          
          public void onScroll(float param1Float1, float param1Float2) {
            if (param1Float1 > 0.0F) {
              UCropActivity.this.mGestureCropImageView.zoomInImage(UCropActivity.this.mGestureCropImageView.getCurrentScale() + param1Float1 * (UCropActivity.this.mGestureCropImageView.getMaxScale() - UCropActivity.this.mGestureCropImageView.getMinScale()) / 15000.0F);
            } else {
              UCropActivity.this.mGestureCropImageView.zoomOutImage(UCropActivity.this.mGestureCropImageView.getCurrentScale() + param1Float1 * (UCropActivity.this.mGestureCropImageView.getMaxScale() - UCropActivity.this.mGestureCropImageView.getMinScale()) / 15000.0F);
            } 
          }
          
          public void onScrollEnd() {
            UCropActivity.this.mGestureCropImageView.setImageToWrapCropBounds();
          }
          
          public void onScrollStart() {
            UCropActivity.this.mGestureCropImageView.cancelAllAnimations();
          }
        });
    ((HorizontalProgressWheelView)findViewById(R.id.scale_scroll_wheel)).setMiddleLineColor(this.mActiveControlsWidgetColor);
    setScaleTextColor(this.mActiveControlsWidgetColor);
  }
  
  private void setupStatesWrapper() {
    ImageView imageView3 = (ImageView)findViewById(R.id.image_view_state_scale);
    ImageView imageView1 = (ImageView)findViewById(R.id.image_view_state_rotate);
    ImageView imageView2 = (ImageView)findViewById(R.id.image_view_state_aspect_ratio);
    imageView3.setImageDrawable((Drawable)new SelectedStateListDrawable(imageView3.getDrawable(), this.mActiveControlsWidgetColor));
    imageView1.setImageDrawable((Drawable)new SelectedStateListDrawable(imageView1.getDrawable(), this.mActiveControlsWidgetColor));
    imageView2.setImageDrawable((Drawable)new SelectedStateListDrawable(imageView2.getDrawable(), this.mActiveControlsWidgetColor));
  }
  
  private void setupViews(Intent paramIntent) {
    this.isForbidCropGifWebp = paramIntent.getBooleanExtra("com.yalantis.ucrop.ForbidCropGifWebp", false);
    this.mStatusBarColor = paramIntent.getIntExtra("com.yalantis.ucrop.StatusBarColor", ContextCompat.getColor((Context)this, R.color.ucrop_color_statusbar));
    this.mToolbarColor = paramIntent.getIntExtra("com.yalantis.ucrop.ToolbarColor", ContextCompat.getColor((Context)this, R.color.ucrop_color_toolbar));
    this.mActiveControlsWidgetColor = paramIntent.getIntExtra("com.yalantis.ucrop.UcropColorControlsWidgetActive", ContextCompat.getColor((Context)this, R.color.ucrop_color_active_controls_color));
    this.mToolbarWidgetColor = paramIntent.getIntExtra("com.yalantis.ucrop.UcropToolbarWidgetColor", ContextCompat.getColor((Context)this, R.color.ucrop_color_toolbar_widget));
    this.mToolbarCancelDrawable = paramIntent.getIntExtra("com.yalantis.ucrop.UcropToolbarCancelDrawable", R.drawable.ucrop_ic_cross);
    this.mToolbarCropDrawable = paramIntent.getIntExtra("com.yalantis.ucrop.UcropToolbarCropDrawable", R.drawable.ucrop_ic_done);
    this.mToolbarTitle = paramIntent.getStringExtra("com.yalantis.ucrop.UcropToolbarTitleText");
    this.mToolbarTitleSize = paramIntent.getIntExtra("com.yalantis.ucrop.UcropToolbarTitleTextSize", 18);
    String str = this.mToolbarTitle;
    if (str == null)
      str = getResources().getString(R.string.ucrop_label_edit_photo); 
    this.mToolbarTitle = str;
    this.mLogoColor = paramIntent.getIntExtra("com.yalantis.ucrop.UcropLogoColor", ContextCompat.getColor((Context)this, R.color.ucrop_color_default_logo));
    this.mShowBottomControls = paramIntent.getBooleanExtra("com.yalantis.ucrop.HideBottomControls", false) ^ true;
    this.mRootViewBackgroundColor = paramIntent.getIntExtra("com.yalantis.ucrop.UcropRootViewBackgroundColor", ContextCompat.getColor((Context)this, R.color.ucrop_color_crop_background));
    setupAppBar();
    initiateRootViews();
    if (this.mShowBottomControls) {
      ViewGroup viewGroup2 = (ViewGroup)((ViewGroup)findViewById(R.id.ucrop_photobox)).findViewById(R.id.controls_wrapper);
      viewGroup2.setVisibility(0);
      LayoutInflater.from((Context)this).inflate(R.layout.ucrop_controls, viewGroup2, true);
      AutoTransition autoTransition = new AutoTransition();
      this.mControlsTransition = (Transition)autoTransition;
      autoTransition.setDuration(50L);
      ViewGroup viewGroup1 = (ViewGroup)findViewById(R.id.state_aspect_ratio);
      this.mWrapperStateAspectRatio = viewGroup1;
      viewGroup1.setOnClickListener(this.mStateClickListener);
      viewGroup1 = (ViewGroup)findViewById(R.id.state_rotate);
      this.mWrapperStateRotate = viewGroup1;
      viewGroup1.setOnClickListener(this.mStateClickListener);
      viewGroup1 = (ViewGroup)findViewById(R.id.state_scale);
      this.mWrapperStateScale = viewGroup1;
      viewGroup1.setOnClickListener(this.mStateClickListener);
      this.mLayoutAspectRatio = (ViewGroup)findViewById(R.id.layout_aspect_ratio);
      this.mLayoutRotate = (ViewGroup)findViewById(R.id.layout_rotate_wheel);
      this.mLayoutScale = (ViewGroup)findViewById(R.id.layout_scale_wheel);
      setupAspectRatioWidget(paramIntent);
      setupRotateWidget();
      setupScaleWidget();
      setupStatesWrapper();
    } 
  }
  
  protected void cropAndSaveImage() {
    this.mBlockingView.setClickable(true);
    this.mShowLoader = true;
    supportInvalidateOptionsMenu();
    this.mGestureCropImageView.cropAndSaveImage(this.mCompressFormat, this.mCompressQuality, new BitmapCropCallback() {
          final UCropActivity this$0;
          
          public void onBitmapCropped(Uri param1Uri, int param1Int1, int param1Int2, int param1Int3, int param1Int4) {
            UCropActivity uCropActivity = UCropActivity.this;
            uCropActivity.setResultUri(param1Uri, uCropActivity.mGestureCropImageView.getTargetAspectRatio(), param1Int1, param1Int2, param1Int3, param1Int4);
            UCropActivity.this.finish();
          }
          
          public void onCropFailure(Throwable param1Throwable) {
            UCropActivity.this.setResultError(param1Throwable);
            UCropActivity.this.finish();
          }
        });
  }
  
  public void onCreate(Bundle paramBundle) {
    super.onCreate(paramBundle);
    immersive();
    setContentView(R.layout.ucrop_activity_photobox);
    Intent intent = getIntent();
    setupViews(intent);
    setImageData(intent);
    setInitialState();
    addBlockingView();
  }
  
  public boolean onCreateOptionsMenu(Menu paramMenu) {
    getMenuInflater().inflate(R.menu.ucrop_menu_activity, paramMenu);
    MenuItem menuItem2 = paramMenu.findItem(R.id.menu_loader);
    Drawable drawable2 = menuItem2.getIcon();
    if (drawable2 != null) {
      try {
        drawable2.mutate();
        drawable2.setColorFilter(BlendModeColorFilterCompat.createBlendModeColorFilterCompat(this.mToolbarWidgetColor, BlendModeCompat.SRC_ATOP));
        menuItem2.setIcon(drawable2);
      } catch (IllegalStateException illegalStateException) {
        Log.i("UCropActivity", String.format("%s - %s", new Object[] { illegalStateException.getMessage(), getString(R.string.ucrop_mutate_exception_hint) }));
      } 
      ((Animatable)menuItem2.getIcon()).start();
    } 
    MenuItem menuItem1 = paramMenu.findItem(R.id.menu_crop);
    Drawable drawable1 = ContextCompat.getDrawable((Context)this, this.mToolbarCropDrawable);
    if (drawable1 != null) {
      drawable1.mutate();
      drawable1.setColorFilter(BlendModeColorFilterCompat.createBlendModeColorFilterCompat(this.mToolbarWidgetColor, BlendModeCompat.SRC_ATOP));
      menuItem1.setIcon(drawable1);
    } 
    return true;
  }
  
  protected void onDestroy() {
    UCropDevelopConfig.destroy();
    super.onDestroy();
  }
  
  public boolean onOptionsItemSelected(MenuItem paramMenuItem) {
    if (paramMenuItem.getItemId() == R.id.menu_crop) {
      cropAndSaveImage();
      return true;
    } 
    if (paramMenuItem.getItemId() == 16908332) {
      onBackPressed();
      return true;
    } 
    return super.onOptionsItemSelected(paramMenuItem);
  }
  
  public boolean onPrepareOptionsMenu(Menu paramMenu) {
    paramMenu.findItem(R.id.menu_crop).setVisible(this.mShowLoader ^ true);
    paramMenu.findItem(R.id.menu_loader).setVisible(this.mShowLoader);
    return super.onPrepareOptionsMenu(paramMenu);
  }
  
  protected void onStop() {
    super.onStop();
    GestureCropImageView gestureCropImageView = this.mGestureCropImageView;
    if (gestureCropImageView != null)
      gestureCropImageView.cancelAllAnimations(); 
  }
  
  protected void setResultError(Throwable paramThrowable) {
    setResult(96, (new Intent()).putExtra("com.yalantis.ucrop.Error", paramThrowable));
  }
  
  protected void setResultUri(Uri paramUri, float paramFloat, int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    Uri uri = (Uri)getIntent().getParcelableExtra("com.yalantis.ucrop.InputUri");
    setResult(-1, (new Intent()).putExtra("com.yalantis.ucrop.OutputUri", (Parcelable)paramUri).putExtra("com.yalantis.ucrop.CropAspectRatio", paramFloat).putExtra("com.yalantis.ucrop.ImageWidth", paramInt3).putExtra("com.yalantis.ucrop.ImageHeight", paramInt4).putExtra("com.yalantis.ucrop.OffsetX", paramInt1).putExtra("com.yalantis.ucrop.OffsetY", paramInt2).putExtra("com.yalantis.ucrop.CropInputOriginal", FileUtils.getInputPath(uri)));
  }
  
  @Retention(RetentionPolicy.SOURCE)
  public static @interface GestureTypes {}
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\yalanti\\ucrop\UCropActivity.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */