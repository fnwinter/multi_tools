package com.angcyo.tablayout;

import android.app.Activity;
import android.content.Context;
import android.content.res.Resources;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.text.TextUtils;
import android.util.Log;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.core.graphics.drawable.DrawableCompat;
import androidx.core.math.MathUtils;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import kotlin.Metadata;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;

@Metadata(d1 = {"\000n\n\000\n\002\020\007\n\002\b\003\n\002\020\b\n\002\b\002\n\002\030\002\n\002\b\026\n\002\030\002\n\000\n\002\020\025\n\000\n\002\020\016\n\002\b\b\n\002\030\002\n\002\b\006\n\002\020\013\n\000\n\002\030\002\n\002\b\004\n\002\020 \n\002\b\004\n\002\020\002\n\002\020\000\n\002\b\003\n\002\020\036\n\000\n\002\030\002\n\002\b\003\n\002\030\002\n\002\b\002\032\020\020\022\032\0020\0052\006\020\023\032\0020\005H\000\032 \020\024\032\0020\0012\006\020\025\032\0020\0012\006\020\026\032\0020\0012\006\020\027\032\0020\001H\000\032 \020\024\032\0020\0052\006\020\025\032\0020\0052\006\020\026\032\0020\0052\006\020\027\032\0020\005H\000\032 \020\030\032\0020\0052\006\020\031\032\0020\0012\006\020\032\032\0020\0052\006\020\033\032\0020\005H\000\032\020\020\034\032\0020\0052\006\020\023\032\0020\001H\000\032\020\020\034\032\0020\0052\006\020\023\032\0020\005H\000\032\020\020\035\032\0020\0052\006\020\036\032\0020\037H\000\032D\020 \032\0020!*\0020\b2\b\020\"\032\004\030\0010#2\b\020$\032\004\030\0010#2\006\020%\032\0020\0052\006\020&\032\0020\0052\b\b\002\020'\032\0020\0052\b\b\002\020(\032\0020\005H\000\032\026\020)\032\004\030\0010\b*\0020\b2\006\020*\032\0020\005H\000\032\"\020+\032\0020,*\0020\b2\n\b\002\020-\032\004\030\0010\b2\b\b\002\020.\032\0020,H\000\032\026\020/\032\0020,*\0020\b2\b\b\002\020.\032\0020,H\000\032&\020/\032\0020,*\0020\b2\006\0200\032\0020\0052\006\0201\032\0020\0052\b\b\002\020.\032\0020,H\000\032\024\0202\032\00203*\0020\0052\006\020\025\032\0020\005H\000\032 \0204\032\0020\b*\002052\b\b\001\0206\032\0020\0052\b\b\002\0207\032\00203H\000\032*\0208\032\00203\"\004\b\000\0209*\n\022\004\022\002H9\030\0010:2\016\020;\032\n\022\004\022\002H9\030\0010:H\000\032\n\020<\032\00203*\0020\005\032\n\020=\032\00203*\0020\005\032\f\020>\032\0020?*\0020@H\000\032\f\020A\032\0020?*\0020@H\000\032\f\020B\032\0020?*\0020@H\000\032\024\020C\032\0020\005*\0020\0052\006\020\025\032\0020\005H\000\032\020\020\023\032\0020\005*\b\022\002\b\003\030\0010D\032\016\020E\032\0020\001*\004\030\0010FH\000\032\030\020G\032\0020\001*\004\030\0010F2\b\020H\032\004\030\0010#H\000\032\030\020I\032\004\030\0010J*\004\030\0010J2\006\020K\032\0020\005H\000\032\026\020I\032\0020?*\004\030\0010\b2\006\020K\032\0020\005H\000\"\024\020\000\032\0020\0018@X\004¢\006\006\032\004\b\002\020\003\"\024\020\004\032\0020\0058@X\004¢\006\006\032\004\b\006\020\007\"\030\020\004\032\0020\005*\0020\b8@X\004¢\006\006\032\004\b\006\020\t\"\030\020\n\032\0020\005*\0020\b8@X\004¢\006\006\032\004\b\013\020\t\"\030\020\f\032\0020\005*\0020\b8@X\004¢\006\006\032\004\b\r\020\t\"\030\020\016\032\0020\005*\0020\b8@X\004¢\006\006\032\004\b\017\020\t\"\030\020\020\032\0020\005*\0020\b8@X\004¢\006\006\032\004\b\021\020\t¨\006L"}, d2 = {"dp", "", "getDp", "()F", "dpi", "", "getDpi", "()I", "Landroid/view/View;", "(Landroid/view/View;)I", "screenHeight", "getScreenHeight", "screenWidth", "getScreenWidth", "viewDrawHeight", "getViewDrawHeight", "viewDrawWidth", "getViewDrawWidth", "atmostMeasure", "size", "clamp", "value", "min", "max", "evaluateColor", "fraction", "startColor", "endColor", "exactlyMeasure", "navBarHeight", "context", "Landroid/content/Context;", "calcLayoutWidthHeight", "", "rLayoutWidth", "", "rLayoutHeight", "parentWidth", "parentHeight", "rLayoutWidthExclude", "rLayoutHeightExclude", "getChildOrNull", "index", "getLocationInParent", "Landroid/graphics/Rect;", "parentView", "result", "getViewRect", "offsetX", "offsetY", "have", "", "inflate", "Landroid/view/ViewGroup;", "layoutId", "attachToRoot", "isChange", "T", "", "other", "isHorizontal", "isVertical", "loge", "", "", "logi", "logw", "remove", "", "textHeight", "Landroid/graphics/Paint;", "textWidth", "text", "tintDrawableColor", "Landroid/graphics/drawable/Drawable;", "color", "TabLayout_release"}, k = 2, mv = {1, 9, 0}, xi = 48)
public final class LibExKt {
  public static final int atmostMeasure(int paramInt) {
    return View.MeasureSpec.makeMeasureSpec(paramInt, -2147483648);
  }
  
  public static final int[] calcLayoutWidthHeight(View paramView, String paramString1, String paramString2, int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    Intrinsics.checkNotNullParameter(paramView, "<this>");
    int[] arrayOfInt = new int[2];
    arrayOfInt[0] = -1;
    arrayOfInt[1] = -1;
    CharSequence charSequence2 = paramString1;
    if (TextUtils.isEmpty(charSequence2) && TextUtils.isEmpty(paramString2))
      return arrayOfInt; 
    if (!TextUtils.isEmpty(charSequence2)) {
      Float float_;
      Intrinsics.checkNotNull(paramString1);
      if (StringsKt.contains(charSequence2, "sw", true)) {
        float_ = StringsKt.toFloatOrNull(StringsKt.replace(paramString1, "sw", "", true));
        if (float_ != null) {
          float_.floatValue();
          arrayOfInt[0] = (int)(float_.floatValue() * (getScreenWidth(paramView) - paramInt3));
        } 
      } else if (StringsKt.contains(charSequence2, "pw", true)) {
        float_ = StringsKt.toFloatOrNull(StringsKt.replace((String)float_, "pw", "", true));
        if (float_ != null) {
          float_.floatValue();
          arrayOfInt[0] = (int)(float_.floatValue() * (paramInt1 - paramInt3));
        } 
      } 
    } 
    CharSequence charSequence1 = paramString2;
    if (!TextUtils.isEmpty(charSequence1)) {
      Float float_;
      Intrinsics.checkNotNull(paramString2);
      if (StringsKt.contains(charSequence1, "sh", true)) {
        float_ = StringsKt.toFloatOrNull(StringsKt.replace(paramString2, "sh", "", true));
        if (float_ != null) {
          float_.floatValue();
          arrayOfInt[1] = (int)(float_.floatValue() * (getScreenHeight(paramView) - paramInt4));
        } 
      } else if (StringsKt.contains((CharSequence)float_, "ph", true)) {
        Float float_1 = StringsKt.toFloatOrNull(StringsKt.replace(paramString2, "ph", "", true));
        if (float_1 != null) {
          float_1.floatValue();
          arrayOfInt[1] = (int)(float_1.floatValue() * (paramInt2 - paramInt4));
        } 
      } 
    } 
    return arrayOfInt;
  }
  
  public static final float clamp(float paramFloat1, float paramFloat2, float paramFloat3) {
    return (paramFloat1 < paramFloat2) ? paramFloat2 : ((paramFloat1 > paramFloat3) ? paramFloat3 : paramFloat1);
  }
  
  public static final int clamp(int paramInt1, int paramInt2, int paramInt3) {
    return (paramInt1 < paramInt2) ? paramInt2 : ((paramInt1 > paramInt3) ? paramInt3 : paramInt1);
  }
  
  public static final int evaluateColor(float paramFloat, int paramInt1, int paramInt2) {
    paramFloat = MathUtils.clamp(paramFloat, 0.0F, 1.0F);
    int k = paramInt1 >> 24 & 0xFF;
    int j = paramInt1 >> 16 & 0xFF;
    int i = paramInt1 >> 8 & 0xFF;
    paramInt1 &= 0xFF;
    return k + (int)(((paramInt2 >> 24 & 0xFF) - k) * paramFloat) << 24 | j + (int)(((paramInt2 >> 16 & 0xFF) - j) * paramFloat) << 16 | i + (int)(((paramInt2 >> 8 & 0xFF) - i) * paramFloat) << 8 | paramInt1 + (int)(paramFloat * ((paramInt2 & 0xFF) - paramInt1));
  }
  
  public static final int exactlyMeasure(float paramFloat) {
    return exactlyMeasure((int)paramFloat);
  }
  
  public static final int exactlyMeasure(int paramInt) {
    return View.MeasureSpec.makeMeasureSpec(paramInt, 1073741824);
  }
  
  public static final View getChildOrNull(View paramView, int paramInt) {
    Intrinsics.checkNotNullParameter(paramView, "<this>");
    View view = paramView;
    if (paramView instanceof ViewGroup)
      if (paramInt >= 0 && paramInt < ((ViewGroup)paramView).getChildCount()) {
        view = ((ViewGroup)paramView).getChildAt(paramInt);
      } else {
        view = null;
      }  
    return view;
  }
  
  public static final float getDp() {
    return (Resources.getSystem().getDisplayMetrics()).density;
  }
  
  public static final int getDpi() {
    return (int)getDp();
  }
  
  public static final int getDpi(View paramView) {
    Intrinsics.checkNotNullParameter(paramView, "<this>");
    return (int)(paramView.getContext().getResources().getDisplayMetrics()).density;
  }
  
  public static final Rect getLocationInParent(View paramView1, View paramView2, Rect paramRect) {
    Intrinsics.checkNotNullParameter(paramView1, "<this>");
    Intrinsics.checkNotNullParameter(paramRect, "result");
    View view = paramView2;
    if (paramView2 == null) {
      ViewParent viewParent = paramView1.getParent();
      if (viewParent instanceof View) {
        view = (View)viewParent;
      } else {
        view = null;
      } 
    } 
    if (view == null) {
      getViewRect(paramView1, paramRect);
    } else {
      paramRect.set(0, 0, 0, 0);
      if (!Intrinsics.areEqual(paramView1, view))
        getLocationInParent$doIt(paramView1, view, paramRect); 
      paramRect.right = paramRect.left + paramView1.getMeasuredWidth();
      paramRect.bottom = paramRect.top + paramView1.getMeasuredHeight();
    } 
    return paramRect;
  }
  
  private static final void getLocationInParent$doIt(View paramView1, View paramView2, Rect paramRect) {
    ViewParent viewParent = paramView1.getParent();
    if (viewParent instanceof View) {
      paramRect.left += paramView1.getLeft();
      paramRect.top += paramView1.getTop();
      if (!Intrinsics.areEqual(viewParent, paramView2))
        getLocationInParent$doIt((View)viewParent, paramView2, paramRect); 
    } 
  }
  
  public static final int getScreenHeight(View paramView) {
    Intrinsics.checkNotNullParameter(paramView, "<this>");
    return (paramView.getContext().getResources().getDisplayMetrics()).heightPixels;
  }
  
  public static final int getScreenWidth(View paramView) {
    Intrinsics.checkNotNullParameter(paramView, "<this>");
    return (paramView.getContext().getResources().getDisplayMetrics()).widthPixels;
  }
  
  public static final int getViewDrawHeight(View paramView) {
    Intrinsics.checkNotNullParameter(paramView, "<this>");
    return paramView.getMeasuredHeight() - paramView.getPaddingTop() - paramView.getPaddingBottom();
  }
  
  public static final int getViewDrawWidth(View paramView) {
    Intrinsics.checkNotNullParameter(paramView, "<this>");
    return paramView.getMeasuredWidth() - paramView.getPaddingLeft() - paramView.getPaddingRight();
  }
  
  public static final Rect getViewRect(View paramView, int paramInt1, int paramInt2, Rect paramRect) {
    Intrinsics.checkNotNullParameter(paramView, "<this>");
    Intrinsics.checkNotNullParameter(paramRect, "result");
    int[] arrayOfInt = new int[2];
    paramView.getLocationOnScreen(arrayOfInt);
    paramInt1 = arrayOfInt[0] + paramInt1;
    paramInt2 = arrayOfInt[1] + paramInt2;
    paramRect.set(paramInt1, paramInt2, paramView.getMeasuredWidth() + paramInt1, paramView.getMeasuredHeight() + paramInt2);
    return paramRect;
  }
  
  public static final Rect getViewRect(View paramView, Rect paramRect) {
    Intrinsics.checkNotNullParameter(paramView, "<this>");
    Intrinsics.checkNotNullParameter(paramRect, "result");
    Context context = paramView.getContext();
    if (context instanceof Activity) {
      Activity activity = (Activity)context;
    } else {
      context = null;
    } 
    if (context != null) {
      context.getWindow().getDecorView().getGlobalVisibleRect(paramRect);
      if (paramRect.width() > paramRect.height()) {
        int i = navBarHeight(context);
        return getViewRect(paramView, i, 0, paramRect);
      } 
    } 
    boolean bool = false;
    return getViewRect(paramView, bool, 0, paramRect);
  }
  
  public static final boolean have(int paramInt1, int paramInt2) {
    boolean bool2 = false;
    boolean bool1 = bool2;
    if (paramInt1 != 0)
      if (paramInt2 == 0) {
        bool1 = bool2;
      } else {
        if (paramInt1 == 0 && paramInt2 == 0)
          return true; 
        if (paramInt1 <= 0 || paramInt2 <= 0) {
          bool1 = bool2;
          if (paramInt1 < 0) {
            bool1 = bool2;
            if (paramInt2 < 0)
              bool1 = bool2; 
          } 
          return bool1;
        } 
        bool1 = bool2;
      }  
    return bool1;
  }
  
  public static final View inflate(ViewGroup paramViewGroup, int paramInt, boolean paramBoolean) {
    Intrinsics.checkNotNullParameter(paramViewGroup, "<this>");
    if (paramInt == -1)
      return (View)paramViewGroup; 
    View view = LayoutInflater.from(paramViewGroup.getContext()).inflate(paramInt, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    Intrinsics.checkNotNull(view);
    return view;
  }
  
  public static final <T> boolean isChange(List<? extends T> paramList1, List<? extends T> paramList2) {
    if (size(paramList1) != size(paramList2))
      return true; 
    if (paramList1 != null) {
      Iterator<? extends T> iterator = paramList1.iterator();
      for (byte b = 0; iterator.hasNext(); b++) {
        T t = iterator.next();
        if (b)
          CollectionsKt.throwIndexOverflow(); 
        if (paramList2 != null) {
          Object object = CollectionsKt.getOrNull(paramList2, b);
        } else {
          paramList1 = null;
        } 
        if (!Intrinsics.areEqual(t, paramList1))
          return true; 
      } 
    } 
    return false;
  }
  
  public static final boolean isHorizontal(int paramInt) {
    boolean bool;
    if (paramInt == 0) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public static final boolean isVertical(int paramInt) {
    boolean bool = true;
    if (paramInt != 1)
      bool = false; 
    return bool;
  }
  
  public static final void loge(Object paramObject) {
    Intrinsics.checkNotNullParameter(paramObject, "<this>");
    Log.e("DslTabLayout", String.valueOf(paramObject));
  }
  
  public static final void logi(Object paramObject) {
    Intrinsics.checkNotNullParameter(paramObject, "<this>");
    Log.i("DslTabLayout", String.valueOf(paramObject));
  }
  
  public static final void logw(Object paramObject) {
    Intrinsics.checkNotNullParameter(paramObject, "<this>");
    Log.w("DslTabLayout", String.valueOf(paramObject));
  }
  
  public static final int navBarHeight(Context paramContext) {
    boolean bool;
    Intrinsics.checkNotNullParameter(paramContext, "context");
    if (paramContext instanceof Activity) {
      int i;
      Rect rect1 = new Rect();
      Rect rect2 = new Rect();
      Activity activity = (Activity)paramContext;
      activity.getWindow().getDecorView().getGlobalVisibleRect(rect1);
      activity.getWindow().findViewById(16908290).getGlobalVisibleRect(rect2);
      if (rect1.width() > rect1.height()) {
        bool = rect1.width();
        i = rect2.width();
      } else {
        bool = rect1.bottom;
        i = rect2.bottom;
      } 
      bool -= i;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public static final int remove(int paramInt1, int paramInt2) {
    return paramInt1 & (paramInt2 ^ 0xFFFFFFFF);
  }
  
  public static final int size(Collection<?> paramCollection) {
    boolean bool;
    if (paramCollection != null) {
      bool = paramCollection.size();
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public static final float textHeight(Paint paramPaint) {
    float f;
    if (paramPaint != null) {
      f = paramPaint.descent() - paramPaint.ascent();
    } else {
      f = 0.0F;
    } 
    return f;
  }
  
  public static final float textWidth(Paint paramPaint, String paramString) {
    boolean bool = TextUtils.isEmpty(paramString);
    float f = 0.0F;
    if (bool)
      return 0.0F; 
    if (paramPaint != null)
      f = paramPaint.measureText(paramString); 
    return f;
  }
  
  public static final Drawable tintDrawableColor(Drawable paramDrawable, int paramInt) {
    if (paramDrawable == null)
      return paramDrawable; 
    paramDrawable = DrawableCompat.wrap(paramDrawable).mutate();
    Intrinsics.checkNotNullExpressionValue(paramDrawable, "mutate(...)");
    DrawableCompat.setTint(paramDrawable, paramInt);
    return paramDrawable;
  }
  
  public static final void tintDrawableColor(View paramView, int paramInt) {
    Drawable drawable;
    boolean bool = paramView instanceof TextView;
    Drawable[] arrayOfDrawable = null;
    if (bool) {
      arrayOfDrawable = new Drawable[4];
      TextView textView = (TextView)paramView;
      Drawable[] arrayOfDrawable1 = textView.getCompoundDrawables();
      Intrinsics.checkNotNullExpressionValue(arrayOfDrawable1, "getCompoundDrawables(...)");
      Object[] arrayOfObject = (Object[])arrayOfDrawable1;
      int i = arrayOfObject.length;
      byte b2 = 0;
      for (byte b1 = 0; b2 < i; b1++) {
        drawable = (Drawable)arrayOfObject[b2];
        if (drawable != null) {
          drawable = tintDrawableColor(drawable, paramInt);
        } else {
          drawable = null;
        } 
        arrayOfDrawable[b1] = drawable;
        b2++;
      } 
      textView.setCompoundDrawables(arrayOfDrawable[0], arrayOfDrawable[1], arrayOfDrawable[2], arrayOfDrawable[3]);
    } else if (drawable instanceof ImageView) {
      Drawable drawable1;
      ImageView imageView = (ImageView)drawable;
      Drawable drawable2 = imageView.getDrawable();
      Drawable[] arrayOfDrawable1 = arrayOfDrawable;
      if (drawable2 != null)
        drawable1 = tintDrawableColor(drawable2, paramInt); 
      imageView.setImageDrawable(drawable1);
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\angcyo\tablayout\LibExKt.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */