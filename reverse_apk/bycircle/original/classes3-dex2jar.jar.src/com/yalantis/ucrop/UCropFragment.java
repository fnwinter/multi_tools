package com.yalantis.ucrop;

import android.animation.TimeInterpolator;
import android.content.Context;
import android.content.Intent;
import android.graphics.Bitmap;
import android.graphics.PorterDuff;
import android.graphics.drawable.Drawable;
import android.net.Uri;
import android.os.Bundle;
import android.os.Parcelable;
import android.text.TextUtils;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.AccelerateInterpolator;
import android.widget.ImageView;
import android.widget.RelativeLayout;
import android.widget.TextView;
import androidx.appcompat.app.AppCompatDelegate;
import androidx.core.content.ContextCompat;
import androidx.fragment.app.Fragment;
import androidx.transition.AutoTransition;
import androidx.transition.Transition;
import androidx.transition.TransitionManager;
import com.yalantis.ucrop.callback.BitmapCropCallback;
import com.yalantis.ucrop.model.AspectRatio;
import com.yalantis.ucrop.util.FileUtils;
import com.yalantis.ucrop.util.SelectedStateListDrawable;
import com.yalantis.ucrop.view.GestureCropImageView;
import com.yalantis.ucrop.view.OverlayView;
import com.yalantis.ucrop.view.TransformImageView;
import com.yalantis.ucrop.view.UCropView;
import com.yalantis.ucrop.view.widget.AspectRatioTextView;
import com.yalantis.ucrop.view.widget.HorizontalProgressWheelView;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;

public class UCropFragment extends Fragment {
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
  
  public static final String TAG = "UCropFragment";
  
  private UCropFragmentCallback callback;
  
  private boolean isUseCustomBitmap;
  
  private int mActiveControlsWidgetColor;
  
  private int[] mAllowedGestures = new int[] { 1, 2, 3 };
  
  private View mBlockingView;
  
  private Bitmap.CompressFormat mCompressFormat = DEFAULT_COMPRESS_FORMAT;
  
  private int mCompressQuality = 90;
  
  private Transition mControlsTransition;
  
  private final List<ViewGroup> mCropAspectRatioViews = new ArrayList<>();
  
  private GestureCropImageView mGestureCropImageView;
  
  private final TransformImageView.TransformImageListener mImageListener = new TransformImageView.TransformImageListener() {
      final UCropFragment this$0;
      
      public void onLoadComplete() {
        UCropFragment.this.mUCropView.animate().alpha(1.0F).setDuration(300L).setInterpolator((TimeInterpolator)new AccelerateInterpolator());
        UCropFragment.this.mBlockingView.setClickable(false);
        UCropFragment.this.callback.loadingProgress(false);
        if (UCropFragment.this.getArguments().getBoolean("com.yalantis.ucrop.ForbidCropGifWebp", false)) {
          Uri uri = (Uri)UCropFragment.this.getArguments().getParcelable("com.yalantis.ucrop.InputUri");
          String str = FileUtils.getMimeTypeFromMediaContentUri(UCropFragment.this.getContext(), uri);
          if (FileUtils.isGif(str) || FileUtils.isWebp(str))
            UCropFragment.this.mBlockingView.setClickable(true); 
        } 
      }
      
      public void onLoadFailure(Exception param1Exception) {
        UCropFragment.this.callback.onCropFinish(UCropFragment.this.getError(param1Exception));
      }
      
      public void onRotate(float param1Float) {
        UCropFragment.this.setAngleText(param1Float);
      }
      
      public void onScale(float param1Float) {
        UCropFragment.this.setScaleText(param1Float);
      }
    };
  
  private ViewGroup mLayoutAspectRatio;
  
  private ViewGroup mLayoutRotate;
  
  private ViewGroup mLayoutScale;
  
  private int mLogoColor;
  
  private OverlayView mOverlayView;
  
  private int mRootViewBackgroundColor;
  
  private boolean mShowBottomControls;
  
  private final View.OnClickListener mStateClickListener = new View.OnClickListener() {
      final UCropFragment this$0;
      
      public void onClick(View param1View) {
        if (!param1View.isSelected())
          UCropFragment.this.setWidgetState(param1View.getId()); 
      }
    };
  
  private TextView mTextViewRotateAngle;
  
  private TextView mTextViewScalePercent;
  
  private UCropView mUCropView;
  
  private ViewGroup mWrapperStateAspectRatio;
  
  private ViewGroup mWrapperStateRotate;
  
  private ViewGroup mWrapperStateScale;
  
  static {
    AppCompatDelegate.setCompatVectorFromResourcesEnabled(true);
  }
  
  private void addBlockingView(View paramView) {
    if (this.mBlockingView == null) {
      this.mBlockingView = new View(getContext());
      RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams(-1, -1);
      this.mBlockingView.setLayoutParams((ViewGroup.LayoutParams)layoutParams);
      this.mBlockingView.setClickable(true);
    } 
    ((RelativeLayout)paramView.findViewById(R.id.ucrop_photobox)).addView(this.mBlockingView);
  }
  
  private void changeSelectedTab(int paramInt) {
    if (getView() != null)
      TransitionManager.beginDelayedTransition((ViewGroup)getView().findViewById(R.id.ucrop_photobox), this.mControlsTransition); 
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
  
  private void initiateRootViews(View paramView) {
    UCropView uCropView = (UCropView)paramView.findViewById(R.id.ucrop);
    this.mUCropView = uCropView;
    this.mGestureCropImageView = uCropView.getCropImageView();
    this.mOverlayView = this.mUCropView.getOverlayView();
    this.mGestureCropImageView.setTransformImageListener(this.mImageListener);
    ((ImageView)paramView.findViewById(R.id.image_view_logo)).setColorFilter(this.mLogoColor, PorterDuff.Mode.SRC_ATOP);
    paramView.findViewById(R.id.ucrop_frame).setBackgroundColor(this.mRootViewBackgroundColor);
  }
  
  public static UCropFragment newInstance(Bundle paramBundle) {
    UCropFragment uCropFragment = new UCropFragment();
    uCropFragment.setArguments(paramBundle);
    return uCropFragment;
  }
  
  private void processOptions(Bundle paramBundle) {
    GestureCropImageView<AspectRatio> gestureCropImageView;
    Bitmap.CompressFormat compressFormat;
    String str1 = paramBundle.getString("com.yalantis.ucrop.CompressionFormatName");
    if (!TextUtils.isEmpty(str1)) {
      Bitmap.CompressFormat compressFormat1 = Bitmap.CompressFormat.valueOf(str1);
    } else {
      str1 = null;
    } 
    String str2 = str1;
    if (str1 == null)
      compressFormat = DEFAULT_COMPRESS_FORMAT; 
    this.mCompressFormat = compressFormat;
    this.mCompressQuality = paramBundle.getInt("com.yalantis.ucrop.CompressionQuality", 90);
    this.isUseCustomBitmap = paramBundle.getBoolean("com.yalantis.ucrop.CustomLoaderCropBitmap", false);
    int[] arrayOfInt = paramBundle.getIntArray("com.yalantis.ucrop.AllowedGestures");
    if (arrayOfInt != null && arrayOfInt.length == 3)
      this.mAllowedGestures = arrayOfInt; 
    this.mGestureCropImageView.setMaxBitmapSize(paramBundle.getInt("com.yalantis.ucrop.MaxBitmapSize", 0));
    this.mGestureCropImageView.setMaxScaleMultiplier(paramBundle.getFloat("com.yalantis.ucrop.MaxScaleMultiplier", 10.0F));
    this.mGestureCropImageView.setImageToWrapCropBoundsAnimDuration(paramBundle.getInt("com.yalantis.ucrop.ImageToCropBoundsAnimDuration", 500));
    this.mOverlayView.setFreestyleCropEnabled(paramBundle.getBoolean("com.yalantis.ucrop.FreeStyleCrop", false));
    this.mOverlayView.setDragSmoothToCenter(paramBundle.getBoolean("com.yalantis.ucrop.DragSmoothToCenter", false));
    this.mOverlayView.setDimmedColor(paramBundle.getInt("com.yalantis.ucrop.DimmedLayerColor", getResources().getColor(R.color.ucrop_color_default_dimmed)));
    this.mOverlayView.setCircleStrokeColor(paramBundle.getInt("com.yalantis.ucrop.CircleStrokeColor", getResources().getColor(R.color.ucrop_color_default_dimmed)));
    this.mOverlayView.setCircleDimmedLayer(paramBundle.getBoolean("com.yalantis.ucrop.CircleDimmedLayer", false));
    this.mOverlayView.setShowCropFrame(paramBundle.getBoolean("com.yalantis.ucrop.ShowCropFrame", true));
    this.mOverlayView.setCropFrameColor(paramBundle.getInt("com.yalantis.ucrop.CropFrameColor", getResources().getColor(R.color.ucrop_color_default_crop_frame)));
    this.mOverlayView.setCropFrameStrokeWidth(paramBundle.getInt("com.yalantis.ucrop.CropFrameStrokeWidth", getResources().getDimensionPixelSize(R.dimen.ucrop_default_crop_frame_stoke_width)));
    this.mOverlayView.setShowCropGrid(paramBundle.getBoolean("com.yalantis.ucrop.ShowCropGrid", true));
    this.mOverlayView.setCropGridRowCount(paramBundle.getInt("com.yalantis.ucrop.CropGridRowCount", 2));
    this.mOverlayView.setCropGridColumnCount(paramBundle.getInt("com.yalantis.ucrop.CropGridColumnCount", 2));
    this.mOverlayView.setCropGridColor(paramBundle.getInt("com.yalantis.ucrop.CropGridColor", getResources().getColor(R.color.ucrop_color_default_crop_grid)));
    this.mOverlayView.setCropGridStrokeWidth(paramBundle.getInt("com.yalantis.ucrop.CropGridStrokeWidth", getResources().getDimensionPixelSize(R.dimen.ucrop_default_crop_grid_stoke_width)));
    this.mOverlayView.setDimmedStrokeWidth(paramBundle.getInt("com.yalantis.ucrop.CircleStrokeWidth", getResources().getDimensionPixelSize(R.dimen.ucrop_default_crop_grid_stoke_width)));
    float f3 = paramBundle.getFloat("com.yalantis.ucrop.AspectRatioX", -1.0F);
    float f4 = paramBundle.getFloat("com.yalantis.ucrop.AspectRatioY", -1.0F);
    int i = paramBundle.getInt("com.yalantis.ucrop.AspectRatioSelectedByDefault", 0);
    ArrayList arrayList = paramBundle.getParcelableArrayList("com.yalantis.ucrop.AspectRatioOptions");
    float f2 = 0.0F;
    float f1 = 0.0F;
    if (f3 >= 0.0F && f4 >= 0.0F) {
      ViewGroup viewGroup = this.mWrapperStateAspectRatio;
      if (viewGroup != null)
        viewGroup.setVisibility(8); 
      f2 = f3 / f4;
      gestureCropImageView = this.mGestureCropImageView;
      if (!Float.isNaN(f2))
        f1 = f2; 
      gestureCropImageView.setTargetAspectRatio(f1);
    } else if (gestureCropImageView != null && i < gestureCropImageView.size()) {
      f1 = ((AspectRatio)gestureCropImageView.get(i)).getAspectRatioX() / ((AspectRatio)gestureCropImageView.get(i)).getAspectRatioY();
      gestureCropImageView = this.mGestureCropImageView;
      if (Float.isNaN(f1))
        f1 = f2; 
      gestureCropImageView.setTargetAspectRatio(f1);
    } else {
      this.mGestureCropImageView.setTargetAspectRatio(0.0F);
    } 
    i = paramBundle.getInt("com.yalantis.ucrop.MaxSizeX", 0);
    int j = paramBundle.getInt("com.yalantis.ucrop.MaxSizeY", 0);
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
    //   81: invokevirtual getArguments : ()Landroid/os/Bundle;
    //   84: ldc_w 'com.yalantis.ucrop.isDragImages'
    //   87: iconst_1
    //   88: invokevirtual getBoolean : (Ljava/lang/String;Z)Z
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
  
  private void setImageData(Bundle paramBundle) {
    Uri uri1 = (Uri)paramBundle.getParcelable("com.yalantis.ucrop.InputUri");
    Uri uri2 = (Uri)paramBundle.getParcelable("com.yalantis.ucrop.OutputUri");
    processOptions(paramBundle);
    if (uri1 != null && uri2 != null) {
      try {
        boolean bool = paramBundle.getBoolean("com.yalantis.ucrop.ForbidCropGifWebp", false);
        Uri uri = FileUtils.replaceOutputUri(getContext(), bool, uri1, uri2);
        this.mGestureCropImageView.setImageUri(uri1, uri, this.isUseCustomBitmap);
      } catch (Exception exception) {
        this.callback.onCropFinish(getError(exception));
      } 
    } else {
      this.callback.onCropFinish(getError(new NullPointerException(getString(R.string.ucrop_error_input_data_is_absent))));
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
  
  private void setupAspectRatioWidget(Bundle paramBundle, View paramView) {
    // Byte code:
    //   0: aload_1
    //   1: ldc_w 'com.yalantis.ucrop.AspectRatioSelectedByDefault'
    //   4: iconst_0
    //   5: invokevirtual getInt : (Ljava/lang/String;I)I
    //   8: istore_3
    //   9: aload_1
    //   10: ldc_w 'com.yalantis.ucrop.AspectRatioOptions'
    //   13: invokevirtual getParcelableArrayList : (Ljava/lang/String;)Ljava/util/ArrayList;
    //   16: astore #4
    //   18: aload #4
    //   20: ifnull -> 34
    //   23: aload #4
    //   25: astore_1
    //   26: aload #4
    //   28: invokevirtual isEmpty : ()Z
    //   31: ifeq -> 138
    //   34: new java/util/ArrayList
    //   37: dup
    //   38: invokespecial <init> : ()V
    //   41: astore_1
    //   42: aload_1
    //   43: new com/yalantis/ucrop/model/AspectRatio
    //   46: dup
    //   47: aconst_null
    //   48: fconst_1
    //   49: fconst_1
    //   50: invokespecial <init> : (Ljava/lang/String;FF)V
    //   53: invokevirtual add : (Ljava/lang/Object;)Z
    //   56: pop
    //   57: aload_1
    //   58: new com/yalantis/ucrop/model/AspectRatio
    //   61: dup
    //   62: aconst_null
    //   63: ldc_w 3.0
    //   66: ldc_w 4.0
    //   69: invokespecial <init> : (Ljava/lang/String;FF)V
    //   72: invokevirtual add : (Ljava/lang/Object;)Z
    //   75: pop
    //   76: aload_1
    //   77: new com/yalantis/ucrop/model/AspectRatio
    //   80: dup
    //   81: aload_0
    //   82: getstatic com/yalantis/ucrop/R$string.ucrop_label_original : I
    //   85: invokevirtual getString : (I)Ljava/lang/String;
    //   88: invokevirtual toUpperCase : ()Ljava/lang/String;
    //   91: fconst_0
    //   92: fconst_0
    //   93: invokespecial <init> : (Ljava/lang/String;FF)V
    //   96: invokevirtual add : (Ljava/lang/Object;)Z
    //   99: pop
    //   100: aload_1
    //   101: new com/yalantis/ucrop/model/AspectRatio
    //   104: dup
    //   105: aconst_null
    //   106: ldc_w 3.0
    //   109: fconst_2
    //   110: invokespecial <init> : (Ljava/lang/String;FF)V
    //   113: invokevirtual add : (Ljava/lang/Object;)Z
    //   116: pop
    //   117: aload_1
    //   118: new com/yalantis/ucrop/model/AspectRatio
    //   121: dup
    //   122: aconst_null
    //   123: ldc_w 16.0
    //   126: ldc_w 9.0
    //   129: invokespecial <init> : (Ljava/lang/String;FF)V
    //   132: invokevirtual add : (Ljava/lang/Object;)Z
    //   135: pop
    //   136: iconst_2
    //   137: istore_3
    //   138: aload_2
    //   139: getstatic com/yalantis/ucrop/R$id.layout_aspect_ratio : I
    //   142: invokevirtual findViewById : (I)Landroid/view/View;
    //   145: checkcast android/widget/LinearLayout
    //   148: astore #4
    //   150: new android/widget/LinearLayout$LayoutParams
    //   153: dup
    //   154: iconst_0
    //   155: iconst_m1
    //   156: invokespecial <init> : (II)V
    //   159: astore_2
    //   160: aload_2
    //   161: fconst_1
    //   162: putfield weight : F
    //   165: aload_1
    //   166: invokevirtual iterator : ()Ljava/util/Iterator;
    //   169: astore_1
    //   170: aload_1
    //   171: invokeinterface hasNext : ()Z
    //   176: ifeq -> 261
    //   179: aload_1
    //   180: invokeinterface next : ()Ljava/lang/Object;
    //   185: checkcast com/yalantis/ucrop/model/AspectRatio
    //   188: astore #5
    //   190: aload_0
    //   191: invokevirtual getLayoutInflater : ()Landroid/view/LayoutInflater;
    //   194: getstatic com/yalantis/ucrop/R$layout.ucrop_aspect_ratio : I
    //   197: aconst_null
    //   198: invokevirtual inflate : (ILandroid/view/ViewGroup;)Landroid/view/View;
    //   201: checkcast android/widget/FrameLayout
    //   204: astore #6
    //   206: aload #6
    //   208: aload_2
    //   209: invokevirtual setLayoutParams : (Landroid/view/ViewGroup$LayoutParams;)V
    //   212: aload #6
    //   214: iconst_0
    //   215: invokevirtual getChildAt : (I)Landroid/view/View;
    //   218: checkcast com/yalantis/ucrop/view/widget/AspectRatioTextView
    //   221: astore #7
    //   223: aload #7
    //   225: aload_0
    //   226: getfield mActiveControlsWidgetColor : I
    //   229: invokevirtual setActiveColor : (I)V
    //   232: aload #7
    //   234: aload #5
    //   236: invokevirtual setAspectRatio : (Lcom/yalantis/ucrop/model/AspectRatio;)V
    //   239: aload #4
    //   241: aload #6
    //   243: invokevirtual addView : (Landroid/view/View;)V
    //   246: aload_0
    //   247: getfield mCropAspectRatioViews : Ljava/util/List;
    //   250: aload #6
    //   252: invokeinterface add : (Ljava/lang/Object;)Z
    //   257: pop
    //   258: goto -> 170
    //   261: aload_0
    //   262: getfield mCropAspectRatioViews : Ljava/util/List;
    //   265: iload_3
    //   266: invokeinterface get : (I)Ljava/lang/Object;
    //   271: checkcast android/view/ViewGroup
    //   274: iconst_1
    //   275: invokevirtual setSelected : (Z)V
    //   278: aload_0
    //   279: getfield mCropAspectRatioViews : Ljava/util/List;
    //   282: invokeinterface iterator : ()Ljava/util/Iterator;
    //   287: astore_1
    //   288: aload_1
    //   289: invokeinterface hasNext : ()Z
    //   294: ifeq -> 320
    //   297: aload_1
    //   298: invokeinterface next : ()Ljava/lang/Object;
    //   303: checkcast android/view/ViewGroup
    //   306: new com/yalantis/ucrop/UCropFragment$2
    //   309: dup
    //   310: aload_0
    //   311: invokespecial <init> : (Lcom/yalantis/ucrop/UCropFragment;)V
    //   314: invokevirtual setOnClickListener : (Landroid/view/View$OnClickListener;)V
    //   317: goto -> 288
    //   320: return
  }
  
  private void setupRotateWidget(View paramView) {
    this.mTextViewRotateAngle = (TextView)paramView.findViewById(R.id.text_view_rotate);
    ((HorizontalProgressWheelView)paramView.findViewById(R.id.rotate_scroll_wheel)).setScrollingListener(new HorizontalProgressWheelView.ScrollingListener() {
          final UCropFragment this$0;
          
          public void onScroll(float param1Float1, float param1Float2) {
            UCropFragment.this.mGestureCropImageView.postRotate(param1Float1 / 42.0F);
          }
          
          public void onScrollEnd() {
            UCropFragment.this.mGestureCropImageView.setImageToWrapCropBounds();
          }
          
          public void onScrollStart() {
            UCropFragment.this.mGestureCropImageView.cancelAllAnimations();
          }
        });
    ((HorizontalProgressWheelView)paramView.findViewById(R.id.rotate_scroll_wheel)).setMiddleLineColor(this.mActiveControlsWidgetColor);
    paramView.findViewById(R.id.wrapper_reset_rotate).setOnClickListener(new View.OnClickListener() {
          final UCropFragment this$0;
          
          public void onClick(View param1View) {
            UCropFragment.this.resetRotation();
          }
        });
    paramView.findViewById(R.id.wrapper_rotate_by_angle).setOnClickListener(new View.OnClickListener() {
          final UCropFragment this$0;
          
          public void onClick(View param1View) {
            UCropFragment.this.rotateByAngle(90);
          }
        });
    setAngleTextColor(this.mActiveControlsWidgetColor);
  }
  
  private void setupScaleWidget(View paramView) {
    this.mTextViewScalePercent = (TextView)paramView.findViewById(R.id.text_view_scale);
    ((HorizontalProgressWheelView)paramView.findViewById(R.id.scale_scroll_wheel)).setScrollingListener(new HorizontalProgressWheelView.ScrollingListener() {
          final UCropFragment this$0;
          
          public void onScroll(float param1Float1, float param1Float2) {
            if (param1Float1 > 0.0F) {
              UCropFragment.this.mGestureCropImageView.zoomInImage(UCropFragment.this.mGestureCropImageView.getCurrentScale() + param1Float1 * (UCropFragment.this.mGestureCropImageView.getMaxScale() - UCropFragment.this.mGestureCropImageView.getMinScale()) / 15000.0F);
            } else {
              UCropFragment.this.mGestureCropImageView.zoomOutImage(UCropFragment.this.mGestureCropImageView.getCurrentScale() + param1Float1 * (UCropFragment.this.mGestureCropImageView.getMaxScale() - UCropFragment.this.mGestureCropImageView.getMinScale()) / 15000.0F);
            } 
          }
          
          public void onScrollEnd() {
            UCropFragment.this.mGestureCropImageView.setImageToWrapCropBounds();
          }
          
          public void onScrollStart() {
            UCropFragment.this.mGestureCropImageView.cancelAllAnimations();
          }
        });
    ((HorizontalProgressWheelView)paramView.findViewById(R.id.scale_scroll_wheel)).setMiddleLineColor(this.mActiveControlsWidgetColor);
    setScaleTextColor(this.mActiveControlsWidgetColor);
  }
  
  private void setupStatesWrapper(View paramView) {
    ImageView imageView2 = (ImageView)paramView.findViewById(R.id.image_view_state_scale);
    ImageView imageView3 = (ImageView)paramView.findViewById(R.id.image_view_state_rotate);
    ImageView imageView1 = (ImageView)paramView.findViewById(R.id.image_view_state_aspect_ratio);
    imageView2.setImageDrawable((Drawable)new SelectedStateListDrawable(imageView2.getDrawable(), this.mActiveControlsWidgetColor));
    imageView3.setImageDrawable((Drawable)new SelectedStateListDrawable(imageView3.getDrawable(), this.mActiveControlsWidgetColor));
    imageView1.setImageDrawable((Drawable)new SelectedStateListDrawable(imageView1.getDrawable(), this.mActiveControlsWidgetColor));
  }
  
  public void cropAndSaveImage() {
    this.mBlockingView.setClickable(true);
    this.callback.loadingProgress(true);
    this.mGestureCropImageView.cropAndSaveImage(this.mCompressFormat, this.mCompressQuality, new BitmapCropCallback() {
          final UCropFragment this$0;
          
          public void onBitmapCropped(Uri param1Uri, int param1Int1, int param1Int2, int param1Int3, int param1Int4) {
            UCropFragmentCallback uCropFragmentCallback = UCropFragment.this.callback;
            UCropFragment uCropFragment = UCropFragment.this;
            uCropFragmentCallback.onCropFinish(uCropFragment.getResult(param1Uri, uCropFragment.mGestureCropImageView.getTargetAspectRatio(), param1Int1, param1Int2, param1Int3, param1Int4));
            UCropFragment.this.callback.loadingProgress(false);
          }
          
          public void onCropFailure(Throwable param1Throwable) {
            UCropFragment.this.callback.onCropFinish(UCropFragment.this.getError(param1Throwable));
          }
        });
  }
  
  public void fragmentReVisible() {
    // Byte code:
    //   0: aload_0
    //   1: aload_0
    //   2: invokevirtual getArguments : ()Landroid/os/Bundle;
    //   5: invokespecial setImageData : (Landroid/os/Bundle;)V
    //   8: aload_0
    //   9: getfield mUCropView : Lcom/yalantis/ucrop/view/UCropView;
    //   12: invokevirtual animate : ()Landroid/view/ViewPropertyAnimator;
    //   15: fconst_1
    //   16: invokevirtual alpha : (F)Landroid/view/ViewPropertyAnimator;
    //   19: ldc2_w 300
    //   22: invokevirtual setDuration : (J)Landroid/view/ViewPropertyAnimator;
    //   25: new android/view/animation/AccelerateInterpolator
    //   28: dup
    //   29: invokespecial <init> : ()V
    //   32: invokevirtual setInterpolator : (Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;
    //   35: pop
    //   36: aload_0
    //   37: getfield callback : Lcom/yalantis/ucrop/UCropFragmentCallback;
    //   40: astore_3
    //   41: iconst_0
    //   42: istore_2
    //   43: aload_3
    //   44: iconst_0
    //   45: invokeinterface loadingProgress : (Z)V
    //   50: iload_2
    //   51: istore_1
    //   52: aload_0
    //   53: invokevirtual getArguments : ()Landroid/os/Bundle;
    //   56: ldc_w 'com.yalantis.ucrop.ForbidCropGifWebp'
    //   59: iconst_0
    //   60: invokevirtual getBoolean : (Ljava/lang/String;Z)Z
    //   63: ifeq -> 107
    //   66: aload_0
    //   67: invokevirtual getArguments : ()Landroid/os/Bundle;
    //   70: ldc_w 'com.yalantis.ucrop.InputUri'
    //   73: invokevirtual getParcelable : (Ljava/lang/String;)Landroid/os/Parcelable;
    //   76: checkcast android/net/Uri
    //   79: astore_3
    //   80: aload_0
    //   81: invokevirtual getContext : ()Landroid/content/Context;
    //   84: aload_3
    //   85: invokestatic getMimeTypeFromMediaContentUri : (Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;
    //   88: astore_3
    //   89: aload_3
    //   90: invokestatic isGif : (Ljava/lang/String;)Z
    //   93: ifne -> 105
    //   96: iload_2
    //   97: istore_1
    //   98: aload_3
    //   99: invokestatic isWebp : (Ljava/lang/String;)Z
    //   102: ifeq -> 107
    //   105: iconst_1
    //   106: istore_1
    //   107: aload_0
    //   108: getfield mBlockingView : Landroid/view/View;
    //   111: iload_1
    //   112: invokevirtual setClickable : (Z)V
    //   115: return
  }
  
  protected UCropResult getError(Throwable paramThrowable) {
    return new UCropResult(96, (new Intent()).putExtra("com.yalantis.ucrop.Error", paramThrowable));
  }
  
  protected UCropResult getResult(Uri paramUri, float paramFloat, int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    Uri uri = (Uri)getArguments().getParcelable("com.yalantis.ucrop.InputUri");
    return new UCropResult(-1, (new Intent()).putExtra("com.yalantis.ucrop.OutputUri", (Parcelable)paramUri).putExtra("com.yalantis.ucrop.CropAspectRatio", paramFloat).putExtra("com.yalantis.ucrop.ImageWidth", paramInt3).putExtra("com.yalantis.ucrop.ImageHeight", paramInt4).putExtra("com.yalantis.ucrop.OffsetX", paramInt1).putExtra("com.yalantis.ucrop.OffsetY", paramInt2).putExtra("com.yalantis.ucrop.CropInputOriginal", FileUtils.getInputPath(uri)));
  }
  
  public void onAttach(Context paramContext) {
    super.onAttach(paramContext);
    if (getParentFragment() instanceof UCropFragmentCallback) {
      this.callback = (UCropFragmentCallback)getParentFragment();
    } else {
      if (paramContext instanceof UCropFragmentCallback) {
        this.callback = (UCropFragmentCallback)paramContext;
        return;
      } 
      throw new IllegalArgumentException(paramContext.toString() + " must implement UCropFragmentCallback");
    } 
  }
  
  public View onCreateView(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, Bundle paramBundle) {
    View view = paramLayoutInflater.inflate(R.layout.ucrop_fragment_photobox, paramViewGroup, false);
    Bundle bundle = getArguments();
    setupViews(view, bundle);
    setImageData(bundle);
    setInitialState();
    addBlockingView(view);
    return view;
  }
  
  public void setCallback(UCropFragmentCallback paramUCropFragmentCallback) {
    this.callback = paramUCropFragmentCallback;
  }
  
  public void setupViews(View paramView, Bundle paramBundle) {
    this.mActiveControlsWidgetColor = paramBundle.getInt("com.yalantis.ucrop.UcropColorControlsWidgetActive", ContextCompat.getColor(getContext(), R.color.ucrop_color_active_controls_color));
    this.mLogoColor = paramBundle.getInt("com.yalantis.ucrop.UcropLogoColor", ContextCompat.getColor(getContext(), R.color.ucrop_color_default_logo));
    this.mShowBottomControls = paramBundle.getBoolean("com.yalantis.ucrop.HideBottomControls", false) ^ true;
    this.mRootViewBackgroundColor = paramBundle.getInt("com.yalantis.ucrop.UcropRootViewBackgroundColor", ContextCompat.getColor(getContext(), R.color.ucrop_color_crop_background));
    initiateRootViews(paramView);
    this.callback.loadingProgress(true);
    if (this.mShowBottomControls) {
      ViewGroup viewGroup2 = (ViewGroup)paramView.findViewById(R.id.controls_wrapper);
      viewGroup2.setVisibility(0);
      LayoutInflater.from(getContext()).inflate(R.layout.ucrop_controls, viewGroup2, true);
      AutoTransition autoTransition = new AutoTransition();
      this.mControlsTransition = (Transition)autoTransition;
      autoTransition.setDuration(50L);
      ViewGroup viewGroup1 = (ViewGroup)paramView.findViewById(R.id.state_aspect_ratio);
      this.mWrapperStateAspectRatio = viewGroup1;
      viewGroup1.setOnClickListener(this.mStateClickListener);
      viewGroup1 = (ViewGroup)paramView.findViewById(R.id.state_rotate);
      this.mWrapperStateRotate = viewGroup1;
      viewGroup1.setOnClickListener(this.mStateClickListener);
      viewGroup1 = (ViewGroup)paramView.findViewById(R.id.state_scale);
      this.mWrapperStateScale = viewGroup1;
      viewGroup1.setOnClickListener(this.mStateClickListener);
      this.mLayoutAspectRatio = (ViewGroup)paramView.findViewById(R.id.layout_aspect_ratio);
      this.mLayoutRotate = (ViewGroup)paramView.findViewById(R.id.layout_rotate_wheel);
      this.mLayoutScale = (ViewGroup)paramView.findViewById(R.id.layout_scale_wheel);
      setupAspectRatioWidget(paramBundle, paramView);
      setupRotateWidget(paramView);
      setupScaleWidget(paramView);
      setupStatesWrapper(paramView);
    } else {
      ((RelativeLayout.LayoutParams)paramView.findViewById(R.id.ucrop_frame).getLayoutParams()).bottomMargin = 0;
      paramView.findViewById(R.id.ucrop_frame).requestLayout();
    } 
  }
  
  @Retention(RetentionPolicy.SOURCE)
  public static @interface GestureTypes {}
  
  public static class UCropResult {
    public int mResultCode;
    
    public Intent mResultData;
    
    public UCropResult(int param1Int, Intent param1Intent) {
      this.mResultCode = param1Int;
      this.mResultData = param1Intent;
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\yalanti\\ucrop\UCropFragment.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */