package com.luck.picture.lib;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.AnimatorSet;
import android.animation.ObjectAnimator;
import android.animation.TimeInterpolator;
import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.content.res.Configuration;
import android.graphics.Canvas;
import android.net.Uri;
import android.os.Bundle;
import android.os.Vibrator;
import android.text.TextUtils;
import android.util.DisplayMetrics;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.view.WindowManager;
import android.view.animation.Animation;
import android.view.animation.AnimationUtils;
import android.view.animation.LinearInterpolator;
import android.widget.ImageView;
import android.widget.RelativeLayout;
import android.widget.TextView;
import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.core.content.ContextCompat;
import androidx.fragment.app.Fragment;
import androidx.fragment.app.FragmentActivity;
import androidx.recyclerview.widget.ItemTouchHelper;
import androidx.recyclerview.widget.LinearSmoothScroller;
import androidx.recyclerview.widget.RecyclerView;
import androidx.recyclerview.widget.SimpleItemAnimator;
import androidx.viewpager2.widget.MarginPageTransformer;
import androidx.viewpager2.widget.ViewPager2;
import com.luck.picture.lib.adapter.PicturePreviewAdapter;
import com.luck.picture.lib.adapter.holder.BasePreviewHolder;
import com.luck.picture.lib.adapter.holder.PreviewGalleryAdapter;
import com.luck.picture.lib.adapter.holder.PreviewVideoHolder;
import com.luck.picture.lib.basic.PictureCommonFragment;
import com.luck.picture.lib.basic.PictureMediaScannerConnection;
import com.luck.picture.lib.config.Crop;
import com.luck.picture.lib.config.InjectResourceSource;
import com.luck.picture.lib.config.PictureMimeType;
import com.luck.picture.lib.config.SelectMimeType;
import com.luck.picture.lib.config.SelectorConfig;
import com.luck.picture.lib.decoration.HorizontalItemDecoration;
import com.luck.picture.lib.decoration.WrapContentLinearLayoutManager;
import com.luck.picture.lib.dialog.PictureCommonDialog;
import com.luck.picture.lib.entity.LocalMedia;
import com.luck.picture.lib.entity.MediaExtraInfo;
import com.luck.picture.lib.interfaces.OnCallbackListener;
import com.luck.picture.lib.interfaces.OnQueryDataResultListener;
import com.luck.picture.lib.loader.IBridgeMediaLoader;
import com.luck.picture.lib.loader.LocalMediaLoader;
import com.luck.picture.lib.loader.LocalMediaPageLoader;
import com.luck.picture.lib.magical.BuildRecycleItemViewParams;
import com.luck.picture.lib.magical.MagicalView;
import com.luck.picture.lib.magical.OnMagicalViewCallback;
import com.luck.picture.lib.magical.ViewParams;
import com.luck.picture.lib.style.PictureWindowAnimationStyle;
import com.luck.picture.lib.style.SelectMainStyle;
import com.luck.picture.lib.utils.ActivityCompatHelper;
import com.luck.picture.lib.utils.DensityUtil;
import com.luck.picture.lib.utils.DownloadFileUtils;
import com.luck.picture.lib.utils.MediaUtils;
import com.luck.picture.lib.utils.SdkVersionUtils;
import com.luck.picture.lib.utils.StyleUtils;
import com.luck.picture.lib.utils.ToastUtils;
import com.luck.picture.lib.utils.ValueOf;
import com.luck.picture.lib.widget.BottomNavBar;
import com.luck.picture.lib.widget.CompleteSelectView;
import com.luck.picture.lib.widget.PreviewBottomNavBar;
import com.luck.picture.lib.widget.PreviewTitleBar;
import com.luck.picture.lib.widget.TitleBar;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

public class PictureSelectorPreviewFragment extends PictureCommonFragment {
  public static final String TAG = "PictureSelectorPreviewFragment";
  
  protected PreviewBottomNavBar bottomNarBar;
  
  protected CompleteSelectView completeSelectView;
  
  protected int curPosition;
  
  protected String currentAlbum;
  
  protected boolean isAnimationStart;
  
  protected boolean isDisplayDelete;
  
  protected boolean isExternalPreview;
  
  protected boolean isHasMore = true;
  
  protected boolean isInternalBottomPreview;
  
  private boolean isPause = false;
  
  protected boolean isSaveInstanceState;
  
  protected boolean isShowCamera;
  
  protected List<View> mAnimViews = new ArrayList<>();
  
  protected long mBucketId = -1L;
  
  protected ArrayList<LocalMedia> mData = new ArrayList<>();
  
  protected PreviewGalleryAdapter mGalleryAdapter;
  
  protected RecyclerView mGalleryRecycle;
  
  protected MagicalView magicalView;
  
  protected boolean needScaleBig = true;
  
  protected boolean needScaleSmall = false;
  
  private final ViewPager2.OnPageChangeCallback pageChangeCallback = new ViewPager2.OnPageChangeCallback() {
      final PictureSelectorPreviewFragment this$0;
      
      public void onPageScrolled(int param1Int1, float param1Float, int param1Int2) {
        if (PictureSelectorPreviewFragment.this.mData.size() > param1Int1) {
          ArrayList<LocalMedia> arrayList;
          if (param1Int2 < PictureSelectorPreviewFragment.this.screenWidth / 2) {
            arrayList = PictureSelectorPreviewFragment.this.mData;
          } else {
            arrayList = PictureSelectorPreviewFragment.this.mData;
            param1Int1++;
          } 
          LocalMedia localMedia = arrayList.get(param1Int1);
          PictureSelectorPreviewFragment.this.tvSelected.setSelected(PictureSelectorPreviewFragment.this.isSelected(localMedia));
          PictureSelectorPreviewFragment.this.notifyGallerySelectMedia(localMedia);
          PictureSelectorPreviewFragment.this.notifySelectNumberStyle(localMedia);
        } 
      }
      
      public void onPageSelected(int param1Int) {
        PictureSelectorPreviewFragment.this.curPosition = param1Int;
        PictureSelectorPreviewFragment.this.titleBar.setTitle((PictureSelectorPreviewFragment.this.curPosition + 1) + "/" + PictureSelectorPreviewFragment.this.totalNum);
        if (PictureSelectorPreviewFragment.this.mData.size() > param1Int) {
          boolean bool;
          LocalMedia localMedia = PictureSelectorPreviewFragment.this.mData.get(param1Int);
          PictureSelectorPreviewFragment.this.notifySelectNumberStyle(localMedia);
          if (PictureSelectorPreviewFragment.this.isHasMagicalEffect())
            PictureSelectorPreviewFragment.this.changeMagicalViewParams(param1Int); 
          if (PictureSelectorPreviewFragment.this.selectorConfig.isPreviewZoomEffect) {
            if (PictureSelectorPreviewFragment.this.isInternalBottomPreview && PictureSelectorPreviewFragment.this.selectorConfig.isAutoVideoPlay) {
              PictureSelectorPreviewFragment.this.startAutoVideoPlay(param1Int);
            } else {
              PictureSelectorPreviewFragment.this.viewPageAdapter.setVideoPlayButtonUI(param1Int);
            } 
          } else if (PictureSelectorPreviewFragment.this.selectorConfig.isAutoVideoPlay) {
            PictureSelectorPreviewFragment.this.startAutoVideoPlay(param1Int);
          } 
          PictureSelectorPreviewFragment.this.notifyGallerySelectMedia(localMedia);
          PreviewBottomNavBar previewBottomNavBar = PictureSelectorPreviewFragment.this.bottomNarBar;
          if (PictureMimeType.isHasVideo(localMedia.getMimeType()) || PictureMimeType.isHasAudio(localMedia.getMimeType())) {
            bool = true;
          } else {
            bool = false;
          } 
          previewBottomNavBar.isDisplayEditor(bool);
          if (!PictureSelectorPreviewFragment.this.isExternalPreview && !PictureSelectorPreviewFragment.this.isInternalBottomPreview && !PictureSelectorPreviewFragment.this.selectorConfig.isOnlySandboxDir && PictureSelectorPreviewFragment.this.selectorConfig.isPageStrategy && PictureSelectorPreviewFragment.this.isHasMore && (param1Int == PictureSelectorPreviewFragment.this.viewPageAdapter.getItemCount() - 11 || param1Int == PictureSelectorPreviewFragment.this.viewPageAdapter.getItemCount() - 1))
            PictureSelectorPreviewFragment.this.loadMoreData(); 
        } 
      }
    };
  
  protected int screenHeight;
  
  protected int screenWidth;
  
  protected View selectClickArea;
  
  protected PreviewTitleBar titleBar;
  
  protected int totalNum;
  
  protected TextView tvSelected;
  
  protected TextView tvSelectedWord;
  
  protected PicturePreviewAdapter viewPageAdapter;
  
  protected ViewPager2 viewPager;
  
  private void changeMagicalViewParams(final int position) {
    LocalMedia localMedia = this.mData.get(position);
    if (PictureMimeType.isHasVideo(localMedia.getMimeType())) {
      getVideoRealSizeFromMedia(localMedia, false, new OnCallbackListener<int[]>() {
            final PictureSelectorPreviewFragment this$0;
            
            final int val$position;
            
            public void onCall(int[] param1ArrayOfint) {
              PictureSelectorPreviewFragment.this.setMagicalViewParams(param1ArrayOfint[0], param1ArrayOfint[1], position);
            }
          });
    } else {
      getImageRealSizeFromMedia(localMedia, false, new OnCallbackListener<int[]>() {
            final PictureSelectorPreviewFragment this$0;
            
            final int val$position;
            
            public void onCall(int[] param1ArrayOfint) {
              PictureSelectorPreviewFragment.this.setMagicalViewParams(param1ArrayOfint[0], param1ArrayOfint[1], position);
            }
          });
    } 
  }
  
  private void changeViewParams(int[] paramArrayOfint) {
    int i;
    if (this.isShowCamera) {
      i = this.curPosition + 1;
    } else {
      i = this.curPosition;
    } 
    ViewParams viewParams = BuildRecycleItemViewParams.getItemViewParams(i);
    if (viewParams == null || paramArrayOfint[0] == 0 || paramArrayOfint[1] == 0) {
      this.magicalView.setViewParams(0, 0, 0, 0, paramArrayOfint[0], paramArrayOfint[1]);
      this.magicalView.resetStartNormal(paramArrayOfint[0], paramArrayOfint[1], false);
      return;
    } 
    this.magicalView.setViewParams(viewParams.left, viewParams.top, viewParams.width, viewParams.height, paramArrayOfint[0], paramArrayOfint[1]);
    this.magicalView.resetStart();
  }
  
  private void deletePreview() {
    if (this.isDisplayDelete && this.selectorConfig.onExternalPreviewEventListener != null) {
      this.selectorConfig.onExternalPreviewEventListener.onPreviewDelete(this.viewPager.getCurrentItem());
      int i = this.viewPager.getCurrentItem();
      this.mData.remove(i);
      if (this.mData.size() == 0) {
        handleExternalPreviewBack();
        return;
      } 
      this.titleBar.setTitle(getString(R.string.ps_preview_image_num, new Object[] { Integer.valueOf(this.curPosition + 1), Integer.valueOf(this.mData.size()) }));
      this.totalNum = this.mData.size();
      this.curPosition = i;
      if (this.viewPager.getAdapter() != null) {
        this.viewPager.setAdapter(null);
        this.viewPager.setAdapter((RecyclerView.Adapter)this.viewPageAdapter);
      } 
      this.viewPager.setCurrentItem(this.curPosition, false);
    } 
  }
  
  private void externalPreviewStyle() {
    byte b;
    ImageView imageView = this.titleBar.getImageDelete();
    if (this.isDisplayDelete) {
      b = 0;
    } else {
      b = 8;
    } 
    imageView.setVisibility(b);
    this.tvSelected.setVisibility(8);
    this.bottomNarBar.setVisibility(8);
    this.completeSelectView.setVisibility(8);
  }
  
  private void getImageRealSizeFromMedia(LocalMedia paramLocalMedia, boolean paramBoolean, OnCallbackListener<int[]> paramOnCallbackListener) {
    // Byte code:
    //   0: aload_1
    //   1: invokevirtual getWidth : ()I
    //   4: aload_1
    //   5: invokevirtual getHeight : ()I
    //   8: invokestatic isLongImage : (II)Z
    //   11: istore #9
    //   13: iconst_1
    //   14: istore #6
    //   16: iconst_1
    //   17: istore #5
    //   19: iload #9
    //   21: ifeq -> 39
    //   24: aload_0
    //   25: getfield screenWidth : I
    //   28: istore #5
    //   30: aload_0
    //   31: getfield screenHeight : I
    //   34: istore #4
    //   36: goto -> 138
    //   39: aload_1
    //   40: invokevirtual getWidth : ()I
    //   43: istore #6
    //   45: aload_1
    //   46: invokevirtual getHeight : ()I
    //   49: istore #7
    //   51: iload #5
    //   53: istore #4
    //   55: iload_2
    //   56: ifeq -> 126
    //   59: iload #6
    //   61: ifle -> 80
    //   64: iload #7
    //   66: ifle -> 80
    //   69: iload #5
    //   71: istore #4
    //   73: iload #6
    //   75: iload #7
    //   77: if_icmple -> 126
    //   80: iload #5
    //   82: istore #4
    //   84: aload_0
    //   85: getfield selectorConfig : Lcom/luck/picture/lib/config/SelectorConfig;
    //   88: getfield isSyncWidthAndHeight : Z
    //   91: ifeq -> 126
    //   94: aload_0
    //   95: getfield viewPager : Landroidx/viewpager2/widget/ViewPager2;
    //   98: fconst_0
    //   99: invokevirtual setAlpha : (F)V
    //   102: aload_0
    //   103: invokevirtual getContext : ()Landroid/content/Context;
    //   106: aload_1
    //   107: invokevirtual getAvailablePath : ()Ljava/lang/String;
    //   110: new com/luck/picture/lib/PictureSelectorPreviewFragment$26
    //   113: dup
    //   114: aload_0
    //   115: aload_1
    //   116: aload_3
    //   117: invokespecial <init> : (Lcom/luck/picture/lib/PictureSelectorPreviewFragment;Lcom/luck/picture/lib/entity/LocalMedia;Lcom/luck/picture/lib/interfaces/OnCallbackListener;)V
    //   120: invokestatic getImageSize : (Landroid/content/Context;Ljava/lang/String;Lcom/luck/picture/lib/interfaces/OnCallbackListener;)V
    //   123: iconst_0
    //   124: istore #4
    //   126: iload #6
    //   128: istore #5
    //   130: iload #4
    //   132: istore #6
    //   134: iload #7
    //   136: istore #4
    //   138: iload #4
    //   140: istore #8
    //   142: iload #5
    //   144: istore #7
    //   146: aload_1
    //   147: invokevirtual isCut : ()Z
    //   150: ifeq -> 195
    //   153: iload #4
    //   155: istore #8
    //   157: iload #5
    //   159: istore #7
    //   161: aload_1
    //   162: invokevirtual getCropImageWidth : ()I
    //   165: ifle -> 195
    //   168: iload #4
    //   170: istore #8
    //   172: iload #5
    //   174: istore #7
    //   176: aload_1
    //   177: invokevirtual getCropImageHeight : ()I
    //   180: ifle -> 195
    //   183: aload_1
    //   184: invokevirtual getCropImageWidth : ()I
    //   187: istore #7
    //   189: aload_1
    //   190: invokevirtual getCropImageHeight : ()I
    //   193: istore #8
    //   195: iload #6
    //   197: ifeq -> 219
    //   200: aload_3
    //   201: iconst_2
    //   202: newarray int
    //   204: dup
    //   205: iconst_0
    //   206: iload #7
    //   208: iastore
    //   209: dup
    //   210: iconst_1
    //   211: iload #8
    //   213: iastore
    //   214: invokeinterface onCall : (Ljava/lang/Object;)V
    //   219: return
  }
  
  private void getVideoRealSizeFromMedia(final LocalMedia media, boolean paramBoolean, final OnCallbackListener<int[]> call) {
    if (paramBoolean && (media.getWidth() <= 0 || media.getHeight() <= 0 || media.getWidth() > media.getHeight()) && this.selectorConfig.isSyncWidthAndHeight) {
      this.viewPager.setAlpha(0.0F);
      MediaUtils.getVideoSize(getContext(), media.getAvailablePath(), new OnCallbackListener<MediaExtraInfo>() {
            final PictureSelectorPreviewFragment this$0;
            
            final OnCallbackListener val$call;
            
            final LocalMedia val$media;
            
            public void onCall(MediaExtraInfo param1MediaExtraInfo) {
              if (param1MediaExtraInfo.getWidth() > 0)
                media.setWidth(param1MediaExtraInfo.getWidth()); 
              if (param1MediaExtraInfo.getHeight() > 0)
                media.setHeight(param1MediaExtraInfo.getHeight()); 
              OnCallbackListener onCallbackListener = call;
              if (onCallbackListener != null)
                onCallbackListener.onCall(new int[] { this.val$media.getWidth(), this.val$media.getHeight() }); 
            }
          });
    } else {
      call.onCall(new int[] { media.getWidth(), media.getHeight() });
    } 
  }
  
  private void handleExternalPreviewBack() {
    if (!ActivityCompatHelper.isDestroy((Activity)getActivity())) {
      if (this.selectorConfig.isPreviewFullScreenMode)
        hideFullScreenStatusBar(); 
      onExitPictureSelector();
    } 
  }
  
  private void handleMoreData(List<LocalMedia> paramList, boolean paramBoolean) {
    if (ActivityCompatHelper.isDestroy((Activity)getActivity()))
      return; 
    this.isHasMore = paramBoolean;
    if (paramBoolean)
      if (paramList.size() > 0) {
        int i = this.mData.size();
        this.mData.addAll(paramList);
        int j = this.mData.size();
        this.viewPageAdapter.notifyItemRangeChanged(i, j);
      } else {
        loadMoreData();
      }  
  }
  
  private void hideFullScreenStatusBar() {
    for (byte b = 0; b < this.mAnimViews.size(); b++)
      ((View)this.mAnimViews.get(b)).setEnabled(true); 
    this.bottomNarBar.getEditor().setEnabled(true);
  }
  
  private void iniMagicalView() {
    boolean bool = isHasMagicalEffect();
    float f = 1.0F;
    if (bool) {
      if (!this.isSaveInstanceState)
        f = 0.0F; 
      this.magicalView.setBackgroundAlpha(f);
      for (byte b = 0; b < this.mAnimViews.size(); b++) {
        if (!(this.mAnimViews.get(b) instanceof TitleBar))
          ((View)this.mAnimViews.get(b)).setAlpha(f); 
      } 
    } else {
      this.magicalView.setBackgroundAlpha(1.0F);
    } 
  }
  
  private void initBottomNavBar() {
    this.bottomNarBar.setBottomNavBarStyle();
    this.bottomNarBar.setSelectedChange();
    this.bottomNarBar.setOnBottomNavBarListener(new BottomNavBar.OnBottomNavBarListener() {
          final PictureSelectorPreviewFragment this$0;
          
          public void onCheckOriginalChange() {
            PictureSelectorPreviewFragment.this.sendSelectedOriginalChangeEvent();
          }
          
          public void onEditImage() {
            if (PictureSelectorPreviewFragment.this.selectorConfig.onEditMediaEventListener != null) {
              LocalMedia localMedia = PictureSelectorPreviewFragment.this.mData.get(PictureSelectorPreviewFragment.this.viewPager.getCurrentItem());
              PictureSelectorPreviewFragment.this.selectorConfig.onEditMediaEventListener.onStartMediaEdit((Fragment)PictureSelectorPreviewFragment.this, localMedia, 696);
            } 
          }
          
          public void onFirstCheckOriginalSelectedChange() {
            int i = PictureSelectorPreviewFragment.this.viewPager.getCurrentItem();
            if (PictureSelectorPreviewFragment.this.mData.size() > i) {
              LocalMedia localMedia = PictureSelectorPreviewFragment.this.mData.get(i);
              PictureSelectorPreviewFragment.this.confirmSelect(localMedia, false);
            } 
          }
        });
  }
  
  private void initComplete() {
    final SelectMainStyle selectMainStyle = this.selectorConfig.selectorStyle.getSelectMainStyle();
    if (StyleUtils.checkStyleValidity(selectMainStyle.getPreviewSelectBackground())) {
      this.tvSelected.setBackgroundResource(selectMainStyle.getPreviewSelectBackground());
    } else if (StyleUtils.checkStyleValidity(selectMainStyle.getSelectBackground())) {
      this.tvSelected.setBackgroundResource(selectMainStyle.getSelectBackground());
    } 
    if (StyleUtils.checkStyleValidity(selectMainStyle.getPreviewSelectTextResId())) {
      this.tvSelectedWord.setText(getString(selectMainStyle.getPreviewSelectTextResId()));
    } else if (StyleUtils.checkTextValidity(selectMainStyle.getPreviewSelectText())) {
      this.tvSelectedWord.setText(selectMainStyle.getPreviewSelectText());
    } else {
      this.tvSelectedWord.setText("");
    } 
    if (StyleUtils.checkSizeValidity(selectMainStyle.getPreviewSelectTextSize()))
      this.tvSelectedWord.setTextSize(selectMainStyle.getPreviewSelectTextSize()); 
    if (StyleUtils.checkStyleValidity(selectMainStyle.getPreviewSelectTextColor()))
      this.tvSelectedWord.setTextColor(selectMainStyle.getPreviewSelectTextColor()); 
    if (StyleUtils.checkSizeValidity(selectMainStyle.getPreviewSelectMarginRight()))
      if (this.tvSelected.getLayoutParams() instanceof ConstraintLayout.LayoutParams) {
        if (this.tvSelected.getLayoutParams() instanceof ConstraintLayout.LayoutParams)
          ((ConstraintLayout.LayoutParams)this.tvSelected.getLayoutParams()).rightMargin = selectMainStyle.getPreviewSelectMarginRight(); 
      } else if (this.tvSelected.getLayoutParams() instanceof RelativeLayout.LayoutParams) {
        ((RelativeLayout.LayoutParams)this.tvSelected.getLayoutParams()).rightMargin = selectMainStyle.getPreviewSelectMarginRight();
      }  
    this.completeSelectView.setCompleteSelectViewStyle();
    this.completeSelectView.setSelectedChange(true);
    if (selectMainStyle.isCompleteSelectRelativeTop())
      if (this.completeSelectView.getLayoutParams() instanceof ConstraintLayout.LayoutParams) {
        ((ConstraintLayout.LayoutParams)this.completeSelectView.getLayoutParams()).topToTop = R.id.title_bar;
        ((ConstraintLayout.LayoutParams)this.completeSelectView.getLayoutParams()).bottomToBottom = R.id.title_bar;
        if (this.selectorConfig.isPreviewFullScreenMode)
          ((ConstraintLayout.LayoutParams)this.completeSelectView.getLayoutParams()).topMargin = DensityUtil.getStatusBarHeight(getContext()); 
      } else if (this.completeSelectView.getLayoutParams() instanceof RelativeLayout.LayoutParams && this.selectorConfig.isPreviewFullScreenMode) {
        ((RelativeLayout.LayoutParams)this.completeSelectView.getLayoutParams()).topMargin = DensityUtil.getStatusBarHeight(getContext());
      }  
    if (selectMainStyle.isPreviewSelectRelativeBottom()) {
      if (this.tvSelected.getLayoutParams() instanceof ConstraintLayout.LayoutParams) {
        ((ConstraintLayout.LayoutParams)this.tvSelected.getLayoutParams()).topToTop = R.id.bottom_nar_bar;
        ((ConstraintLayout.LayoutParams)this.tvSelected.getLayoutParams()).bottomToBottom = R.id.bottom_nar_bar;
        ((ConstraintLayout.LayoutParams)this.tvSelectedWord.getLayoutParams()).topToTop = R.id.bottom_nar_bar;
        ((ConstraintLayout.LayoutParams)this.tvSelectedWord.getLayoutParams()).bottomToBottom = R.id.bottom_nar_bar;
        ((ConstraintLayout.LayoutParams)this.selectClickArea.getLayoutParams()).topToTop = R.id.bottom_nar_bar;
        ((ConstraintLayout.LayoutParams)this.selectClickArea.getLayoutParams()).bottomToBottom = R.id.bottom_nar_bar;
      } 
    } else if (this.selectorConfig.isPreviewFullScreenMode) {
      if (this.tvSelectedWord.getLayoutParams() instanceof ConstraintLayout.LayoutParams) {
        ((ConstraintLayout.LayoutParams)this.tvSelectedWord.getLayoutParams()).topMargin = DensityUtil.getStatusBarHeight(getContext());
      } else if (this.tvSelectedWord.getLayoutParams() instanceof RelativeLayout.LayoutParams) {
        ((RelativeLayout.LayoutParams)this.tvSelectedWord.getLayoutParams()).topMargin = DensityUtil.getStatusBarHeight(getContext());
      } 
    } 
    this.completeSelectView.setOnClickListener(new View.OnClickListener() {
          final PictureSelectorPreviewFragment this$0;
          
          final SelectMainStyle val$selectMainStyle;
          
          public void onClick(View param1View) {
            // Byte code:
            //   0: aload_0
            //   1: getfield val$selectMainStyle : Lcom/luck/picture/lib/style/SelectMainStyle;
            //   4: invokevirtual isCompleteSelectRelativeTop : ()Z
            //   7: istore_3
            //   8: iconst_1
            //   9: istore_2
            //   10: iload_3
            //   11: ifeq -> 68
            //   14: aload_0
            //   15: getfield this$0 : Lcom/luck/picture/lib/PictureSelectorPreviewFragment;
            //   18: invokestatic access$200 : (Lcom/luck/picture/lib/PictureSelectorPreviewFragment;)Lcom/luck/picture/lib/config/SelectorConfig;
            //   21: invokevirtual getSelectCount : ()I
            //   24: ifne -> 68
            //   27: aload_0
            //   28: getfield this$0 : Lcom/luck/picture/lib/PictureSelectorPreviewFragment;
            //   31: astore_1
            //   32: aload_1
            //   33: aload_1
            //   34: getfield mData : Ljava/util/ArrayList;
            //   37: aload_0
            //   38: getfield this$0 : Lcom/luck/picture/lib/PictureSelectorPreviewFragment;
            //   41: getfield viewPager : Landroidx/viewpager2/widget/ViewPager2;
            //   44: invokevirtual getCurrentItem : ()I
            //   47: invokevirtual get : (I)Ljava/lang/Object;
            //   50: checkcast com/luck/picture/lib/entity/LocalMedia
            //   53: iconst_0
            //   54: invokevirtual confirmSelect : (Lcom/luck/picture/lib/entity/LocalMedia;Z)I
            //   57: ifne -> 63
            //   60: goto -> 81
            //   63: iconst_0
            //   64: istore_2
            //   65: goto -> 81
            //   68: aload_0
            //   69: getfield this$0 : Lcom/luck/picture/lib/PictureSelectorPreviewFragment;
            //   72: invokestatic access$300 : (Lcom/luck/picture/lib/PictureSelectorPreviewFragment;)Lcom/luck/picture/lib/config/SelectorConfig;
            //   75: invokevirtual getSelectCount : ()I
            //   78: ifle -> 63
            //   81: aload_0
            //   82: getfield this$0 : Lcom/luck/picture/lib/PictureSelectorPreviewFragment;
            //   85: invokestatic access$400 : (Lcom/luck/picture/lib/PictureSelectorPreviewFragment;)Lcom/luck/picture/lib/config/SelectorConfig;
            //   88: getfield isEmptyResultReturn : Z
            //   91: ifeq -> 117
            //   94: aload_0
            //   95: getfield this$0 : Lcom/luck/picture/lib/PictureSelectorPreviewFragment;
            //   98: invokestatic access$500 : (Lcom/luck/picture/lib/PictureSelectorPreviewFragment;)Lcom/luck/picture/lib/config/SelectorConfig;
            //   101: invokevirtual getSelectCount : ()I
            //   104: ifne -> 117
            //   107: aload_0
            //   108: getfield this$0 : Lcom/luck/picture/lib/PictureSelectorPreviewFragment;
            //   111: invokevirtual onExitPictureSelector : ()V
            //   114: goto -> 128
            //   117: iload_2
            //   118: ifeq -> 128
            //   121: aload_0
            //   122: getfield this$0 : Lcom/luck/picture/lib/PictureSelectorPreviewFragment;
            //   125: invokestatic access$600 : (Lcom/luck/picture/lib/PictureSelectorPreviewFragment;)V
            //   128: return
          }
        });
  }
  
  private void initTitleBar() {
    if (this.selectorConfig.selectorStyle.getTitleBarStyle().isHideTitleBar())
      this.titleBar.setVisibility(8); 
    this.titleBar.setTitleBarStyle();
    this.titleBar.setOnTitleBarListener(new TitleBar.OnTitleBarListener() {
          final PictureSelectorPreviewFragment this$0;
          
          public void onBackPressed() {
            if (PictureSelectorPreviewFragment.this.isExternalPreview) {
              if (PictureSelectorPreviewFragment.this.selectorConfig.isPreviewZoomEffect) {
                PictureSelectorPreviewFragment.this.magicalView.backToMin();
              } else {
                PictureSelectorPreviewFragment.this.handleExternalPreviewBack();
              } 
            } else if (!PictureSelectorPreviewFragment.this.isInternalBottomPreview && PictureSelectorPreviewFragment.this.selectorConfig.isPreviewZoomEffect) {
              PictureSelectorPreviewFragment.this.magicalView.backToMin();
            } else {
              PictureSelectorPreviewFragment.this.onBackCurrentFragment();
            } 
          }
        });
    this.titleBar.setTitle((this.curPosition + 1) + "/" + this.totalNum);
    this.titleBar.getImageDelete().setOnClickListener(new View.OnClickListener() {
          final PictureSelectorPreviewFragment this$0;
          
          public void onClick(View param1View) {
            PictureSelectorPreviewFragment.this.deletePreview();
          }
        });
    this.selectClickArea.setOnClickListener(new View.OnClickListener() {
          final PictureSelectorPreviewFragment this$0;
          
          public void onClick(View param1View) {
            if (PictureSelectorPreviewFragment.this.isExternalPreview) {
              PictureSelectorPreviewFragment.this.deletePreview();
            } else {
              LocalMedia localMedia = PictureSelectorPreviewFragment.this.mData.get(PictureSelectorPreviewFragment.this.viewPager.getCurrentItem());
              PictureSelectorPreviewFragment pictureSelectorPreviewFragment = PictureSelectorPreviewFragment.this;
              if (pictureSelectorPreviewFragment.confirmSelect(localMedia, pictureSelectorPreviewFragment.tvSelected.isSelected()) == 0)
                if (PictureSelectorPreviewFragment.this.selectorConfig.onSelectAnimListener != null) {
                  PictureSelectorPreviewFragment.this.selectorConfig.onSelectAnimListener.onSelectAnim((View)PictureSelectorPreviewFragment.this.tvSelected);
                } else {
                  PictureSelectorPreviewFragment.this.tvSelected.startAnimation(AnimationUtils.loadAnimation(PictureSelectorPreviewFragment.this.getContext(), R.anim.ps_anim_modal_in));
                }  
            } 
          }
        });
    this.tvSelected.setOnClickListener(new View.OnClickListener() {
          final PictureSelectorPreviewFragment this$0;
          
          public void onClick(View param1View) {
            PictureSelectorPreviewFragment.this.selectClickArea.performClick();
          }
        });
  }
  
  private void initViewPagerData(ArrayList<LocalMedia> paramArrayList) {
    PicturePreviewAdapter picturePreviewAdapter = createAdapter();
    this.viewPageAdapter = picturePreviewAdapter;
    picturePreviewAdapter.setData(paramArrayList);
    this.viewPageAdapter.setOnPreviewEventListener(new MyOnPreviewEventListener());
    this.viewPager.setOrientation(0);
    this.viewPager.setAdapter((RecyclerView.Adapter)this.viewPageAdapter);
    this.selectorConfig.selectedPreviewResult.clear();
    if (paramArrayList.size() != 0 && this.curPosition < paramArrayList.size()) {
      int i = this.curPosition;
      if (i >= 0) {
        boolean bool;
        LocalMedia localMedia = paramArrayList.get(i);
        PreviewBottomNavBar previewBottomNavBar = this.bottomNarBar;
        if (PictureMimeType.isHasVideo(localMedia.getMimeType()) || PictureMimeType.isHasAudio(localMedia.getMimeType())) {
          bool = true;
        } else {
          bool = false;
        } 
        previewBottomNavBar.isDisplayEditor(bool);
        this.tvSelected.setSelected(this.selectorConfig.getSelectedResult().contains(paramArrayList.get(this.viewPager.getCurrentItem())));
        this.viewPager.registerOnPageChangeCallback(this.pageChangeCallback);
        this.viewPager.setPageTransformer((ViewPager2.PageTransformer)new MarginPageTransformer(DensityUtil.dip2px(getAppContext(), 3.0F)));
        this.viewPager.setCurrentItem(this.curPosition, false);
        sendChangeSubSelectPositionEvent(false);
        notifySelectNumberStyle(paramArrayList.get(this.curPosition));
        startZoomEffect(localMedia);
        return;
      } 
    } 
    onKeyBackFragmentFinish();
  }
  
  private boolean isHasMagicalEffect() {
    boolean bool;
    if (!this.isInternalBottomPreview && this.selectorConfig.isPreviewZoomEffect) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  private boolean isPlaying() {
    boolean bool;
    PicturePreviewAdapter picturePreviewAdapter = this.viewPageAdapter;
    if (picturePreviewAdapter != null && picturePreviewAdapter.isPlaying(this.viewPager.getCurrentItem())) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  private void loadMoreData() {
    this.mPage++;
    if (this.selectorConfig.loaderDataEngine != null) {
      this.selectorConfig.loaderDataEngine.loadMoreMediaData(getContext(), this.mBucketId, this.mPage, this.selectorConfig.pageSize, this.selectorConfig.pageSize, new OnQueryDataResultListener<LocalMedia>() {
            final PictureSelectorPreviewFragment this$0;
            
            public void onComplete(ArrayList<LocalMedia> param1ArrayList, boolean param1Boolean) {
              PictureSelectorPreviewFragment.this.handleMoreData(param1ArrayList, param1Boolean);
            }
          });
    } else {
      this.mLoader.loadPageMediaData(this.mBucketId, this.mPage, this.selectorConfig.pageSize, new OnQueryDataResultListener<LocalMedia>() {
            final PictureSelectorPreviewFragment this$0;
            
            public void onComplete(ArrayList<LocalMedia> param1ArrayList, boolean param1Boolean) {
              PictureSelectorPreviewFragment.this.handleMoreData(param1ArrayList, param1Boolean);
            }
          });
    } 
  }
  
  public static PictureSelectorPreviewFragment newInstance() {
    PictureSelectorPreviewFragment pictureSelectorPreviewFragment = new PictureSelectorPreviewFragment();
    pictureSelectorPreviewFragment.setArguments(new Bundle());
    return pictureSelectorPreviewFragment;
  }
  
  private void notifyGallerySelectMedia(LocalMedia paramLocalMedia) {
    if (this.mGalleryAdapter != null && this.selectorConfig.selectorStyle.getSelectMainStyle().isPreviewDisplaySelectGallery())
      this.mGalleryAdapter.isSelectMedia(paramLocalMedia); 
  }
  
  private void notifyPreviewGalleryData(boolean paramBoolean, LocalMedia paramLocalMedia) {
    if (this.mGalleryAdapter != null && this.selectorConfig.selectorStyle.getSelectMainStyle().isPreviewDisplaySelectGallery()) {
      if (this.mGalleryRecycle.getVisibility() == 4)
        this.mGalleryRecycle.setVisibility(0); 
      if (paramBoolean) {
        if (this.selectorConfig.selectionMode == 1)
          this.mGalleryAdapter.clear(); 
        this.mGalleryAdapter.addGalleryData(paramLocalMedia);
        this.mGalleryRecycle.smoothScrollToPosition(this.mGalleryAdapter.getItemCount() - 1);
      } else {
        this.mGalleryAdapter.removeGalleryData(paramLocalMedia);
        if (this.selectorConfig.getSelectCount() == 0)
          this.mGalleryRecycle.setVisibility(4); 
      } 
    } 
  }
  
  private void onExternalLongPressDownload(final LocalMedia media) {
    if (this.selectorConfig.onExternalPreviewEventListener != null && !this.selectorConfig.onExternalPreviewEventListener.onLongPressDownload(getContext(), media)) {
      String str;
      if (PictureMimeType.isHasAudio(media.getMimeType()) || PictureMimeType.isUrlHasAudio(media.getAvailablePath())) {
        str = getString(R.string.ps_prompt_audio_content);
      } else if (PictureMimeType.isHasVideo(media.getMimeType()) || PictureMimeType.isUrlHasVideo(media.getAvailablePath())) {
        str = getString(R.string.ps_prompt_video_content);
      } else {
        str = getString(R.string.ps_prompt_image_content);
      } 
      PictureCommonDialog.showDialog(getContext(), getString(R.string.ps_prompt), str).setOnDialogEventListener(new PictureCommonDialog.OnDialogEventListener() {
            final PictureSelectorPreviewFragment this$0;
            
            final LocalMedia val$media;
            
            public void onConfirm() {
              String str = media.getAvailablePath();
              if (PictureMimeType.isHasHttp(str))
                PictureSelectorPreviewFragment.this.showLoading(); 
              DownloadFileUtils.saveLocalFile(PictureSelectorPreviewFragment.this.getContext(), str, media.getMimeType(), new OnCallbackListener<String>() {
                    final PictureSelectorPreviewFragment.null this$1;
                    
                    public void onCall(String param2String) {
                      PictureSelectorPreviewFragment.this.dismissLoading();
                      if (TextUtils.isEmpty(param2String)) {
                        if (PictureMimeType.isHasAudio(media.getMimeType())) {
                          param2String = PictureSelectorPreviewFragment.this.getString(R.string.ps_save_audio_error);
                        } else if (PictureMimeType.isHasVideo(media.getMimeType())) {
                          param2String = PictureSelectorPreviewFragment.this.getString(R.string.ps_save_video_error);
                        } else {
                          param2String = PictureSelectorPreviewFragment.this.getString(R.string.ps_save_image_error);
                        } 
                        ToastUtils.showToast(PictureSelectorPreviewFragment.this.getContext(), param2String);
                      } else {
                        new PictureMediaScannerConnection((Context)PictureSelectorPreviewFragment.this.getActivity(), param2String);
                        ToastUtils.showToast(PictureSelectorPreviewFragment.this.getContext(), PictureSelectorPreviewFragment.this.getString(R.string.ps_save_success) + "\n" + param2String);
                      } 
                    }
                  });
            }
          });
    } 
  }
  
  private void onKeyDownBackToMin() {
    if (!ActivityCompatHelper.isDestroy((Activity)getActivity()))
      if (this.isExternalPreview) {
        if (this.selectorConfig.isPreviewZoomEffect) {
          this.magicalView.backToMin();
        } else {
          onExitPictureSelector();
        } 
      } else if (this.isInternalBottomPreview) {
        onBackCurrentFragment();
      } else if (this.selectorConfig.isPreviewZoomEffect) {
        this.magicalView.backToMin();
      } else {
        onBackCurrentFragment();
      }  
  }
  
  private void previewFullScreenMode() {
    float f2;
    float f3;
    final boolean isAnimInit;
    if (this.isAnimationStart)
      return; 
    float f1 = this.titleBar.getTranslationY();
    float f4 = 0.0F;
    if (f1 == 0.0F) {
      bool = true;
    } else {
      bool = false;
    } 
    AnimatorSet animatorSet = new AnimatorSet();
    if (bool) {
      f1 = 0.0F;
    } else {
      f1 = -this.titleBar.getHeight();
    } 
    if (bool) {
      f2 = -this.titleBar.getHeight();
    } else {
      f2 = 0.0F;
    } 
    if (bool) {
      f3 = 1.0F;
    } else {
      f3 = 0.0F;
    } 
    if (!bool)
      f4 = 1.0F; 
    for (byte b = 0; b < this.mAnimViews.size(); b++) {
      View view = this.mAnimViews.get(b);
      animatorSet.playTogether(new Animator[] { (Animator)ObjectAnimator.ofFloat(view, "alpha", new float[] { f3, f4 }) });
      if (view instanceof TitleBar)
        animatorSet.playTogether(new Animator[] { (Animator)ObjectAnimator.ofFloat(view, "translationY", new float[] { f1, f2 }) }); 
    } 
    animatorSet.setDuration(350L);
    animatorSet.start();
    this.isAnimationStart = true;
    animatorSet.addListener((Animator.AnimatorListener)new AnimatorListenerAdapter() {
          final PictureSelectorPreviewFragment this$0;
          
          final boolean val$isAnimInit;
          
          public void onAnimationEnd(Animator param1Animator) {
            PictureSelectorPreviewFragment.this.isAnimationStart = false;
            if (SdkVersionUtils.isP() && PictureSelectorPreviewFragment.this.isAdded()) {
              Window window = PictureSelectorPreviewFragment.this.requireActivity().getWindow();
              WindowManager.LayoutParams layoutParams = window.getAttributes();
              if (isAnimInit) {
                layoutParams.flags |= 0x400;
                layoutParams.layoutInDisplayCutoutMode = 1;
                window.setAttributes(layoutParams);
                window.addFlags(512);
              } else {
                layoutParams.flags &= 0xFFFFFBFF;
                window.setAttributes(layoutParams);
                window.clearFlags(512);
              } 
            } 
          }
        });
    if (bool) {
      showFullScreenStatusBar();
    } else {
      hideFullScreenStatusBar();
    } 
  }
  
  private void resumePausePlay() {
    PicturePreviewAdapter picturePreviewAdapter = this.viewPageAdapter;
    if (picturePreviewAdapter != null) {
      BasePreviewHolder basePreviewHolder = picturePreviewAdapter.getCurrentHolder(this.viewPager.getCurrentItem());
      if (basePreviewHolder != null)
        basePreviewHolder.resumePausePlay(); 
    } 
  }
  
  private void setMagicalViewBackgroundColor() {
    SelectMainStyle selectMainStyle = this.selectorConfig.selectorStyle.getSelectMainStyle();
    if (StyleUtils.checkStyleValidity(selectMainStyle.getPreviewBackgroundColor())) {
      this.magicalView.setBackgroundColor(selectMainStyle.getPreviewBackgroundColor());
    } else {
      if (this.selectorConfig.chooseMode != SelectMimeType.ofAudio()) {
        ArrayList<LocalMedia> arrayList = this.mData;
        if (arrayList != null && arrayList.size() > 0 && PictureMimeType.isHasAudio(((LocalMedia)this.mData.get(0)).getMimeType()))
          this.magicalView.setBackgroundColor(ContextCompat.getColor(getContext(), R.color.ps_color_white)); 
        this.magicalView.setBackgroundColor(ContextCompat.getColor(getContext(), R.color.ps_color_black));
        return;
      } 
      this.magicalView.setBackgroundColor(ContextCompat.getColor(getContext(), R.color.ps_color_white));
    } 
  }
  
  private void setMagicalViewParams(int paramInt1, int paramInt2, int paramInt3) {
    this.magicalView.changeRealScreenHeight(paramInt1, paramInt2, true);
    int i = paramInt3;
    if (this.isShowCamera)
      i = paramInt3 + 1; 
    ViewParams viewParams = BuildRecycleItemViewParams.getItemViewParams(i);
    if (viewParams == null || paramInt1 == 0 || paramInt2 == 0) {
      this.magicalView.setViewParams(0, 0, 0, 0, paramInt1, paramInt2);
      return;
    } 
    this.magicalView.setViewParams(viewParams.left, viewParams.top, viewParams.width, viewParams.height, paramInt1, paramInt2);
  }
  
  private void showFullScreenStatusBar() {
    for (byte b = 0; b < this.mAnimViews.size(); b++)
      ((View)this.mAnimViews.get(b)).setEnabled(false); 
    this.bottomNarBar.getEditor().setEnabled(false);
  }
  
  private void start(final int[] size) {
    int i;
    MagicalView magicalView = this.magicalView;
    boolean bool = false;
    magicalView.changeRealScreenHeight(size[0], size[1], false);
    if (this.isShowCamera) {
      i = this.curPosition + 1;
    } else {
      i = this.curPosition;
    } 
    ViewParams viewParams = BuildRecycleItemViewParams.getItemViewParams(i);
    if (viewParams == null || (size[0] == 0 && size[1] == 0)) {
      this.viewPager.post(new Runnable() {
            final PictureSelectorPreviewFragment this$0;
            
            final int[] val$size;
            
            public void run() {
              MagicalView magicalView = PictureSelectorPreviewFragment.this.magicalView;
              int[] arrayOfInt = size;
              magicalView.startNormal(arrayOfInt[0], arrayOfInt[1], false);
            }
          });
      this.magicalView.setBackgroundAlpha(1.0F);
      for (i = bool; i < this.mAnimViews.size(); i++)
        ((View)this.mAnimViews.get(i)).setAlpha(1.0F); 
    } else {
      this.magicalView.setViewParams(viewParams.left, viewParams.top, viewParams.width, viewParams.height, size[0], size[1]);
      this.magicalView.start(false);
    } 
    ObjectAnimator.ofFloat(this.viewPager, "alpha", new float[] { 0.0F, 1.0F }).setDuration(50L).start();
  }
  
  private void startAutoVideoPlay(final int position) {
    this.viewPager.post(new Runnable() {
          final PictureSelectorPreviewFragment this$0;
          
          final int val$position;
          
          public void run() {
            PictureSelectorPreviewFragment.this.viewPageAdapter.startAutoVideoPlay(position);
          }
        });
  }
  
  public void addAminViews(View... paramVarArgs) {
    Collections.addAll(this.mAnimViews, paramVarArgs);
  }
  
  protected PicturePreviewAdapter createAdapter() {
    return new PicturePreviewAdapter(this.selectorConfig);
  }
  
  public PicturePreviewAdapter getAdapter() {
    return this.viewPageAdapter;
  }
  
  public String getFragmentTag() {
    return TAG;
  }
  
  public int getResourceId() {
    int i = InjectResourceSource.getLayoutResource(getContext(), 2, this.selectorConfig);
    return (i != 0) ? i : R.layout.ps_fragment_preview;
  }
  
  public ViewPager2 getViewPager2() {
    return this.viewPager;
  }
  
  protected void initPreviewSelectGallery(ViewGroup paramViewGroup) {
    SelectMainStyle selectMainStyle = this.selectorConfig.selectorStyle.getSelectMainStyle();
    if (selectMainStyle.isPreviewDisplaySelectGallery()) {
      this.mGalleryRecycle = new RecyclerView(getContext());
      if (StyleUtils.checkStyleValidity(selectMainStyle.getAdapterPreviewGalleryBackgroundResource())) {
        this.mGalleryRecycle.setBackgroundResource(selectMainStyle.getAdapterPreviewGalleryBackgroundResource());
      } else {
        this.mGalleryRecycle.setBackgroundResource(R.drawable.ps_preview_gallery_bg);
      } 
      paramViewGroup.addView((View)this.mGalleryRecycle);
      ViewGroup.LayoutParams layoutParams = this.mGalleryRecycle.getLayoutParams();
      if (layoutParams instanceof ConstraintLayout.LayoutParams) {
        ConstraintLayout.LayoutParams layoutParams1 = (ConstraintLayout.LayoutParams)layoutParams;
        layoutParams1.width = -1;
        layoutParams1.height = -2;
        layoutParams1.bottomToTop = R.id.bottom_nar_bar;
        layoutParams1.startToStart = 0;
        layoutParams1.endToEnd = 0;
      } 
      WrapContentLinearLayoutManager wrapContentLinearLayoutManager = new WrapContentLinearLayoutManager(getContext()) {
          final PictureSelectorPreviewFragment this$0;
          
          public void smoothScrollToPosition(RecyclerView param1RecyclerView, RecyclerView.State param1State, int param1Int) {
            super.smoothScrollToPosition(param1RecyclerView, param1State, param1Int);
            LinearSmoothScroller linearSmoothScroller = new LinearSmoothScroller(param1RecyclerView.getContext()) {
                final PictureSelectorPreviewFragment.null this$1;
                
                protected float calculateSpeedPerPixel(DisplayMetrics param2DisplayMetrics) {
                  return 300.0F / param2DisplayMetrics.densityDpi;
                }
              };
            linearSmoothScroller.setTargetPosition(param1Int);
            startSmoothScroll((RecyclerView.SmoothScroller)linearSmoothScroller);
          }
        };
      RecyclerView.ItemAnimator itemAnimator = this.mGalleryRecycle.getItemAnimator();
      if (itemAnimator != null)
        ((SimpleItemAnimator)itemAnimator).setSupportsChangeAnimations(false); 
      if (this.mGalleryRecycle.getItemDecorationCount() == 0)
        this.mGalleryRecycle.addItemDecoration((RecyclerView.ItemDecoration)new HorizontalItemDecoration(2147483647, DensityUtil.dip2px(getContext(), 6.0F))); 
      wrapContentLinearLayoutManager.setOrientation(0);
      this.mGalleryRecycle.setLayoutManager((RecyclerView.LayoutManager)wrapContentLinearLayoutManager);
      if (this.selectorConfig.getSelectCount() > 0)
        this.mGalleryRecycle.setLayoutAnimation(AnimationUtils.loadLayoutAnimation(getContext(), R.anim.ps_anim_layout_fall_enter)); 
      this.mGalleryAdapter = new PreviewGalleryAdapter(this.selectorConfig, this.isInternalBottomPreview);
      notifyGallerySelectMedia(this.mData.get(this.curPosition));
      this.mGalleryRecycle.setAdapter((RecyclerView.Adapter)this.mGalleryAdapter);
      this.mGalleryAdapter.setItemClickListener(new PreviewGalleryAdapter.OnItemClickListener() {
            final PictureSelectorPreviewFragment this$0;
            
            public void onItemClick(final int newPosition, LocalMedia param1LocalMedia, View param1View) {
              String str;
              if (newPosition == -1)
                return; 
              if (TextUtils.isEmpty(PictureSelectorPreviewFragment.this.selectorConfig.defaultAlbumName)) {
                str = PictureSelectorPreviewFragment.this.getString(R.string.ps_camera_roll);
              } else {
                str = PictureSelectorPreviewFragment.this.selectorConfig.defaultAlbumName;
              } 
              if (PictureSelectorPreviewFragment.this.isInternalBottomPreview || TextUtils.equals(PictureSelectorPreviewFragment.this.currentAlbum, str) || TextUtils.equals(param1LocalMedia.getParentFolderName(), PictureSelectorPreviewFragment.this.currentAlbum)) {
                if (!PictureSelectorPreviewFragment.this.isInternalBottomPreview)
                  if (PictureSelectorPreviewFragment.this.isShowCamera) {
                    newPosition = param1LocalMedia.position - 1;
                  } else {
                    newPosition = param1LocalMedia.position;
                  }  
                if (newPosition == PictureSelectorPreviewFragment.this.viewPager.getCurrentItem() && param1LocalMedia.isChecked())
                  return; 
                LocalMedia localMedia = PictureSelectorPreviewFragment.this.viewPageAdapter.getItem(newPosition);
                if (localMedia != null && (!TextUtils.equals(param1LocalMedia.getPath(), localMedia.getPath()) || param1LocalMedia.getId() != localMedia.getId()))
                  return; 
                if (PictureSelectorPreviewFragment.this.viewPager.getAdapter() != null) {
                  PictureSelectorPreviewFragment.this.viewPager.setAdapter(null);
                  PictureSelectorPreviewFragment.this.viewPager.setAdapter((RecyclerView.Adapter)PictureSelectorPreviewFragment.this.viewPageAdapter);
                } 
                PictureSelectorPreviewFragment.this.viewPager.setCurrentItem(newPosition, false);
                PictureSelectorPreviewFragment.this.notifyGallerySelectMedia(param1LocalMedia);
                PictureSelectorPreviewFragment.this.viewPager.post(new Runnable() {
                      final PictureSelectorPreviewFragment.null this$1;
                      
                      final int val$newPosition;
                      
                      public void run() {
                        if (PictureSelectorPreviewFragment.this.selectorConfig.isPreviewZoomEffect)
                          PictureSelectorPreviewFragment.this.viewPageAdapter.setVideoPlayButtonUI(newPosition); 
                      }
                    });
              } 
            }
          });
      if (this.selectorConfig.getSelectCount() > 0) {
        this.mGalleryRecycle.setVisibility(0);
      } else {
        this.mGalleryRecycle.setVisibility(4);
      } 
      addAminViews(new View[] { (View)this.mGalleryRecycle });
      final ItemTouchHelper mItemTouchHelper = new ItemTouchHelper(new ItemTouchHelper.Callback() {
            final PictureSelectorPreviewFragment this$0;
            
            public void clearView(RecyclerView param1RecyclerView, RecyclerView.ViewHolder param1ViewHolder) {
              param1ViewHolder.itemView.setAlpha(1.0F);
              boolean bool = PictureSelectorPreviewFragment.this.needScaleSmall;
              byte b = 0;
              if (bool) {
                PictureSelectorPreviewFragment.this.needScaleSmall = false;
                AnimatorSet animatorSet = new AnimatorSet();
                animatorSet.playTogether(new Animator[] { (Animator)ObjectAnimator.ofFloat(param1ViewHolder.itemView, "scaleX", new float[] { 1.1F, 1.0F }), (Animator)ObjectAnimator.ofFloat(param1ViewHolder.itemView, "scaleY", new float[] { 1.1F, 1.0F }) });
                animatorSet.setInterpolator((TimeInterpolator)new LinearInterpolator());
                animatorSet.setDuration(50L);
                animatorSet.start();
                animatorSet.addListener((Animator.AnimatorListener)new AnimatorListenerAdapter() {
                      final PictureSelectorPreviewFragment.null this$1;
                      
                      public void onAnimationEnd(Animator param2Animator) {
                        PictureSelectorPreviewFragment.this.needScaleBig = true;
                      }
                    });
              } 
              super.clearView(param1RecyclerView, param1ViewHolder);
              PictureSelectorPreviewFragment.this.mGalleryAdapter.notifyItemChanged(param1ViewHolder.getAbsoluteAdapterPosition());
              if (PictureSelectorPreviewFragment.this.isInternalBottomPreview) {
                int i = PictureSelectorPreviewFragment.this.mGalleryAdapter.getLastCheckPosition();
                if (PictureSelectorPreviewFragment.this.viewPager.getCurrentItem() != i && i != -1) {
                  if (PictureSelectorPreviewFragment.this.viewPager.getAdapter() != null) {
                    PictureSelectorPreviewFragment.this.viewPager.setAdapter(null);
                    PictureSelectorPreviewFragment.this.viewPager.setAdapter((RecyclerView.Adapter)PictureSelectorPreviewFragment.this.viewPageAdapter);
                  } 
                  PictureSelectorPreviewFragment.this.viewPager.setCurrentItem(i, false);
                } 
              } 
              if (PictureSelectorPreviewFragment.this.selectorConfig.selectorStyle.getSelectMainStyle().isSelectNumberStyle() && !ActivityCompatHelper.isDestroy((Activity)PictureSelectorPreviewFragment.this.getActivity())) {
                List<Fragment> list = PictureSelectorPreviewFragment.this.getActivity().getSupportFragmentManager().getFragments();
                while (b < list.size()) {
                  Fragment fragment = list.get(b);
                  if (fragment instanceof PictureCommonFragment)
                    ((PictureCommonFragment)fragment).sendChangeSubSelectPositionEvent(true); 
                  b++;
                } 
              } 
            }
            
            public long getAnimationDuration(RecyclerView param1RecyclerView, int param1Int, float param1Float1, float param1Float2) {
              return super.getAnimationDuration(param1RecyclerView, param1Int, param1Float1, param1Float2);
            }
            
            public int getMovementFlags(RecyclerView param1RecyclerView, RecyclerView.ViewHolder param1ViewHolder) {
              param1ViewHolder.itemView.setAlpha(0.7F);
              return makeMovementFlags(12, 0);
            }
            
            public boolean isLongPressDragEnabled() {
              return true;
            }
            
            public void onChildDraw(Canvas param1Canvas, RecyclerView param1RecyclerView, RecyclerView.ViewHolder param1ViewHolder, float param1Float1, float param1Float2, int param1Int, boolean param1Boolean) {
              if (PictureSelectorPreviewFragment.this.needScaleBig) {
                PictureSelectorPreviewFragment.this.needScaleBig = false;
                AnimatorSet animatorSet = new AnimatorSet();
                animatorSet.playTogether(new Animator[] { (Animator)ObjectAnimator.ofFloat(param1ViewHolder.itemView, "scaleX", new float[] { 1.0F, 1.1F }), (Animator)ObjectAnimator.ofFloat(param1ViewHolder.itemView, "scaleY", new float[] { 1.0F, 1.1F }) });
                animatorSet.setDuration(50L);
                animatorSet.setInterpolator((TimeInterpolator)new LinearInterpolator());
                animatorSet.start();
                animatorSet.addListener((Animator.AnimatorListener)new AnimatorListenerAdapter() {
                      final PictureSelectorPreviewFragment.null this$1;
                      
                      public void onAnimationEnd(Animator param2Animator) {
                        PictureSelectorPreviewFragment.this.needScaleSmall = true;
                      }
                    });
              } 
              super.onChildDraw(param1Canvas, param1RecyclerView, param1ViewHolder, param1Float1, param1Float2, param1Int, param1Boolean);
            }
            
            public boolean onMove(RecyclerView param1RecyclerView, RecyclerView.ViewHolder param1ViewHolder1, RecyclerView.ViewHolder param1ViewHolder2) {
              try {
                int i = param1ViewHolder1.getAbsoluteAdapterPosition();
                int j = param1ViewHolder2.getAbsoluteAdapterPosition();
                if (i < j) {
                  int k;
                  for (k = i; k < j; k = m) {
                    List<?> list = PictureSelectorPreviewFragment.this.mGalleryAdapter.getData();
                    int m = k + 1;
                    Collections.swap(list, k, m);
                    Collections.swap(PictureSelectorPreviewFragment.this.selectorConfig.getSelectedResult(), k, m);
                    if (PictureSelectorPreviewFragment.this.isInternalBottomPreview)
                      Collections.swap(PictureSelectorPreviewFragment.this.mData, k, m); 
                  } 
                } else {
                  for (int k = i; k > j; k--) {
                    List<?> list = PictureSelectorPreviewFragment.this.mGalleryAdapter.getData();
                    int m = k - 1;
                    Collections.swap(list, k, m);
                    Collections.swap(PictureSelectorPreviewFragment.this.selectorConfig.getSelectedResult(), k, m);
                    if (PictureSelectorPreviewFragment.this.isInternalBottomPreview)
                      Collections.swap(PictureSelectorPreviewFragment.this.mData, k, m); 
                  } 
                } 
                PictureSelectorPreviewFragment.this.mGalleryAdapter.notifyItemMoved(i, j);
              } catch (Exception exception) {
                exception.printStackTrace();
              } 
              return true;
            }
            
            public void onSelectedChanged(RecyclerView.ViewHolder param1ViewHolder, int param1Int) {
              super.onSelectedChanged(param1ViewHolder, param1Int);
            }
            
            public void onSwiped(RecyclerView.ViewHolder param1ViewHolder, int param1Int) {}
          });
      itemTouchHelper.attachToRecyclerView(this.mGalleryRecycle);
      this.mGalleryAdapter.setItemLongClickListener(new PreviewGalleryAdapter.OnItemLongClickListener() {
            final PictureSelectorPreviewFragment this$0;
            
            final ItemTouchHelper val$mItemTouchHelper;
            
            public void onItemLongClick(RecyclerView.ViewHolder param1ViewHolder, int param1Int, View param1View) {
              ((Vibrator)PictureSelectorPreviewFragment.this.getActivity().getSystemService("vibrator")).vibrate(50L);
              if (PictureSelectorPreviewFragment.this.mGalleryAdapter.getItemCount() != PictureSelectorPreviewFragment.this.selectorConfig.maxSelectNum) {
                mItemTouchHelper.startDrag(param1ViewHolder);
                return;
              } 
              if (param1ViewHolder.getLayoutPosition() != PictureSelectorPreviewFragment.this.mGalleryAdapter.getItemCount() - 1)
                mItemTouchHelper.startDrag(param1ViewHolder); 
            }
          });
    } 
  }
  
  protected boolean isSelected(LocalMedia paramLocalMedia) {
    return this.selectorConfig.getSelectedResult().contains(paramLocalMedia);
  }
  
  public void notifySelectNumberStyle(LocalMedia paramLocalMedia) {
    if (this.selectorConfig.selectorStyle.getSelectMainStyle().isPreviewSelectNumberStyle() && this.selectorConfig.selectorStyle.getSelectMainStyle().isSelectNumberStyle()) {
      this.tvSelected.setText("");
      for (byte b = 0; b < this.selectorConfig.getSelectCount(); b++) {
        LocalMedia localMedia = this.selectorConfig.getSelectedResult().get(b);
        if (TextUtils.equals(localMedia.getPath(), paramLocalMedia.getPath()) || localMedia.getId() == paramLocalMedia.getId()) {
          paramLocalMedia.setNum(localMedia.getNum());
          localMedia.setPosition(paramLocalMedia.getPosition());
          this.tvSelected.setText(ValueOf.toString(Integer.valueOf(paramLocalMedia.getNum())));
        } 
      } 
    } 
  }
  
  public void onCheckOriginalChange() {
    this.bottomNarBar.setOriginalCheck();
  }
  
  public void onConfigurationChanged(Configuration paramConfiguration) {
    super.onConfigurationChanged(paramConfiguration);
    if (isHasMagicalEffect()) {
      int j = this.mData.size();
      int i = this.curPosition;
      if (j > i) {
        LocalMedia localMedia = this.mData.get(i);
        if (PictureMimeType.isHasVideo(localMedia.getMimeType())) {
          getVideoRealSizeFromMedia(localMedia, false, new OnCallbackListener<int[]>() {
                final PictureSelectorPreviewFragment this$0;
                
                public void onCall(int[] param1ArrayOfint) {
                  PictureSelectorPreviewFragment.this.changeViewParams(param1ArrayOfint);
                }
              });
        } else {
          getImageRealSizeFromMedia(localMedia, false, new OnCallbackListener<int[]>() {
                final PictureSelectorPreviewFragment this$0;
                
                public void onCall(int[] param1ArrayOfint) {
                  PictureSelectorPreviewFragment.this.changeViewParams(param1ArrayOfint);
                }
              });
        } 
      } 
    } 
  }
  
  public Animation onCreateAnimation(int paramInt1, boolean paramBoolean, int paramInt2) {
    if (isHasMagicalEffect())
      return null; 
    PictureWindowAnimationStyle pictureWindowAnimationStyle = this.selectorConfig.selectorStyle.getWindowAnimationStyle();
    if (pictureWindowAnimationStyle.activityPreviewEnterAnimation != 0 && pictureWindowAnimationStyle.activityPreviewExitAnimation != 0) {
      FragmentActivity fragmentActivity = getActivity();
      if (paramBoolean) {
        paramInt1 = pictureWindowAnimationStyle.activityPreviewEnterAnimation;
      } else {
        paramInt1 = pictureWindowAnimationStyle.activityPreviewExitAnimation;
      } 
      Animation animation = AnimationUtils.loadAnimation((Context)fragmentActivity, paramInt1);
      if (paramBoolean) {
        onEnterFragment();
      } else {
        onExitFragment();
      } 
      return animation;
    } 
    return super.onCreateAnimation(paramInt1, paramBoolean, paramInt2);
  }
  
  public void onCreateLoader() {
    if (this.isExternalPreview)
      return; 
    if (this.selectorConfig.loaderFactory != null) {
      this.mLoader = this.selectorConfig.loaderFactory.onCreateLoader();
      if (this.mLoader == null)
        throw new NullPointerException("No available " + IBridgeMediaLoader.class + " loader found"); 
    } else {
      LocalMediaLoader localMediaLoader;
      if (this.selectorConfig.isPageStrategy) {
        LocalMediaPageLoader localMediaPageLoader = new LocalMediaPageLoader(getAppContext(), this.selectorConfig);
      } else {
        localMediaLoader = new LocalMediaLoader(getAppContext(), this.selectorConfig);
      } 
      this.mLoader = (IBridgeMediaLoader)localMediaLoader;
    } 
  }
  
  public void onDestroy() {
    PicturePreviewAdapter picturePreviewAdapter = this.viewPageAdapter;
    if (picturePreviewAdapter != null)
      picturePreviewAdapter.destroy(); 
    ViewPager2 viewPager2 = this.viewPager;
    if (viewPager2 != null)
      viewPager2.unregisterOnPageChangeCallback(this.pageChangeCallback); 
    super.onDestroy();
  }
  
  public void onEditMedia(Intent paramIntent) {
    if (this.mData.size() > this.viewPager.getCurrentItem()) {
      String str;
      LocalMedia localMedia = this.mData.get(this.viewPager.getCurrentItem());
      Uri uri = Crop.getOutput(paramIntent);
      if (uri != null) {
        str = uri.getPath();
      } else {
        str = "";
      } 
      localMedia.setCutPath(str);
      localMedia.setCropImageWidth(Crop.getOutputImageWidth(paramIntent));
      localMedia.setCropImageHeight(Crop.getOutputImageHeight(paramIntent));
      localMedia.setCropOffsetX(Crop.getOutputImageOffsetX(paramIntent));
      localMedia.setCropOffsetY(Crop.getOutputImageOffsetY(paramIntent));
      localMedia.setCropResultAspectRatio(Crop.getOutputCropAspectRatio(paramIntent));
      localMedia.setCut(TextUtils.isEmpty(localMedia.getCutPath()) ^ true);
      localMedia.setCustomData(Crop.getOutputCustomExtraData(paramIntent));
      localMedia.setEditorImage(localMedia.isCut());
      localMedia.setSandboxPath(localMedia.getCutPath());
      if (this.selectorConfig.getSelectedResult().contains(localMedia)) {
        LocalMedia localMedia1 = localMedia.getCompareLocalMedia();
        if (localMedia1 != null) {
          localMedia1.setCutPath(localMedia.getCutPath());
          localMedia1.setCut(localMedia.isCut());
          localMedia1.setEditorImage(localMedia.isEditorImage());
          localMedia1.setCustomData(localMedia.getCustomData());
          localMedia1.setSandboxPath(localMedia.getCutPath());
          localMedia1.setCropImageWidth(Crop.getOutputImageWidth(paramIntent));
          localMedia1.setCropImageHeight(Crop.getOutputImageHeight(paramIntent));
          localMedia1.setCropOffsetX(Crop.getOutputImageOffsetX(paramIntent));
          localMedia1.setCropOffsetY(Crop.getOutputImageOffsetY(paramIntent));
          localMedia1.setCropResultAspectRatio(Crop.getOutputCropAspectRatio(paramIntent));
        } 
        sendFixedSelectedChangeEvent(localMedia);
      } else {
        confirmSelect(localMedia, false);
      } 
      this.viewPageAdapter.notifyItemChanged(this.viewPager.getCurrentItem());
      notifyGallerySelectMedia(localMedia);
    } 
  }
  
  public void onExitFragment() {
    if (this.selectorConfig.isPreviewFullScreenMode)
      hideFullScreenStatusBar(); 
  }
  
  protected void onExitPictureSelector() {
    PicturePreviewAdapter picturePreviewAdapter = this.viewPageAdapter;
    if (picturePreviewAdapter != null)
      picturePreviewAdapter.destroy(); 
    super.onExitPictureSelector();
  }
  
  public void onKeyBackFragmentFinish() {
    onKeyDownBackToMin();
  }
  
  protected void onMojitoBackgroundAlpha(float paramFloat) {
    for (byte b = 0; b < this.mAnimViews.size(); b++) {
      if (!(this.mAnimViews.get(b) instanceof TitleBar))
        ((View)this.mAnimViews.get(b)).setAlpha(paramFloat); 
    } 
  }
  
  protected void onMojitoBeginAnimComplete(MagicalView paramMagicalView, boolean paramBoolean) {
    int i;
    int j;
    BasePreviewHolder basePreviewHolder = this.viewPageAdapter.getCurrentHolder(this.viewPager.getCurrentItem());
    if (basePreviewHolder == null)
      return; 
    LocalMedia localMedia = this.mData.get(this.viewPager.getCurrentItem());
    if (localMedia.isCut() && localMedia.getCropImageWidth() > 0 && localMedia.getCropImageHeight() > 0) {
      j = localMedia.getCropImageWidth();
      i = localMedia.getCropImageHeight();
    } else {
      j = localMedia.getWidth();
      i = localMedia.getHeight();
    } 
    if (MediaUtils.isLongImage(j, i)) {
      basePreviewHolder.coverImageView.setScaleType(ImageView.ScaleType.CENTER_CROP);
    } else {
      basePreviewHolder.coverImageView.setScaleType(ImageView.ScaleType.FIT_CENTER);
    } 
    if (basePreviewHolder instanceof PreviewVideoHolder) {
      PreviewVideoHolder previewVideoHolder = (PreviewVideoHolder)basePreviewHolder;
      if (this.selectorConfig.isAutoVideoPlay) {
        startAutoVideoPlay(this.viewPager.getCurrentItem());
      } else if (previewVideoHolder.ivPlayButton.getVisibility() == 8 && !isPlaying()) {
        previewVideoHolder.ivPlayButton.setVisibility(0);
      } 
    } 
  }
  
  protected void onMojitoBeginBackMinAnim() {
    BasePreviewHolder basePreviewHolder = this.viewPageAdapter.getCurrentHolder(this.viewPager.getCurrentItem());
    if (basePreviewHolder == null)
      return; 
    if (basePreviewHolder.coverImageView.getVisibility() == 8)
      basePreviewHolder.coverImageView.setVisibility(0); 
    if (basePreviewHolder instanceof PreviewVideoHolder) {
      PreviewVideoHolder previewVideoHolder = (PreviewVideoHolder)basePreviewHolder;
      if (previewVideoHolder.ivPlayButton.getVisibility() == 0)
        previewVideoHolder.ivPlayButton.setVisibility(8); 
    } 
  }
  
  protected void onMojitoBeginBackMinFinish(boolean paramBoolean) {
    int i;
    if (this.isShowCamera) {
      i = this.curPosition + 1;
    } else {
      i = this.curPosition;
    } 
    ViewParams viewParams = BuildRecycleItemViewParams.getItemViewParams(i);
    if (viewParams == null)
      return; 
    BasePreviewHolder basePreviewHolder = this.viewPageAdapter.getCurrentHolder(this.viewPager.getCurrentItem());
    if (basePreviewHolder == null)
      return; 
    (basePreviewHolder.coverImageView.getLayoutParams()).width = viewParams.width;
    (basePreviewHolder.coverImageView.getLayoutParams()).height = viewParams.height;
    basePreviewHolder.coverImageView.setScaleType(ImageView.ScaleType.CENTER_CROP);
  }
  
  protected void onMojitoMagicalViewFinish() {
    if (this.isExternalPreview && isNormalDefaultEnter() && isHasMagicalEffect()) {
      onExitPictureSelector();
    } else {
      onBackCurrentFragment();
    } 
  }
  
  public void onPause() {
    super.onPause();
    if (isPlaying()) {
      resumePausePlay();
      this.isPause = true;
    } 
  }
  
  public void onResume() {
    super.onResume();
    if (this.isPause) {
      resumePausePlay();
      this.isPause = false;
    } 
  }
  
  public void onSaveInstanceState(Bundle paramBundle) {
    super.onSaveInstanceState(paramBundle);
    paramBundle.putInt("com.luck.picture.lib.current_page", this.mPage);
    paramBundle.putLong("com.luck.picture.lib.current_bucketId", this.mBucketId);
    paramBundle.putInt("com.luck.picture.lib.current_preview_position", this.curPosition);
    paramBundle.putInt("com.luck.picture.lib.current_album_total", this.totalNum);
    paramBundle.putBoolean("com.luck.picture.lib.external_preview", this.isExternalPreview);
    paramBundle.putBoolean("com.luck.picture.lib.external_preview_display_delete", this.isDisplayDelete);
    paramBundle.putBoolean("com.luck.picture.lib.display_camera", this.isShowCamera);
    paramBundle.putBoolean("com.luck.picture.lib.bottom_preview", this.isInternalBottomPreview);
    paramBundle.putString("com.luck.picture.lib.current_album_name", this.currentAlbum);
    this.selectorConfig.addSelectedPreviewResult(this.mData);
  }
  
  public void onSelectedChange(boolean paramBoolean, LocalMedia paramLocalMedia) {
    this.tvSelected.setSelected(this.selectorConfig.getSelectedResult().contains(paramLocalMedia));
    this.bottomNarBar.setSelectedChange();
    this.completeSelectView.setSelectedChange(true);
    notifySelectNumberStyle(paramLocalMedia);
    notifyPreviewGalleryData(paramBoolean, paramLocalMedia);
  }
  
  public void onViewCreated(View paramView, Bundle paramBundle) {
    boolean bool;
    super.onViewCreated(paramView, paramBundle);
    reStartSavedInstance(paramBundle);
    if (paramBundle != null) {
      bool = true;
    } else {
      bool = false;
    } 
    this.isSaveInstanceState = bool;
    this.screenWidth = DensityUtil.getRealScreenWidth(getContext());
    this.screenHeight = DensityUtil.getScreenHeight(getContext());
    this.titleBar = (PreviewTitleBar)paramView.findViewById(R.id.title_bar);
    this.tvSelected = (TextView)paramView.findViewById(R.id.ps_tv_selected);
    this.tvSelectedWord = (TextView)paramView.findViewById(R.id.ps_tv_selected_word);
    this.selectClickArea = paramView.findViewById(R.id.select_click_area);
    this.completeSelectView = (CompleteSelectView)paramView.findViewById(R.id.ps_complete_select);
    this.magicalView = (MagicalView)paramView.findViewById(R.id.magical);
    this.viewPager = new ViewPager2(getContext());
    this.bottomNarBar = (PreviewBottomNavBar)paramView.findViewById(R.id.bottom_nar_bar);
    this.magicalView.setMagicalContent((View)this.viewPager);
    setMagicalViewBackgroundColor();
    setMagicalViewAction();
    addAminViews(new View[] { (View)this.titleBar, (View)this.tvSelected, (View)this.tvSelectedWord, this.selectClickArea, (View)this.completeSelectView, (View)this.bottomNarBar });
    onCreateLoader();
    initTitleBar();
    initViewPagerData(this.mData);
    if (this.isExternalPreview) {
      externalPreviewStyle();
    } else {
      initBottomNavBar();
      initPreviewSelectGallery((ViewGroup)paramView);
      initComplete();
    } 
    iniMagicalView();
  }
  
  public void reStartSavedInstance(Bundle paramBundle) {
    if (paramBundle != null) {
      this.mPage = paramBundle.getInt("com.luck.picture.lib.current_page", 1);
      this.mBucketId = paramBundle.getLong("com.luck.picture.lib.current_bucketId", -1L);
      this.curPosition = paramBundle.getInt("com.luck.picture.lib.current_preview_position", this.curPosition);
      this.isShowCamera = paramBundle.getBoolean("com.luck.picture.lib.display_camera", this.isShowCamera);
      this.totalNum = paramBundle.getInt("com.luck.picture.lib.current_album_total", this.totalNum);
      this.isExternalPreview = paramBundle.getBoolean("com.luck.picture.lib.external_preview", this.isExternalPreview);
      this.isDisplayDelete = paramBundle.getBoolean("com.luck.picture.lib.external_preview_display_delete", this.isDisplayDelete);
      this.isInternalBottomPreview = paramBundle.getBoolean("com.luck.picture.lib.bottom_preview", this.isInternalBottomPreview);
      this.currentAlbum = paramBundle.getString("com.luck.picture.lib.current_album_name", "");
      if (this.mData.size() == 0)
        this.mData.addAll(new ArrayList<>(this.selectorConfig.selectedPreviewResult)); 
    } 
  }
  
  public void sendChangeSubSelectPositionEvent(boolean paramBoolean) {
    if (this.selectorConfig.selectorStyle.getSelectMainStyle().isPreviewSelectNumberStyle() && this.selectorConfig.selectorStyle.getSelectMainStyle().isSelectNumberStyle()) {
      byte b = 0;
      while (b < this.selectorConfig.getSelectCount()) {
        LocalMedia localMedia = this.selectorConfig.getSelectedResult().get(b);
        localMedia.setNum(++b);
      } 
    } 
  }
  
  public void setExternalPreviewData(int paramInt1, int paramInt2, ArrayList<LocalMedia> paramArrayList, boolean paramBoolean) {
    this.mData = paramArrayList;
    this.totalNum = paramInt2;
    this.curPosition = paramInt1;
    this.isDisplayDelete = paramBoolean;
    this.isExternalPreview = true;
  }
  
  public void setInternalPreviewData(boolean paramBoolean1, String paramString, boolean paramBoolean2, int paramInt1, int paramInt2, int paramInt3, long paramLong, ArrayList<LocalMedia> paramArrayList) {
    this.mPage = paramInt3;
    this.mBucketId = paramLong;
    this.mData = paramArrayList;
    this.totalNum = paramInt2;
    this.curPosition = paramInt1;
    this.currentAlbum = paramString;
    this.isShowCamera = paramBoolean2;
    this.isInternalBottomPreview = paramBoolean1;
  }
  
  protected void setMagicalViewAction() {
    if (isHasMagicalEffect())
      this.magicalView.setOnMojitoViewCallback(new OnMagicalViewCallback() {
            final PictureSelectorPreviewFragment this$0;
            
            public void onBackgroundAlpha(float param1Float) {
              PictureSelectorPreviewFragment.this.onMojitoBackgroundAlpha(param1Float);
            }
            
            public void onBeginBackMinAnim() {
              PictureSelectorPreviewFragment.this.onMojitoBeginBackMinAnim();
            }
            
            public void onBeginBackMinMagicalFinish(boolean param1Boolean) {
              PictureSelectorPreviewFragment.this.onMojitoBeginBackMinFinish(param1Boolean);
            }
            
            public void onBeginMagicalAnimComplete(MagicalView param1MagicalView, boolean param1Boolean) {
              PictureSelectorPreviewFragment.this.onMojitoBeginAnimComplete(param1MagicalView, param1Boolean);
            }
            
            public void onMagicalViewFinish() {
              PictureSelectorPreviewFragment.this.onMojitoMagicalViewFinish();
            }
          }); 
  }
  
  protected void startZoomEffect(LocalMedia paramLocalMedia) {
    if (!this.isSaveInstanceState && !this.isInternalBottomPreview && this.selectorConfig.isPreviewZoomEffect) {
      this.viewPager.post(new Runnable() {
            final PictureSelectorPreviewFragment this$0;
            
            public void run() {
              PictureSelectorPreviewFragment.this.viewPageAdapter.setCoverScaleType(PictureSelectorPreviewFragment.this.curPosition);
            }
          });
      if (PictureMimeType.isHasVideo(paramLocalMedia.getMimeType())) {
        getVideoRealSizeFromMedia(paramLocalMedia, PictureMimeType.isHasHttp(paramLocalMedia.getAvailablePath()) ^ true, new OnCallbackListener<int[]>() {
              final PictureSelectorPreviewFragment this$0;
              
              public void onCall(int[] param1ArrayOfint) {
                PictureSelectorPreviewFragment.this.start(param1ArrayOfint);
              }
            });
      } else {
        getImageRealSizeFromMedia(paramLocalMedia, PictureMimeType.isHasHttp(paramLocalMedia.getAvailablePath()) ^ true, new OnCallbackListener<int[]>() {
              final PictureSelectorPreviewFragment this$0;
              
              public void onCall(int[] param1ArrayOfint) {
                PictureSelectorPreviewFragment.this.start(param1ArrayOfint);
              }
            });
      } 
    } 
  }
  
  private class MyOnPreviewEventListener implements BasePreviewHolder.OnPreviewEventListener {
    final PictureSelectorPreviewFragment this$0;
    
    private MyOnPreviewEventListener() {}
    
    public void onBackPressed() {
      if (PictureSelectorPreviewFragment.this.selectorConfig.isPreviewFullScreenMode) {
        PictureSelectorPreviewFragment.this.previewFullScreenMode();
      } else if (PictureSelectorPreviewFragment.this.isExternalPreview) {
        if (PictureSelectorPreviewFragment.this.selectorConfig.isPreviewZoomEffect) {
          PictureSelectorPreviewFragment.this.magicalView.backToMin();
        } else {
          PictureSelectorPreviewFragment.this.handleExternalPreviewBack();
        } 
      } else if (!PictureSelectorPreviewFragment.this.isInternalBottomPreview && PictureSelectorPreviewFragment.this.selectorConfig.isPreviewZoomEffect) {
        PictureSelectorPreviewFragment.this.magicalView.backToMin();
      } else {
        PictureSelectorPreviewFragment.this.onBackCurrentFragment();
      } 
    }
    
    public void onLongPressDownload(LocalMedia param1LocalMedia) {
      if (PictureSelectorPreviewFragment.this.selectorConfig.isHidePreviewDownload)
        return; 
      if (PictureSelectorPreviewFragment.this.isExternalPreview)
        PictureSelectorPreviewFragment.this.onExternalLongPressDownload(param1LocalMedia); 
    }
    
    public void onPreviewVideoTitle(String param1String) {
      if (TextUtils.isEmpty(param1String)) {
        PictureSelectorPreviewFragment.this.titleBar.setTitle((PictureSelectorPreviewFragment.this.curPosition + 1) + "/" + PictureSelectorPreviewFragment.this.totalNum);
      } else {
        PictureSelectorPreviewFragment.this.titleBar.setTitle(param1String);
      } 
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\lib\PictureSelectorPreviewFragment.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */