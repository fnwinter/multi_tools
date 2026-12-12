package com.blankj.utilcode.util;

import android.app.Activity;
import android.content.Context;
import android.content.res.Resources;
import android.graphics.Point;
import android.os.Build;
import android.provider.Settings;
import android.util.TypedValue;
import android.view.Display;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.view.WindowManager;
import androidx.drawerlayout.widget.DrawerLayout;

public final class BarUtils {
  private static final int KEY_OFFSET = -123;
  
  private static final String TAG_OFFSET = "TAG_OFFSET";
  
  private static final String TAG_STATUS_BAR = "TAG_STATUS_BAR";
  
  private BarUtils() {
    throw new UnsupportedOperationException("u can't instantiate me...");
  }
  
  public static void addMarginTopEqualStatusBarHeight(View paramView) {
    paramView.setTag("TAG_OFFSET");
    Object object = paramView.getTag(-123);
    if (object != null && ((Boolean)object).booleanValue())
      return; 
    object = paramView.getLayoutParams();
    object.setMargins(((ViewGroup.MarginLayoutParams)object).leftMargin, ((ViewGroup.MarginLayoutParams)object).topMargin + getStatusBarHeight(), ((ViewGroup.MarginLayoutParams)object).rightMargin, ((ViewGroup.MarginLayoutParams)object).bottomMargin);
    paramView.setTag(-123, Boolean.valueOf(true));
  }
  
  private static void addMarginTopEqualStatusBarHeight(Window paramWindow) {
    View view = paramWindow.getDecorView().findViewWithTag("TAG_OFFSET");
    if (view == null)
      return; 
    addMarginTopEqualStatusBarHeight(view);
  }
  
  private static View applyStatusBarColor(Activity paramActivity, int paramInt, boolean paramBoolean) {
    return applyStatusBarColor(paramActivity.getWindow(), paramInt, paramBoolean);
  }
  
  private static View applyStatusBarColor(Window paramWindow, int paramInt, boolean paramBoolean) {
    View view1;
    ViewGroup viewGroup;
    if (paramBoolean) {
      viewGroup = (ViewGroup)paramWindow.getDecorView();
    } else {
      viewGroup = (ViewGroup)paramWindow.findViewById(16908290);
    } 
    View view2 = viewGroup.findViewWithTag("TAG_STATUS_BAR");
    if (view2 != null) {
      if (view2.getVisibility() == 8)
        view2.setVisibility(0); 
      view2.setBackgroundColor(paramInt);
      view1 = view2;
    } else {
      view1 = createStatusBarView(view1.getContext(), paramInt);
      viewGroup.addView(view1);
    } 
    return view1;
  }
  
  private static View createStatusBarView(Context paramContext, int paramInt) {
    View view = new View(paramContext);
    view.setLayoutParams(new ViewGroup.LayoutParams(-1, getStatusBarHeight()));
    view.setBackgroundColor(paramInt);
    view.setTag("TAG_STATUS_BAR");
    return view;
  }
  
  public static int getActionBarHeight() {
    TypedValue typedValue = new TypedValue();
    return Utils.getApp().getTheme().resolveAttribute(16843499, typedValue, true) ? TypedValue.complexToDimensionPixelSize(typedValue.data, Utils.getApp().getResources().getDisplayMetrics()) : 0;
  }
  
  public static int getNavBarColor(Activity paramActivity) {
    return getNavBarColor(paramActivity.getWindow());
  }
  
  public static int getNavBarColor(Window paramWindow) {
    return paramWindow.getNavigationBarColor();
  }
  
  public static int getNavBarHeight() {
    Resources resources = Resources.getSystem();
    int i = resources.getIdentifier("navigation_bar_height", "dimen", "android");
    return (i != 0) ? resources.getDimensionPixelSize(i) : 0;
  }
  
  private static String getResNameById(int paramInt) {
    try {
      return Utils.getApp().getResources().getResourceEntryName(paramInt);
    } catch (Exception exception) {
      return "";
    } 
  }
  
  public static int getStatusBarHeight() {
    Resources resources = Resources.getSystem();
    return resources.getDimensionPixelSize(resources.getIdentifier("status_bar_height", "dimen", "android"));
  }
  
  private static void hideStatusBarView(Activity paramActivity) {
    hideStatusBarView(paramActivity.getWindow());
  }
  
  private static void hideStatusBarView(Window paramWindow) {
    View view = ((ViewGroup)paramWindow.getDecorView()).findViewWithTag("TAG_STATUS_BAR");
    if (view == null)
      return; 
    view.setVisibility(8);
  }
  
  private static void invokePanels(String paramString) {
    try {
      Object object = Utils.getApp().getSystemService("statusbar");
      Class.forName("android.app.StatusBarManager").getMethod(paramString, new Class[0]).invoke(object, new Object[0]);
    } catch (Exception exception) {
      exception.printStackTrace();
    } 
  }
  
  public static boolean isNavBarLightMode(Activity paramActivity) {
    return isNavBarLightMode(paramActivity.getWindow());
  }
  
  public static boolean isNavBarLightMode(Window paramWindow) {
    boolean bool;
    if ((paramWindow.getDecorView().getSystemUiVisibility() & 0x10) != 0) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public static boolean isNavBarVisible(Activity paramActivity) {
    return isNavBarVisible(paramActivity.getWindow());
  }
  
  public static boolean isNavBarVisible(Window paramWindow) {
    boolean bool1;
    ViewGroup viewGroup = (ViewGroup)paramWindow.getDecorView();
    int j = viewGroup.getChildCount();
    boolean bool3 = false;
    boolean bool4 = false;
    int i = 0;
    while (true) {
      if (i < j) {
        View view = viewGroup.getChildAt(i);
        int k = view.getId();
        if (k != -1 && "navigationBarBackground".equals(getResNameById(k)) && view.getVisibility() == 0) {
          boolean bool = true;
          break;
        } 
        i++;
        continue;
      } 
      bool1 = false;
      break;
    } 
    boolean bool2 = bool1;
    if (bool1) {
      if (UtilsBridge.isSamsung() && Build.VERSION.SDK_INT < 29)
        try {
          i = Settings.Global.getInt(Utils.getApp().getContentResolver(), "navigationbar_hide_bar_enabled");
          bool1 = bool4;
          if (i == 0)
            bool1 = true; 
          return bool1;
        } catch (Exception exception) {} 
      bool1 = bool3;
      if ((viewGroup.getSystemUiVisibility() & 0x2) == 0)
        bool1 = true; 
      bool2 = bool1;
    } 
    return bool2;
  }
  
  public static boolean isStatusBarLightMode(Activity paramActivity) {
    return isStatusBarLightMode(paramActivity.getWindow());
  }
  
  public static boolean isStatusBarLightMode(Window paramWindow) {
    boolean bool;
    if ((paramWindow.getDecorView().getSystemUiVisibility() & 0x2000) != 0) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public static boolean isStatusBarVisible(Activity paramActivity) {
    boolean bool;
    if (((paramActivity.getWindow().getAttributes()).flags & 0x400) == 0) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public static boolean isSupportNavBar() {
    WindowManager windowManager = (WindowManager)Utils.getApp().getSystemService("window");
    boolean bool = false;
    if (windowManager == null)
      return false; 
    Display display = windowManager.getDefaultDisplay();
    Point point2 = new Point();
    Point point1 = new Point();
    display.getSize(point2);
    display.getRealSize(point1);
    if (point1.y != point2.y || point1.x != point2.x)
      bool = true; 
    return bool;
  }
  
  public static void setNavBarColor(Activity paramActivity, int paramInt) {
    setNavBarColor(paramActivity.getWindow(), paramInt);
  }
  
  public static void setNavBarColor(Window paramWindow, int paramInt) {
    paramWindow.addFlags(-2147483648);
    paramWindow.setNavigationBarColor(paramInt);
  }
  
  public static void setNavBarLightMode(Activity paramActivity, boolean paramBoolean) {
    setNavBarLightMode(paramActivity.getWindow(), paramBoolean);
  }
  
  public static void setNavBarLightMode(Window paramWindow, boolean paramBoolean) {
    View view = paramWindow.getDecorView();
    int i = view.getSystemUiVisibility();
    if (paramBoolean) {
      i |= 0x10;
    } else {
      i &= 0xFFFFFFEF;
    } 
    view.setSystemUiVisibility(i);
  }
  
  public static void setNavBarVisibility(Activity paramActivity, boolean paramBoolean) {
    setNavBarVisibility(paramActivity.getWindow(), paramBoolean);
  }
  
  public static void setNavBarVisibility(Window paramWindow, boolean paramBoolean) {
    ViewGroup viewGroup = (ViewGroup)paramWindow.getDecorView();
    int i = viewGroup.getChildCount();
    for (byte b = 0; b < i; b++) {
      View view = viewGroup.getChildAt(b);
      int j = view.getId();
      if (j != -1 && "navigationBarBackground".equals(getResNameById(j))) {
        if (paramBoolean) {
          j = 0;
        } else {
          j = 4;
        } 
        view.setVisibility(j);
      } 
    } 
    if (paramBoolean) {
      viewGroup.setSystemUiVisibility(viewGroup.getSystemUiVisibility() & 0xFFFFEDFD);
    } else {
      viewGroup.setSystemUiVisibility(viewGroup.getSystemUiVisibility() | 0x1202);
    } 
  }
  
  public static void setNotificationBarVisibility(boolean paramBoolean) {
    String str;
    if (paramBoolean) {
      str = "expandNotificationsPanel";
    } else {
      str = "collapsePanels";
    } 
    invokePanels(str);
  }
  
  public static View setStatusBarColor(Activity paramActivity, int paramInt) {
    return setStatusBarColor(paramActivity, paramInt, false);
  }
  
  public static View setStatusBarColor(Activity paramActivity, int paramInt, boolean paramBoolean) {
    transparentStatusBar(paramActivity);
    return applyStatusBarColor(paramActivity, paramInt, paramBoolean);
  }
  
  public static View setStatusBarColor(Window paramWindow, int paramInt) {
    return setStatusBarColor(paramWindow, paramInt, false);
  }
  
  public static View setStatusBarColor(Window paramWindow, int paramInt, boolean paramBoolean) {
    transparentStatusBar(paramWindow);
    return applyStatusBarColor(paramWindow, paramInt, paramBoolean);
  }
  
  public static void setStatusBarColor(View paramView, int paramInt) {
    Activity activity = UtilsBridge.getActivityByContext(paramView.getContext());
    if (activity == null)
      return; 
    transparentStatusBar(activity);
    paramView.setVisibility(0);
    ViewGroup.LayoutParams layoutParams = paramView.getLayoutParams();
    layoutParams.width = -1;
    layoutParams.height = getStatusBarHeight();
    paramView.setBackgroundColor(paramInt);
  }
  
  public static void setStatusBarColor4Drawer(DrawerLayout paramDrawerLayout, View paramView, int paramInt) {
    setStatusBarColor4Drawer(paramDrawerLayout, paramView, paramInt, false);
  }
  
  public static void setStatusBarColor4Drawer(DrawerLayout paramDrawerLayout, View paramView, int paramInt, boolean paramBoolean) {
    Activity activity = UtilsBridge.getActivityByContext(paramView.getContext());
    if (activity == null)
      return; 
    transparentStatusBar(activity);
    paramDrawerLayout.setFitsSystemWindows(false);
    setStatusBarColor(paramView, paramInt);
    int i = paramDrawerLayout.getChildCount();
    for (byte b = 0; b < i; b++)
      paramDrawerLayout.getChildAt(b).setFitsSystemWindows(false); 
    if (paramBoolean) {
      hideStatusBarView(activity);
    } else {
      setStatusBarColor(activity, paramInt, false);
    } 
  }
  
  public static void setStatusBarCustom(View paramView) {
    Activity activity = UtilsBridge.getActivityByContext(paramView.getContext());
    if (activity == null)
      return; 
    transparentStatusBar(activity);
    paramView.setVisibility(0);
    ViewGroup.LayoutParams layoutParams = paramView.getLayoutParams();
    if (layoutParams == null) {
      paramView.setLayoutParams(new ViewGroup.LayoutParams(-1, getStatusBarHeight()));
    } else {
      layoutParams.width = -1;
      layoutParams.height = getStatusBarHeight();
    } 
  }
  
  public static void setStatusBarLightMode(Activity paramActivity, boolean paramBoolean) {
    setStatusBarLightMode(paramActivity.getWindow(), paramBoolean);
  }
  
  public static void setStatusBarLightMode(Window paramWindow, boolean paramBoolean) {
    View view = paramWindow.getDecorView();
    int i = view.getSystemUiVisibility();
    if (paramBoolean) {
      i |= 0x2000;
    } else {
      i &= 0xFFFFDFFF;
    } 
    view.setSystemUiVisibility(i);
  }
  
  public static void setStatusBarVisibility(Activity paramActivity, boolean paramBoolean) {
    setStatusBarVisibility(paramActivity.getWindow(), paramBoolean);
  }
  
  public static void setStatusBarVisibility(Window paramWindow, boolean paramBoolean) {
    if (paramBoolean) {
      paramWindow.clearFlags(1024);
      showStatusBarView(paramWindow);
      addMarginTopEqualStatusBarHeight(paramWindow);
    } else {
      paramWindow.addFlags(1024);
      hideStatusBarView(paramWindow);
      subtractMarginTopEqualStatusBarHeight(paramWindow);
    } 
  }
  
  private static void showStatusBarView(Window paramWindow) {
    View view = ((ViewGroup)paramWindow.getDecorView()).findViewWithTag("TAG_STATUS_BAR");
    if (view == null)
      return; 
    view.setVisibility(0);
  }
  
  public static void subtractMarginTopEqualStatusBarHeight(View paramView) {
    Object object = paramView.getTag(-123);
    if (object != null && ((Boolean)object).booleanValue()) {
      object = paramView.getLayoutParams();
      object.setMargins(((ViewGroup.MarginLayoutParams)object).leftMargin, ((ViewGroup.MarginLayoutParams)object).topMargin - getStatusBarHeight(), ((ViewGroup.MarginLayoutParams)object).rightMargin, ((ViewGroup.MarginLayoutParams)object).bottomMargin);
      paramView.setTag(-123, Boolean.valueOf(false));
    } 
  }
  
  private static void subtractMarginTopEqualStatusBarHeight(Window paramWindow) {
    View view = paramWindow.getDecorView().findViewWithTag("TAG_OFFSET");
    if (view == null)
      return; 
    subtractMarginTopEqualStatusBarHeight(view);
  }
  
  public static void transparentNavBar(Activity paramActivity) {
    transparentNavBar(paramActivity.getWindow());
  }
  
  public static void transparentNavBar(Window paramWindow) {
    if (Build.VERSION.SDK_INT >= 29)
      paramWindow.setNavigationBarContrastEnforced(false); 
    paramWindow.setNavigationBarColor(0);
    View view = paramWindow.getDecorView();
    view.setSystemUiVisibility(view.getSystemUiVisibility() | 0x700);
  }
  
  public static void transparentStatusBar(Activity paramActivity) {
    transparentStatusBar(paramActivity.getWindow());
  }
  
  public static void transparentStatusBar(Window paramWindow) {
    paramWindow.clearFlags(67108864);
    paramWindow.addFlags(-2147483648);
    int i = paramWindow.getDecorView().getSystemUiVisibility();
    paramWindow.getDecorView().setSystemUiVisibility(i | 0x500);
    paramWindow.setStatusBarColor(0);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\blank\\utilcod\\util\BarUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */