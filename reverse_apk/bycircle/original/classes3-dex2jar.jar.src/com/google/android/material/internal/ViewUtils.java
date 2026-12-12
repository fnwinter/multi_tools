package com.google.android.material.internal;

import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.graphics.PorterDuff;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.util.AttributeSet;
import android.util.TypedValue;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.view.ViewTreeObserver;
import android.view.inputmethod.InputMethodManager;
import androidx.core.content.ContextCompat;
import androidx.core.view.ViewCompat;
import androidx.core.view.WindowInsetsCompat;
import androidx.core.view.WindowInsetsControllerCompat;
import com.google.android.material.R;
import com.google.android.material.drawable.DrawableUtils;
import java.util.ArrayList;
import java.util.List;

public class ViewUtils {
  public static final int EDGE_TO_EDGE_FLAGS = 768;
  
  public static void addOnGlobalLayoutListener(View paramView, ViewTreeObserver.OnGlobalLayoutListener paramOnGlobalLayoutListener) {
    if (paramView != null)
      paramView.getViewTreeObserver().addOnGlobalLayoutListener(paramOnGlobalLayoutListener); 
  }
  
  public static Rect calculateOffsetRectFromBounds(View paramView1, View paramView2) {
    int[] arrayOfInt = new int[2];
    paramView2.getLocationOnScreen(arrayOfInt);
    int k = arrayOfInt[0];
    int i = arrayOfInt[1];
    arrayOfInt = new int[2];
    paramView1.getLocationOnScreen(arrayOfInt);
    int m = arrayOfInt[0];
    int j = arrayOfInt[1];
    k -= m;
    i -= j;
    return new Rect(k, i, paramView2.getWidth() + k, paramView2.getHeight() + i);
  }
  
  public static Rect calculateRectFromBounds(View paramView) {
    return calculateRectFromBounds(paramView, 0);
  }
  
  public static Rect calculateRectFromBounds(View paramView, int paramInt) {
    return new Rect(paramView.getLeft(), paramView.getTop() + paramInt, paramView.getRight(), paramView.getBottom() + paramInt);
  }
  
  public static void doOnApplyWindowInsets(View paramView, AttributeSet paramAttributeSet, int paramInt1, int paramInt2) {
    doOnApplyWindowInsets(paramView, paramAttributeSet, paramInt1, paramInt2, null);
  }
  
  public static void doOnApplyWindowInsets(View paramView, AttributeSet paramAttributeSet, int paramInt1, int paramInt2, final OnApplyWindowInsetsListener listener) {
    TypedArray typedArray = paramView.getContext().obtainStyledAttributes(paramAttributeSet, R.styleable.Insets, paramInt1, paramInt2);
    final boolean paddingBottomSystemWindowInsets = typedArray.getBoolean(R.styleable.Insets_paddingBottomSystemWindowInsets, false);
    final boolean paddingLeftSystemWindowInsets = typedArray.getBoolean(R.styleable.Insets_paddingLeftSystemWindowInsets, false);
    final boolean paddingRightSystemWindowInsets = typedArray.getBoolean(R.styleable.Insets_paddingRightSystemWindowInsets, false);
    typedArray.recycle();
    doOnApplyWindowInsets(paramView, new OnApplyWindowInsetsListener() {
          final ViewUtils.OnApplyWindowInsetsListener val$listener;
          
          final boolean val$paddingBottomSystemWindowInsets;
          
          final boolean val$paddingLeftSystemWindowInsets;
          
          final boolean val$paddingRightSystemWindowInsets;
          
          public WindowInsetsCompat onApplyWindowInsets(View param1View, WindowInsetsCompat param1WindowInsetsCompat, ViewUtils.RelativePadding param1RelativePadding) {
            if (paddingBottomSystemWindowInsets)
              param1RelativePadding.bottom += param1WindowInsetsCompat.getSystemWindowInsetBottom(); 
            boolean bool = ViewUtils.isLayoutRtl(param1View);
            if (paddingLeftSystemWindowInsets)
              if (bool) {
                param1RelativePadding.end += param1WindowInsetsCompat.getSystemWindowInsetLeft();
              } else {
                param1RelativePadding.start += param1WindowInsetsCompat.getSystemWindowInsetLeft();
              }  
            if (paddingRightSystemWindowInsets)
              if (bool) {
                param1RelativePadding.start += param1WindowInsetsCompat.getSystemWindowInsetRight();
              } else {
                param1RelativePadding.end += param1WindowInsetsCompat.getSystemWindowInsetRight();
              }  
            param1RelativePadding.applyToView(param1View);
            ViewUtils.OnApplyWindowInsetsListener onApplyWindowInsetsListener = listener;
            WindowInsetsCompat windowInsetsCompat = param1WindowInsetsCompat;
            if (onApplyWindowInsetsListener != null)
              windowInsetsCompat = onApplyWindowInsetsListener.onApplyWindowInsets(param1View, param1WindowInsetsCompat, param1RelativePadding); 
            return windowInsetsCompat;
          }
        });
  }
  
  public static void doOnApplyWindowInsets(View paramView, final OnApplyWindowInsetsListener listener) {
    ViewCompat.setOnApplyWindowInsetsListener(paramView, new androidx.core.view.OnApplyWindowInsetsListener() {
          final ViewUtils.RelativePadding val$initialPadding;
          
          final ViewUtils.OnApplyWindowInsetsListener val$listener;
          
          public WindowInsetsCompat onApplyWindowInsets(View param1View, WindowInsetsCompat param1WindowInsetsCompat) {
            return listener.onApplyWindowInsets(param1View, param1WindowInsetsCompat, new ViewUtils.RelativePadding(initialPadding));
          }
        });
    requestApplyInsetsWhenAttached(paramView);
  }
  
  public static float dpToPx(Context paramContext, int paramInt) {
    Resources resources = paramContext.getResources();
    return TypedValue.applyDimension(1, paramInt, resources.getDisplayMetrics());
  }
  
  public static Integer getBackgroundColor(View paramView) {
    ColorStateList colorStateList = DrawableUtils.getColorStateListOrNull(paramView.getBackground());
    if (colorStateList != null) {
      Integer integer = Integer.valueOf(colorStateList.getDefaultColor());
    } else {
      colorStateList = null;
    } 
    return (Integer)colorStateList;
  }
  
  public static List<View> getChildren(View paramView) {
    ArrayList<View> arrayList = new ArrayList();
    if (paramView instanceof ViewGroup) {
      ViewGroup viewGroup = (ViewGroup)paramView;
      for (byte b = 0; b < viewGroup.getChildCount(); b++)
        arrayList.add(viewGroup.getChildAt(b)); 
    } 
    return arrayList;
  }
  
  public static ViewGroup getContentView(View paramView) {
    if (paramView == null)
      return null; 
    View view = paramView.getRootView();
    ViewGroup viewGroup = (ViewGroup)view.findViewById(16908290);
    return (viewGroup != null) ? viewGroup : ((view != paramView && view instanceof ViewGroup) ? (ViewGroup)view : null);
  }
  
  @Deprecated
  public static ViewOverlayImpl getContentViewOverlay(View paramView) {
    return getOverlay((View)getContentView(paramView));
  }
  
  private static InputMethodManager getInputMethodManager(View paramView) {
    return (InputMethodManager)ContextCompat.getSystemService(paramView.getContext(), InputMethodManager.class);
  }
  
  @Deprecated
  public static ViewOverlayImpl getOverlay(final View view) {
    return (view == null) ? null : new ViewOverlayImpl() {
        final View val$view;
        
        public void add(Drawable param1Drawable) {
          view.getOverlay().add(param1Drawable);
        }
        
        public void remove(Drawable param1Drawable) {
          view.getOverlay().remove(param1Drawable);
        }
      };
  }
  
  public static float getParentAbsoluteElevation(View paramView) {
    ViewParent viewParent = paramView.getParent();
    float f = 0.0F;
    while (viewParent instanceof View) {
      f += ((View)viewParent).getElevation();
      viewParent = viewParent.getParent();
    } 
    return f;
  }
  
  public static void hideKeyboard(View paramView) {
    hideKeyboard(paramView, true);
  }
  
  public static void hideKeyboard(View paramView, boolean paramBoolean) {
    if (paramBoolean) {
      WindowInsetsControllerCompat windowInsetsControllerCompat = ViewCompat.getWindowInsetsController(paramView);
      if (windowInsetsControllerCompat != null) {
        windowInsetsControllerCompat.hide(WindowInsetsCompat.Type.ime());
        return;
      } 
    } 
    InputMethodManager inputMethodManager = getInputMethodManager(paramView);
    if (inputMethodManager != null)
      inputMethodManager.hideSoftInputFromWindow(paramView.getWindowToken(), 0); 
  }
  
  public static boolean isLayoutRtl(View paramView) {
    int i = paramView.getLayoutDirection();
    boolean bool = true;
    if (i != 1)
      bool = false; 
    return bool;
  }
  
  public static PorterDuff.Mode parseTintMode(int paramInt, PorterDuff.Mode paramMode) {
    if (paramInt != 3) {
      if (paramInt != 5) {
        if (paramInt != 9) {
          switch (paramInt) {
            default:
              return paramMode;
            case 16:
              return PorterDuff.Mode.ADD;
            case 15:
              return PorterDuff.Mode.SCREEN;
            case 14:
              break;
          } 
          return PorterDuff.Mode.MULTIPLY;
        } 
        return PorterDuff.Mode.SRC_ATOP;
      } 
      return PorterDuff.Mode.SRC_IN;
    } 
    return PorterDuff.Mode.SRC_OVER;
  }
  
  public static void removeOnGlobalLayoutListener(View paramView, ViewTreeObserver.OnGlobalLayoutListener paramOnGlobalLayoutListener) {
    if (paramView != null)
      removeOnGlobalLayoutListener(paramView.getViewTreeObserver(), paramOnGlobalLayoutListener); 
  }
  
  public static void removeOnGlobalLayoutListener(ViewTreeObserver paramViewTreeObserver, ViewTreeObserver.OnGlobalLayoutListener paramOnGlobalLayoutListener) {
    paramViewTreeObserver.removeOnGlobalLayoutListener(paramOnGlobalLayoutListener);
  }
  
  public static void requestApplyInsetsWhenAttached(View paramView) {
    if (paramView.isAttachedToWindow()) {
      paramView.requestApplyInsets();
    } else {
      paramView.addOnAttachStateChangeListener(new View.OnAttachStateChangeListener() {
            public void onViewAttachedToWindow(View param1View) {
              param1View.removeOnAttachStateChangeListener(this);
              param1View.requestApplyInsets();
            }
            
            public void onViewDetachedFromWindow(View param1View) {}
          });
    } 
  }
  
  public static void requestFocusAndShowKeyboard(View paramView) {
    requestFocusAndShowKeyboard(paramView, true);
  }
  
  public static void requestFocusAndShowKeyboard(View paramView, boolean paramBoolean) {
    paramView.requestFocus();
    paramView.post(new ViewUtils$$ExternalSyntheticLambda0(paramView, paramBoolean));
  }
  
  public static void setBoundsFromRect(View paramView, Rect paramRect) {
    paramView.setLeft(paramRect.left);
    paramView.setTop(paramRect.top);
    paramView.setRight(paramRect.right);
    paramView.setBottom(paramRect.bottom);
  }
  
  public static void showKeyboard(View paramView) {
    showKeyboard(paramView, true);
  }
  
  public static void showKeyboard(View paramView, boolean paramBoolean) {
    if (paramBoolean) {
      WindowInsetsControllerCompat windowInsetsControllerCompat = ViewCompat.getWindowInsetsController(paramView);
      if (windowInsetsControllerCompat != null) {
        windowInsetsControllerCompat.show(WindowInsetsCompat.Type.ime());
        return;
      } 
    } 
    getInputMethodManager(paramView).showSoftInput(paramView, 1);
  }
  
  public static interface OnApplyWindowInsetsListener {
    WindowInsetsCompat onApplyWindowInsets(View param1View, WindowInsetsCompat param1WindowInsetsCompat, ViewUtils.RelativePadding param1RelativePadding);
  }
  
  public static class RelativePadding {
    public int bottom;
    
    public int end;
    
    public int start;
    
    public int top;
    
    public RelativePadding(int param1Int1, int param1Int2, int param1Int3, int param1Int4) {
      this.start = param1Int1;
      this.top = param1Int2;
      this.end = param1Int3;
      this.bottom = param1Int4;
    }
    
    public RelativePadding(RelativePadding param1RelativePadding) {
      this.start = param1RelativePadding.start;
      this.top = param1RelativePadding.top;
      this.end = param1RelativePadding.end;
      this.bottom = param1RelativePadding.bottom;
    }
    
    public void applyToView(View param1View) {
      param1View.setPaddingRelative(this.start, this.top, this.end, this.bottom);
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\internal\ViewUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */