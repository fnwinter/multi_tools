package com.lxj.xpopup;

import android.content.Context;
import android.graphics.Color;
import android.graphics.PointF;
import android.view.MotionEvent;
import android.view.View;
import android.widget.ImageView;
import androidx.lifecycle.Lifecycle;
import com.lxj.xpopup.animator.PopupAnimator;
import com.lxj.xpopup.core.BasePopupView;
import com.lxj.xpopup.core.ImageViewerPopupView;
import com.lxj.xpopup.core.PopupInfo;
import com.lxj.xpopup.enums.PopupAnimation;
import com.lxj.xpopup.enums.PopupPosition;
import com.lxj.xpopup.impl.AttachListPopupView;
import com.lxj.xpopup.impl.BottomListPopupView;
import com.lxj.xpopup.impl.CenterListPopupView;
import com.lxj.xpopup.impl.ConfirmPopupView;
import com.lxj.xpopup.impl.InputConfirmPopupView;
import com.lxj.xpopup.impl.LoadingPopupView;
import com.lxj.xpopup.interfaces.OnCancelListener;
import com.lxj.xpopup.interfaces.OnConfirmListener;
import com.lxj.xpopup.interfaces.OnImageViewerLongPressListener;
import com.lxj.xpopup.interfaces.OnInputConfirmListener;
import com.lxj.xpopup.interfaces.OnSelectListener;
import com.lxj.xpopup.interfaces.OnSrcViewUpdateListener;
import com.lxj.xpopup.interfaces.XPopupCallback;
import com.lxj.xpopup.interfaces.XPopupImageLoader;
import com.lxj.xpopup.util.XPermission;
import com.lxj.xpopup.util.XPopupUtils;
import java.util.ArrayList;
import java.util.List;

public class XPopup {
  private static int animationDuration;
  
  public static int isLightNavigationBar;
  
  public static int isLightStatusBar;
  
  public static PointF longClickPoint;
  
  private static int navigationBarColor;
  
  private static int primaryColor = Color.parseColor("#121212");
  
  private static int shadowBgColor;
  
  private static int statusBarBgColor;
  
  static {
    animationDuration = 300;
    statusBarBgColor = Color.parseColor("#55000000");
    navigationBarColor = 0;
    shadowBgColor = Color.parseColor("#7F000000");
    isLightStatusBar = 0;
    isLightNavigationBar = 0;
    longClickPoint = null;
  }
  
  public static void fixLongClick(View paramView) {
    paramView.setOnTouchListener(new View.OnTouchListener() {
          public boolean onTouch(View param1View, MotionEvent param1MotionEvent) {
            if (param1MotionEvent.getAction() == 0)
              XPopup.longClickPoint = new PointF(param1MotionEvent.getRawX(), param1MotionEvent.getRawY()); 
            if ("xpopup".equals(param1View.getTag()) && param1MotionEvent.getAction() == 2)
              param1View.getParent().requestDisallowInterceptTouchEvent(true); 
            if (param1MotionEvent.getAction() == 1) {
              param1View.getParent().requestDisallowInterceptTouchEvent(false);
              param1View.setTag(null);
            } 
            return false;
          }
        });
    paramView.setTag("xpopup");
  }
  
  public static int getAnimationDuration() {
    return animationDuration;
  }
  
  public static int getNavigationBarColor() {
    return navigationBarColor;
  }
  
  public static int getPrimaryColor() {
    return primaryColor;
  }
  
  public static int getShadowBgColor() {
    return shadowBgColor;
  }
  
  public static int getStatusBarBgColor() {
    return statusBarBgColor;
  }
  
  public static void requestOverlayPermission(Context paramContext, XPermission.SimpleCallback paramSimpleCallback) {
    XPermission.create(paramContext, new String[0]).requestDrawOverlays(paramSimpleCallback);
  }
  
  public static void setAnimationDuration(int paramInt) {
    if (paramInt >= 0)
      animationDuration = paramInt; 
  }
  
  public static void setIsLightNavigationBar(boolean paramBoolean) {
    byte b;
    if (paramBoolean) {
      b = 1;
    } else {
      b = -1;
    } 
    isLightNavigationBar = b;
  }
  
  public static void setIsLightStatusBar(boolean paramBoolean) {
    byte b;
    if (paramBoolean) {
      b = 1;
    } else {
      b = -1;
    } 
    isLightStatusBar = b;
  }
  
  public static void setNavigationBarColor(int paramInt) {
    navigationBarColor = paramInt;
  }
  
  public static void setPrimaryColor(int paramInt) {
    primaryColor = paramInt;
  }
  
  public static void setShadowBgColor(int paramInt) {
    shadowBgColor = paramInt;
  }
  
  public static void setStatusBarBgColor(int paramInt) {
    statusBarBgColor = paramInt;
  }
  
  public static class Builder {
    private Context context;
    
    private final PopupInfo popupInfo = new PopupInfo();
    
    public Builder(Context param1Context) {
      this.context = param1Context;
    }
    
    public Builder animationDuration(int param1Int) {
      this.popupInfo.animationDuration = param1Int;
      return this;
    }
    
    public AttachListPopupView asAttachList(String[] param1ArrayOfString, int[] param1ArrayOfint, OnSelectListener param1OnSelectListener) {
      return asAttachList(param1ArrayOfString, param1ArrayOfint, param1OnSelectListener, 0, 0, 17);
    }
    
    public AttachListPopupView asAttachList(String[] param1ArrayOfString, int[] param1ArrayOfint, OnSelectListener param1OnSelectListener, int param1Int1, int param1Int2) {
      return asAttachList(param1ArrayOfString, param1ArrayOfint, param1OnSelectListener, param1Int1, param1Int2, 17);
    }
    
    public AttachListPopupView asAttachList(String[] param1ArrayOfString, int[] param1ArrayOfint, OnSelectListener param1OnSelectListener, int param1Int1, int param1Int2, int param1Int3) {
      AttachListPopupView attachListPopupView = (new AttachListPopupView(this.context, param1Int1, param1Int2)).setStringData(param1ArrayOfString, param1ArrayOfint).setContentGravity(param1Int3).setOnSelectListener(param1OnSelectListener);
      attachListPopupView.popupInfo = this.popupInfo;
      return attachListPopupView;
    }
    
    public BottomListPopupView asBottomList(CharSequence param1CharSequence, String[] param1ArrayOfString, OnSelectListener param1OnSelectListener) {
      return asBottomList(param1CharSequence, param1ArrayOfString, null, -1, param1OnSelectListener);
    }
    
    public BottomListPopupView asBottomList(CharSequence param1CharSequence, String[] param1ArrayOfString, int[] param1ArrayOfint, int param1Int, OnSelectListener param1OnSelectListener) {
      return asBottomList(param1CharSequence, param1ArrayOfString, param1ArrayOfint, param1Int, param1OnSelectListener, 0, 0);
    }
    
    public BottomListPopupView asBottomList(CharSequence param1CharSequence, String[] param1ArrayOfString, int[] param1ArrayOfint, int param1Int1, OnSelectListener param1OnSelectListener, int param1Int2, int param1Int3) {
      BottomListPopupView bottomListPopupView = (new BottomListPopupView(this.context, param1Int2, param1Int3)).setStringData(param1CharSequence, param1ArrayOfString, param1ArrayOfint).setCheckedPosition(param1Int1).setOnSelectListener(param1OnSelectListener);
      bottomListPopupView.popupInfo = this.popupInfo;
      return bottomListPopupView;
    }
    
    public BottomListPopupView asBottomList(CharSequence param1CharSequence, String[] param1ArrayOfString, int[] param1ArrayOfint, OnSelectListener param1OnSelectListener) {
      return asBottomList(param1CharSequence, param1ArrayOfString, param1ArrayOfint, -1, param1OnSelectListener);
    }
    
    public CenterListPopupView asCenterList(CharSequence param1CharSequence, String[] param1ArrayOfString, OnSelectListener param1OnSelectListener) {
      return asCenterList(param1CharSequence, param1ArrayOfString, null, -1, param1OnSelectListener);
    }
    
    public CenterListPopupView asCenterList(CharSequence param1CharSequence, String[] param1ArrayOfString, int[] param1ArrayOfint, int param1Int, OnSelectListener param1OnSelectListener) {
      return asCenterList(param1CharSequence, param1ArrayOfString, param1ArrayOfint, param1Int, param1OnSelectListener, 0, 0);
    }
    
    public CenterListPopupView asCenterList(CharSequence param1CharSequence, String[] param1ArrayOfString, int[] param1ArrayOfint, int param1Int1, OnSelectListener param1OnSelectListener, int param1Int2, int param1Int3) {
      CenterListPopupView centerListPopupView = (new CenterListPopupView(this.context, param1Int2, param1Int3)).setStringData(param1CharSequence, param1ArrayOfString, param1ArrayOfint).setCheckedPosition(param1Int1).setOnSelectListener(param1OnSelectListener);
      centerListPopupView.popupInfo = this.popupInfo;
      return centerListPopupView;
    }
    
    public CenterListPopupView asCenterList(CharSequence param1CharSequence, String[] param1ArrayOfString, int[] param1ArrayOfint, OnSelectListener param1OnSelectListener) {
      return asCenterList(param1CharSequence, param1ArrayOfString, param1ArrayOfint, -1, param1OnSelectListener);
    }
    
    public ConfirmPopupView asConfirm(CharSequence param1CharSequence1, CharSequence param1CharSequence2, OnConfirmListener param1OnConfirmListener) {
      return asConfirm(param1CharSequence1, param1CharSequence2, null, null, param1OnConfirmListener, null, false, 0);
    }
    
    public ConfirmPopupView asConfirm(CharSequence param1CharSequence1, CharSequence param1CharSequence2, OnConfirmListener param1OnConfirmListener, OnCancelListener param1OnCancelListener) {
      return asConfirm(param1CharSequence1, param1CharSequence2, null, null, param1OnConfirmListener, param1OnCancelListener, false, 0);
    }
    
    public ConfirmPopupView asConfirm(CharSequence param1CharSequence1, CharSequence param1CharSequence2, CharSequence param1CharSequence3, CharSequence param1CharSequence4, OnConfirmListener param1OnConfirmListener, OnCancelListener param1OnCancelListener, boolean param1Boolean) {
      return asConfirm(param1CharSequence1, param1CharSequence2, param1CharSequence3, param1CharSequence4, param1OnConfirmListener, param1OnCancelListener, param1Boolean, 0);
    }
    
    public ConfirmPopupView asConfirm(CharSequence param1CharSequence1, CharSequence param1CharSequence2, CharSequence param1CharSequence3, CharSequence param1CharSequence4, OnConfirmListener param1OnConfirmListener, OnCancelListener param1OnCancelListener, boolean param1Boolean, int param1Int) {
      ConfirmPopupView confirmPopupView = new ConfirmPopupView(this.context, param1Int);
      confirmPopupView.setTitleContent(param1CharSequence1, param1CharSequence2, null);
      confirmPopupView.setCancelText(param1CharSequence3);
      confirmPopupView.setConfirmText(param1CharSequence4);
      confirmPopupView.setListener(param1OnConfirmListener, param1OnCancelListener);
      confirmPopupView.isHideCancel = param1Boolean;
      confirmPopupView.popupInfo = this.popupInfo;
      return confirmPopupView;
    }
    
    public BasePopupView asCustom(BasePopupView param1BasePopupView) {
      param1BasePopupView.popupInfo = this.popupInfo;
      return param1BasePopupView;
    }
    
    public ImageViewerPopupView asImageViewer(ImageView param1ImageView, int param1Int, List<Object> param1List, OnSrcViewUpdateListener param1OnSrcViewUpdateListener, XPopupImageLoader param1XPopupImageLoader) {
      return asImageViewer(param1ImageView, param1Int, param1List, false, true, -1, -1, -1, true, Color.rgb(32, 36, 46), param1OnSrcViewUpdateListener, param1XPopupImageLoader, null);
    }
    
    public ImageViewerPopupView asImageViewer(ImageView param1ImageView, int param1Int1, List<Object> param1List, boolean param1Boolean1, boolean param1Boolean2, int param1Int2, int param1Int3, int param1Int4, boolean param1Boolean3, int param1Int5, OnSrcViewUpdateListener param1OnSrcViewUpdateListener, XPopupImageLoader param1XPopupImageLoader, OnImageViewerLongPressListener param1OnImageViewerLongPressListener) {
      ImageViewerPopupView imageViewerPopupView = (new ImageViewerPopupView(this.context)).setSrcView(param1ImageView, param1Int1).setImageUrls(param1List).isInfinite(param1Boolean1).isShowPlaceholder(param1Boolean2).setPlaceholderColor(param1Int2).setPlaceholderStrokeColor(param1Int3).setPlaceholderRadius(param1Int4).isShowSaveButton(param1Boolean3).setBgColor(param1Int5).setSrcViewUpdateListener(param1OnSrcViewUpdateListener).setXPopupImageLoader(param1XPopupImageLoader).setLongPressListener(param1OnImageViewerLongPressListener);
      imageViewerPopupView.popupInfo = this.popupInfo;
      return imageViewerPopupView;
    }
    
    public ImageViewerPopupView asImageViewer(ImageView param1ImageView, Object param1Object, XPopupImageLoader param1XPopupImageLoader) {
      ImageViewerPopupView imageViewerPopupView = (new ImageViewerPopupView(this.context)).setSingleSrcView(param1ImageView, param1Object).setXPopupImageLoader(param1XPopupImageLoader);
      imageViewerPopupView.popupInfo = this.popupInfo;
      return imageViewerPopupView;
    }
    
    public ImageViewerPopupView asImageViewer(ImageView param1ImageView, Object param1Object, boolean param1Boolean1, int param1Int1, int param1Int2, int param1Int3, boolean param1Boolean2, int param1Int4, XPopupImageLoader param1XPopupImageLoader, OnImageViewerLongPressListener param1OnImageViewerLongPressListener) {
      ImageViewerPopupView imageViewerPopupView = (new ImageViewerPopupView(this.context)).setSingleSrcView(param1ImageView, param1Object).isInfinite(param1Boolean1).setPlaceholderColor(param1Int1).setPlaceholderStrokeColor(param1Int2).setPlaceholderRadius(param1Int3).isShowSaveButton(param1Boolean2).setBgColor(param1Int4).setXPopupImageLoader(param1XPopupImageLoader).setLongPressListener(param1OnImageViewerLongPressListener);
      imageViewerPopupView.popupInfo = this.popupInfo;
      return imageViewerPopupView;
    }
    
    public InputConfirmPopupView asInputConfirm(CharSequence param1CharSequence1, CharSequence param1CharSequence2, OnInputConfirmListener param1OnInputConfirmListener) {
      return asInputConfirm(param1CharSequence1, param1CharSequence2, null, null, param1OnInputConfirmListener, null, 0);
    }
    
    public InputConfirmPopupView asInputConfirm(CharSequence param1CharSequence1, CharSequence param1CharSequence2, CharSequence param1CharSequence3, OnInputConfirmListener param1OnInputConfirmListener) {
      return asInputConfirm(param1CharSequence1, param1CharSequence2, null, param1CharSequence3, param1OnInputConfirmListener, null, 0);
    }
    
    public InputConfirmPopupView asInputConfirm(CharSequence param1CharSequence1, CharSequence param1CharSequence2, CharSequence param1CharSequence3, CharSequence param1CharSequence4, OnInputConfirmListener param1OnInputConfirmListener) {
      return asInputConfirm(param1CharSequence1, param1CharSequence2, param1CharSequence3, param1CharSequence4, param1OnInputConfirmListener, null, 0);
    }
    
    public InputConfirmPopupView asInputConfirm(CharSequence param1CharSequence1, CharSequence param1CharSequence2, CharSequence param1CharSequence3, CharSequence param1CharSequence4, OnInputConfirmListener param1OnInputConfirmListener, OnCancelListener param1OnCancelListener, int param1Int) {
      InputConfirmPopupView inputConfirmPopupView = new InputConfirmPopupView(this.context, param1Int);
      inputConfirmPopupView.setTitleContent(param1CharSequence1, param1CharSequence2, param1CharSequence4);
      inputConfirmPopupView.inputContent = param1CharSequence3;
      inputConfirmPopupView.setListener(param1OnInputConfirmListener, param1OnCancelListener);
      inputConfirmPopupView.popupInfo = this.popupInfo;
      return inputConfirmPopupView;
    }
    
    public LoadingPopupView asLoading() {
      return asLoading(null);
    }
    
    public LoadingPopupView asLoading(CharSequence param1CharSequence) {
      return asLoading(param1CharSequence, 0, LoadingPopupView.Style.Spinner);
    }
    
    public LoadingPopupView asLoading(CharSequence param1CharSequence, int param1Int, LoadingPopupView.Style param1Style) {
      LoadingPopupView loadingPopupView = (new LoadingPopupView(this.context, param1Int)).setTitle(param1CharSequence).setStyle(param1Style);
      loadingPopupView.popupInfo = this.popupInfo;
      return loadingPopupView;
    }
    
    public LoadingPopupView asLoading(CharSequence param1CharSequence, LoadingPopupView.Style param1Style) {
      return asLoading(param1CharSequence, 0, param1Style);
    }
    
    public Builder atPoint(PointF param1PointF) {
      this.popupInfo.touchPoint = param1PointF;
      return this;
    }
    
    public Builder atView(View param1View) {
      this.popupInfo.atView = param1View;
      return this;
    }
    
    public Builder autoDismiss(Boolean param1Boolean) {
      this.popupInfo.autoDismiss = param1Boolean;
      return this;
    }
    
    public Builder autoFocusEditText(boolean param1Boolean) {
      this.popupInfo.autoFocusEditText = param1Boolean;
      return this;
    }
    
    public Builder autoOpenSoftInput(Boolean param1Boolean) {
      this.popupInfo.autoOpenSoftInput = param1Boolean;
      return this;
    }
    
    public Builder borderRadius(float param1Float) {
      this.popupInfo.borderRadius = param1Float;
      return this;
    }
    
    public Builder customAnimator(PopupAnimator param1PopupAnimator) {
      this.popupInfo.customAnimator = param1PopupAnimator;
      return this;
    }
    
    public Builder customHostLifecycle(Lifecycle param1Lifecycle) {
      this.popupInfo.hostLifecycle = param1Lifecycle;
      return this;
    }
    
    public Builder dismissOnBackPressed(Boolean param1Boolean) {
      this.popupInfo.isDismissOnBackPressed = param1Boolean;
      return this;
    }
    
    public Builder dismissOnTouchOutside(Boolean param1Boolean) {
      this.popupInfo.isDismissOnTouchOutside = param1Boolean;
      return this;
    }
    
    public Builder enableDrag(boolean param1Boolean) {
      this.popupInfo.enableDrag = param1Boolean;
      return this;
    }
    
    public Builder enableShowWhenAppBackground(boolean param1Boolean) {
      this.popupInfo.enableShowWhenAppBackground = param1Boolean;
      return this;
    }
    
    public Builder hasBlurBg(boolean param1Boolean) {
      this.popupInfo.hasBlurBg = Boolean.valueOf(param1Boolean);
      return this;
    }
    
    public Builder hasNavigationBar(boolean param1Boolean) {
      this.popupInfo.hasNavigationBar = Boolean.valueOf(param1Boolean);
      return this;
    }
    
    public Builder hasShadowBg(Boolean param1Boolean) {
      this.popupInfo.hasShadowBg = param1Boolean;
      return this;
    }
    
    public Builder hasStatusBar(boolean param1Boolean) {
      this.popupInfo.hasStatusBar = Boolean.valueOf(param1Boolean);
      return this;
    }
    
    public Builder hasStatusBarShadow(boolean param1Boolean) {
      this.popupInfo.hasStatusBarShadow = Boolean.valueOf(param1Boolean);
      return this;
    }
    
    public Builder isCenterHorizontal(boolean param1Boolean) {
      this.popupInfo.isCenterHorizontal = param1Boolean;
      return this;
    }
    
    public Builder isClickThrough(boolean param1Boolean) {
      this.popupInfo.isClickThrough = param1Boolean;
      return this;
    }
    
    public Builder isCoverSoftInput(Boolean param1Boolean) {
      this.popupInfo.isCoverSoftInput = param1Boolean;
      return this;
    }
    
    public Builder isDarkTheme(boolean param1Boolean) {
      this.popupInfo.isDarkTheme = param1Boolean;
      return this;
    }
    
    public Builder isDestroyOnDismiss(boolean param1Boolean) {
      this.popupInfo.isDestroyOnDismiss = param1Boolean;
      return this;
    }
    
    public Builder isLightNavigationBar(boolean param1Boolean) {
      byte b;
      PopupInfo popupInfo = this.popupInfo;
      if (param1Boolean) {
        b = 1;
      } else {
        b = -1;
      } 
      popupInfo.isLightNavigationBar = b;
      return this;
    }
    
    public Builder isLightStatusBar(boolean param1Boolean) {
      byte b;
      PopupInfo popupInfo = this.popupInfo;
      if (param1Boolean) {
        b = 1;
      } else {
        b = -1;
      } 
      popupInfo.isLightStatusBar = b;
      return this;
    }
    
    public Builder isRequestFocus(boolean param1Boolean) {
      this.popupInfo.isRequestFocus = param1Boolean;
      return this;
    }
    
    public Builder isThreeDrag(boolean param1Boolean) {
      this.popupInfo.isThreeDrag = param1Boolean;
      return this;
    }
    
    public Builder isTouchThrough(boolean param1Boolean) {
      this.popupInfo.isTouchThrough = param1Boolean;
      return this;
    }
    
    public Builder isViewMode(boolean param1Boolean) {
      this.popupInfo.isViewMode = param1Boolean;
      return this;
    }
    
    public Builder keepScreenOn(boolean param1Boolean) {
      this.popupInfo.keepScreenOn = param1Boolean;
      return this;
    }
    
    public Builder maxHeight(int param1Int) {
      this.popupInfo.maxHeight = param1Int;
      return this;
    }
    
    public Builder maxWidth(int param1Int) {
      this.popupInfo.maxWidth = param1Int;
      return this;
    }
    
    public Builder moveUpToKeyboard(Boolean param1Boolean) {
      this.popupInfo.isMoveUpToKeyboard = param1Boolean;
      return this;
    }
    
    public Builder navigationBarColor(int param1Int) {
      this.popupInfo.navigationBarColor = param1Int;
      return this;
    }
    
    public Builder notDismissWhenTouchInView(View param1View) {
      if (this.popupInfo.notDismissWhenTouchInArea == null)
        this.popupInfo.notDismissWhenTouchInArea = new ArrayList(); 
      this.popupInfo.notDismissWhenTouchInArea.add(XPopupUtils.getViewRect(param1View));
      return this;
    }
    
    public Builder offsetX(int param1Int) {
      this.popupInfo.offsetX = param1Int;
      return this;
    }
    
    public Builder offsetY(int param1Int) {
      this.popupInfo.offsetY = param1Int;
      return this;
    }
    
    public Builder popupAnimation(PopupAnimation param1PopupAnimation) {
      this.popupInfo.popupAnimation = param1PopupAnimation;
      return this;
    }
    
    public Builder popupHeight(int param1Int) {
      this.popupInfo.popupHeight = param1Int;
      return this;
    }
    
    public Builder popupPosition(PopupPosition param1PopupPosition) {
      this.popupInfo.popupPosition = param1PopupPosition;
      return this;
    }
    
    public Builder popupWidth(int param1Int) {
      this.popupInfo.popupWidth = param1Int;
      return this;
    }
    
    public Builder positionByWindowCenter(boolean param1Boolean) {
      this.popupInfo.positionByWindowCenter = param1Boolean;
      return this;
    }
    
    public Builder setPopupCallback(XPopupCallback param1XPopupCallback) {
      this.popupInfo.xPopupCallback = param1XPopupCallback;
      return this;
    }
    
    public Builder shadowBgColor(int param1Int) {
      this.popupInfo.shadowBgColor = param1Int;
      return this;
    }
    
    public Builder statusBarBgColor(int param1Int) {
      this.popupInfo.statusBarBgColor = param1Int;
      return this;
    }
    
    public Builder watchView(View param1View) {
      param1View.setOnTouchListener(new View.OnTouchListener() {
            final XPopup.Builder this$0;
            
            public boolean onTouch(View param2View, MotionEvent param2MotionEvent) {
              if (param2MotionEvent.getAction() == 0)
                XPopup.Builder.this.popupInfo.touchPoint = new PointF(param2MotionEvent.getRawX(), param2MotionEvent.getRawY()); 
              return false;
            }
          });
      return this;
    }
  }
  
  class null implements View.OnTouchListener {
    final XPopup.Builder this$0;
    
    public boolean onTouch(View param1View, MotionEvent param1MotionEvent) {
      if (param1MotionEvent.getAction() == 0)
        this.this$0.popupInfo.touchPoint = new PointF(param1MotionEvent.getRawX(), param1MotionEvent.getRawY()); 
      return false;
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\lxj\xpopup\XPopup.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */