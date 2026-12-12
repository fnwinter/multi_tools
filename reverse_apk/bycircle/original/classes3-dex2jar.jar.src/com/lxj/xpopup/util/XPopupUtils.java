package com.lxj.xpopup.util;

import android.animation.TimeInterpolator;
import android.app.ActionBar;
import android.app.Activity;
import android.content.ContentResolver;
import android.content.ContentValues;
import android.content.Context;
import android.content.ContextWrapper;
import android.content.Intent;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.Point;
import android.graphics.Rect;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.StateListDrawable;
import android.media.ExifInterface;
import android.net.Uri;
import android.os.Build;
import android.os.Environment;
import android.os.Handler;
import android.os.LocaleList;
import android.os.Looper;
import android.provider.MediaStore;
import android.renderscript.RenderScript;
import android.text.TextUtils;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.view.WindowManager;
import android.view.animation.LinearInterpolator;
import android.widget.EditText;
import android.widget.Toast;
import androidx.appcompat.app.ActionBar;
import androidx.appcompat.app.AppCompatActivity;
import com.lxj.xpopup.R;
import com.lxj.xpopup.core.BasePopupView;
import com.lxj.xpopup.interfaces.XPopupImageLoader;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.concurrent.Executors;

public class XPopupUtils {
  private static final char[] HEX_DIGITS_LOWER;
  
  private static final char[] HEX_DIGITS_UPPER = new char[] { 
      '0', '1', '2', '3', '4', '5', '6', '7', '8', '9', 
      'A', 'B', 'C', 'D', 'E', 'F' };
  
  private static int preKeyboardHeight;
  
  private static int sDecorViewDelta;
  
  static {
    HEX_DIGITS_LOWER = new char[] { 
        '0', '1', '2', '3', '4', '5', '6', '7', '8', '9', 
        'a', 'b', 'c', 'd', 'e', 'f' };
  }
  
  public static void applyPopupSize(ViewGroup paramViewGroup, int paramInt1, int paramInt2, int paramInt3, int paramInt4, Runnable paramRunnable) {
    paramViewGroup.post(new XPopupUtils$$ExternalSyntheticLambda1(paramViewGroup, paramInt1, paramInt3, paramInt2, paramInt4, paramRunnable));
  }
  
  public static String bytes2HexString(byte[] paramArrayOfbyte, boolean paramBoolean) {
    char[] arrayOfChar1;
    if (paramArrayOfbyte == null)
      return ""; 
    if (paramBoolean) {
      arrayOfChar1 = HEX_DIGITS_UPPER;
    } else {
      arrayOfChar1 = HEX_DIGITS_LOWER;
    } 
    int j = paramArrayOfbyte.length;
    if (j <= 0)
      return ""; 
    char[] arrayOfChar2 = new char[j << 1];
    byte b = 0;
    int i = 0;
    while (true) {
      int k = i;
      if (b < j) {
        byte b1 = paramArrayOfbyte[b];
        arrayOfChar2[k] = arrayOfChar1[b1 >> 4 & 0xF];
        i = k + 2;
        arrayOfChar2[k + 1] = arrayOfChar1[b1 & 0xF];
        b++;
        continue;
      } 
      return new String(arrayOfChar2);
    } 
  }
  
  public static int calculateInSampleSize(BitmapFactory.Options paramOptions, int paramInt1, int paramInt2) {
    int k = paramOptions.outHeight;
    int i = paramOptions.outWidth;
    int j = 1;
    while (true) {
      if (k > paramInt2 || i > paramInt1) {
        k >>= 1;
        i >>= 1;
        j <<= 1;
        continue;
      } 
      return j;
    } 
  }
  
  public static Activity context2Activity(Context paramContext) {
    while (paramContext instanceof ContextWrapper) {
      if (paramContext instanceof Activity)
        return (Activity)paramContext; 
      paramContext = ((ContextWrapper)paramContext).getBaseContext();
    } 
    return null;
  }
  
  public static Activity context2Activity(View paramView) {
    return context2Activity(paramView.getContext());
  }
  
  public static BitmapDrawable createBitmapDrawable(Context paramContext, int paramInt1, int paramInt2) {
    Bitmap bitmap = Bitmap.createBitmap(paramInt1, dp2px(paramContext, 1.5F), Bitmap.Config.ARGB_4444);
    Canvas canvas = new Canvas(bitmap);
    Paint paint = new Paint();
    paint.setColor(paramInt2);
    canvas.drawRect(0.0F, 0.0F, bitmap.getWidth(), bitmap.getHeight(), paint);
    BitmapDrawable bitmapDrawable = new BitmapDrawable(paramContext.getResources(), bitmap);
    bitmapDrawable.setGravity(80);
    return bitmapDrawable;
  }
  
  public static Drawable createDrawable(int paramInt, float paramFloat) {
    GradientDrawable gradientDrawable = new GradientDrawable();
    gradientDrawable.setShape(0);
    gradientDrawable.setColor(paramInt);
    gradientDrawable.setCornerRadius(paramFloat);
    return (Drawable)gradientDrawable;
  }
  
  public static Drawable createDrawable(int paramInt, float paramFloat1, float paramFloat2, float paramFloat3, float paramFloat4) {
    GradientDrawable gradientDrawable = new GradientDrawable();
    gradientDrawable.setShape(0);
    gradientDrawable.setColor(paramInt);
    gradientDrawable.setCornerRadii(new float[] { paramFloat1, paramFloat1, paramFloat2, paramFloat2, paramFloat3, paramFloat3, paramFloat4, paramFloat4 });
    return (Drawable)gradientDrawable;
  }
  
  public static StateListDrawable createSelector(Drawable paramDrawable1, Drawable paramDrawable2) {
    StateListDrawable stateListDrawable = new StateListDrawable();
    stateListDrawable.addState(new int[] { 16842908 }, paramDrawable2);
    stateListDrawable.addState(new int[0], paramDrawable1);
    return stateListDrawable;
  }
  
  public static int dp2px(Context paramContext, float paramFloat) {
    return (int)(paramFloat * (paramContext.getResources().getDisplayMetrics()).density + 0.5F);
  }
  
  public static void findAllEditText(ArrayList<EditText> paramArrayList, ViewGroup paramViewGroup) {
    for (byte b = 0; b < paramViewGroup.getChildCount(); b++) {
      View view = paramViewGroup.getChildAt(b);
      if (view instanceof EditText && view.getVisibility() == 0) {
        paramArrayList.add((EditText)view);
      } else if (view instanceof ViewGroup) {
        findAllEditText(paramArrayList, (ViewGroup)view);
      } 
    } 
  }
  
  public static int getActionBarHeight(Context paramContext) {
    ActionBar actionBar1;
    Activity activity = context2Activity(paramContext);
    int i = 0;
    byte b = 0;
    if (activity == null)
      return 0; 
    if (activity instanceof AppCompatActivity) {
      actionBar1 = ((AppCompatActivity)activity).getSupportActionBar();
      if (actionBar1 == null) {
        i = b;
      } else {
        i = actionBar1.getHeight();
      } 
      return i;
    } 
    ActionBar actionBar = actionBar1.getActionBar();
    if (actionBar != null)
      i = actionBar.getHeight(); 
    return i;
  }
  
  public static int getAppHeight(Context paramContext) {
    WindowManager windowManager = (WindowManager)paramContext.getSystemService("window");
    if (windowManager == null)
      return -1; 
    Point point = new Point();
    windowManager.getDefaultDisplay().getSize(point);
    return point.y;
  }
  
  public static int getAppWidth(Context paramContext) {
    WindowManager windowManager = (WindowManager)paramContext.getSystemService("window");
    if (windowManager == null)
      return -1; 
    Point point = new Point();
    windowManager.getDefaultDisplay().getSize(point);
    return point.x;
  }
  
  public static Bitmap getBitmap(File paramFile, int paramInt1, int paramInt2) {
    if (paramFile == null)
      return null; 
    BitmapFactory.Options options = new BitmapFactory.Options();
    options.inJustDecodeBounds = true;
    BitmapFactory.decodeFile(paramFile.getAbsolutePath(), options);
    options.inSampleSize = calculateInSampleSize(options, paramInt1, paramInt2);
    options.inJustDecodeBounds = false;
    return BitmapFactory.decodeFile(paramFile.getAbsolutePath(), options);
  }
  
  public static int getDecorViewInvisibleHeight(Window paramWindow) {
    if (paramWindow == null)
      return 0; 
    View view = paramWindow.getDecorView();
    if (view == null)
      return 0; 
    Rect rect = new Rect();
    view.getWindowVisibleDisplayFrame(rect);
    int i = Math.abs(view.getBottom() - rect.bottom);
    if (i <= getNavBarHeight(paramWindow)) {
      sDecorViewDelta = i;
      return 0;
    } 
    return i - sDecorViewDelta;
  }
  
  public static int[] getImageSize(File paramFile) {
    if (paramFile == null)
      return new int[] { 0, 0 }; 
    BitmapFactory.Options options = new BitmapFactory.Options();
    options.inJustDecodeBounds = true;
    BitmapFactory.decodeFile(paramFile.getAbsolutePath(), options);
    return new int[] { options.outWidth, options.outHeight };
  }
  
  public static String getImageType(File paramFile) {
    if (paramFile == null)
      return ""; 
    File file2 = null;
    IOException iOException3 = null;
    IOException iOException1 = iOException3;
    try {
      FileInputStream fileInputStream = new FileInputStream();
      iOException1 = iOException3;
      this(paramFile);
      try {
        byte[] arrayOfByte = new byte[12];
        if (fileInputStream.read(arrayOfByte) != -1) {
          String str = bytes2HexString(arrayOfByte, true).toUpperCase();
          if (str.contains("FFD8FF"))
            return "jpg"; 
          if (iOException.contains("89504E47"))
            return "png"; 
          if (iOException.contains("47494638"))
            return "gif"; 
          if (iOException.contains("49492A00") || iOException.contains("4D4D002A"))
            return "tiff"; 
          if (iOException.contains("424D"))
            return "bmp"; 
          if (iOException.startsWith("52494646") && iOException.endsWith("57454250"))
            return "webp"; 
          if (iOException.contains("00000100") || iOException.contains("00000200"))
            return "ico"; 
        } 
      } catch (IOException iOException) {
        FileInputStream fileInputStream1 = fileInputStream;
      } finally {
        paramFile = null;
      } 
    } catch (IOException iOException2) {
      paramFile = file2;
    } finally {}
    File file1 = paramFile;
    iOException2.printStackTrace();
    if (paramFile != null)
      paramFile.close(); 
    return "";
  }
  
  public static int getNavBarHeight(Window paramWindow) {
    boolean bool = isNavBarVisible(paramWindow);
    int i = 0;
    if (!bool)
      return 0; 
    if (paramWindow != null) {
      View view = paramWindow.findViewById(16908336);
      if (view == null)
        return 0; 
      if (view.getVisibility() == 0)
        i = view.getHeight(); 
      return i;
    } 
    Resources resources = Resources.getSystem();
    i = resources.getIdentifier("navigation_bar_height", "dimen", "android");
    return (i != 0) ? resources.getDimensionPixelSize(i) : 0;
  }
  
  public static int getRotateDegree(String paramString) {
    try {
      ExifInterface exifInterface = new ExifInterface();
      this(paramString);
      int i = exifInterface.getAttributeInt("Orientation", 1);
      return (i != 3) ? ((i != 6) ? ((i != 8) ? 0 : 270) : 90) : 180;
    } catch (Exception exception) {
      exception.printStackTrace();
      return -1;
    } 
  }
  
  public static int getScreenHeight(Context paramContext) {
    WindowManager windowManager = (WindowManager)paramContext.getSystemService("window");
    if (windowManager == null)
      return -1; 
    Point point = new Point();
    windowManager.getDefaultDisplay().getRealSize(point);
    return point.y;
  }
  
  public static int getScreenWidth(Context paramContext) {
    WindowManager windowManager = (WindowManager)paramContext.getSystemService("window");
    if (windowManager == null)
      return -1; 
    Point point = new Point();
    windowManager.getDefaultDisplay().getRealSize(point);
    return point.x;
  }
  
  public static int getStatusBarHeight(Window paramWindow) {
    Resources resources = Resources.getSystem();
    return resources.getDimensionPixelSize(resources.getIdentifier("status_bar_height", "dimen", "android"));
  }
  
  public static Rect getViewRect(View paramView) {
    Rect rect = new Rect();
    paramView.getGlobalVisibleRect(rect);
    return rect;
  }
  
  public static boolean hasSetKeyListener(View paramView) {
    boolean bool = false;
    try {
      Method method = Class.forName("android.view.View").getDeclaredMethod("getListenerInfo", new Class[0]);
      if (!method.isAccessible())
        method.setAccessible(true); 
      Object object = method.invoke(paramView, new Object[0]);
      Field field = Class.forName("android.view.View$ListenerInfo").getDeclaredField("mOnKeyListener");
      if (!field.isAccessible())
        field.setAccessible(true); 
      object = field.get(object);
      if (object != null)
        bool = true; 
    } catch (Exception exception) {}
    return bool;
  }
  
  public static boolean isInRect(float paramFloat1, float paramFloat2, Rect paramRect) {
    boolean bool;
    if (paramFloat1 >= paramRect.left && paramFloat1 <= paramRect.right && paramFloat2 >= paramRect.top && paramFloat2 <= paramRect.bottom) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public static boolean isLandscape(Context paramContext) {
    boolean bool;
    if ((paramContext.getResources().getConfiguration()).orientation == 2) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public static boolean isLayoutRtl(Context paramContext) {
    LocaleList localeList = paramContext.getResources().getConfiguration().getLocales();
    boolean bool = false;
    if (TextUtils.getLayoutDirectionFromLocale(localeList.get(0)) == 1)
      bool = true; 
    return bool;
  }
  
  public static boolean isNavBarVisible(Window paramWindow) {
    // Byte code:
    //   0: iconst_0
    //   1: istore #7
    //   3: iconst_0
    //   4: istore #6
    //   6: aload_0
    //   7: ifnonnull -> 12
    //   10: iconst_0
    //   11: ireturn
    //   12: aload_0
    //   13: invokevirtual getDecorView : ()Landroid/view/View;
    //   16: checkcast android/view/ViewGroup
    //   19: astore #8
    //   21: aload #8
    //   23: ifnonnull -> 28
    //   26: iconst_0
    //   27: ireturn
    //   28: aload #8
    //   30: invokevirtual getChildCount : ()I
    //   33: istore_2
    //   34: iconst_0
    //   35: istore_1
    //   36: iload_1
    //   37: iload_2
    //   38: if_icmpge -> 102
    //   41: aload #8
    //   43: iload_1
    //   44: invokevirtual getChildAt : (I)Landroid/view/View;
    //   47: astore #9
    //   49: aload #9
    //   51: invokevirtual getId : ()I
    //   54: istore_3
    //   55: iload_3
    //   56: iconst_m1
    //   57: if_icmpeq -> 96
    //   60: ldc_w 'navigationBarBackground'
    //   63: aload_0
    //   64: invokevirtual getContext : ()Landroid/content/Context;
    //   67: invokevirtual getResources : ()Landroid/content/res/Resources;
    //   70: iload_3
    //   71: invokevirtual getResourceEntryName : (I)Ljava/lang/String;
    //   74: invokevirtual equals : (Ljava/lang/Object;)Z
    //   77: ifeq -> 96
    //   80: aload #9
    //   82: invokevirtual getVisibility : ()I
    //   85: istore_3
    //   86: iload_3
    //   87: ifne -> 96
    //   90: iconst_1
    //   91: istore #4
    //   93: goto -> 105
    //   96: iinc #1, 1
    //   99: goto -> 36
    //   102: iconst_0
    //   103: istore #4
    //   105: iload #4
    //   107: istore #5
    //   109: iload #4
    //   111: ifeq -> 177
    //   114: invokestatic isSamsung : ()Z
    //   117: ifeq -> 156
    //   120: getstatic android/os/Build$VERSION.SDK_INT : I
    //   123: bipush #29
    //   125: if_icmpge -> 156
    //   128: aload_0
    //   129: invokevirtual getContext : ()Landroid/content/Context;
    //   132: invokevirtual getContentResolver : ()Landroid/content/ContentResolver;
    //   135: ldc_w 'navigationbar_hide_bar_enabled'
    //   138: invokestatic getInt : (Landroid/content/ContentResolver;Ljava/lang/String;)I
    //   141: istore_1
    //   142: iload #6
    //   144: istore #4
    //   146: iload_1
    //   147: ifne -> 153
    //   150: iconst_1
    //   151: istore #4
    //   153: iload #4
    //   155: ireturn
    //   156: iload #7
    //   158: istore #4
    //   160: aload #8
    //   162: invokevirtual getSystemUiVisibility : ()I
    //   165: iconst_2
    //   166: iand
    //   167: ifne -> 173
    //   170: iconst_1
    //   171: istore #4
    //   173: iload #4
    //   175: istore #5
    //   177: iload #5
    //   179: ireturn
    //   180: astore #9
    //   182: goto -> 102
    //   185: astore_0
    //   186: goto -> 156
    // Exception table:
    //   from	to	target	type
    //   60	86	180	android/content/res/Resources$NotFoundException
    //   128	142	185	java/lang/Exception
  }
  
  public static boolean isTablet() {
    boolean bool;
    if (((Resources.getSystem().getConfiguration()).screenLayout & 0xF) >= 3) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public static void moveDown(BasePopupView paramBasePopupView) {
    if (!(paramBasePopupView instanceof com.lxj.xpopup.core.PositionPopupView) && !(paramBasePopupView instanceof com.lxj.xpopup.core.AttachPopupView) && !(paramBasePopupView instanceof com.lxj.xpopup.core.BubbleAttachPopupView)) {
      if (paramBasePopupView instanceof com.lxj.xpopup.impl.FullScreenPopupView && paramBasePopupView.getPopupContentView().hasTransientState())
        return; 
      paramBasePopupView.getPopupContentView().animate().translationY(0.0F).setInterpolator((TimeInterpolator)new LinearInterpolator()).setDuration(100L).start();
    } 
  }
  
  public static void moveUpToKeyboard(int paramInt, final BasePopupView pv) {
    preKeyboardHeight = paramInt;
    pv.post(new Runnable() {
          final BasePopupView val$pv;
          
          public void run() {
            XPopupUtils.moveUpToKeyboardInternal(XPopupUtils.preKeyboardHeight, pv);
          }
        });
  }
  
  private static void moveUpToKeyboardInternal(int paramInt, BasePopupView paramBasePopupView) {
    // Byte code:
    //   0: aload_1
    //   1: getfield popupInfo : Lcom/lxj/xpopup/core/PopupInfo;
    //   4: ifnull -> 348
    //   7: aload_1
    //   8: getfield popupInfo : Lcom/lxj/xpopup/core/PopupInfo;
    //   11: getfield isMoveUpToKeyboard : Ljava/lang/Boolean;
    //   14: invokevirtual booleanValue : ()Z
    //   17: ifne -> 23
    //   20: goto -> 348
    //   23: aload_1
    //   24: instanceof com/lxj/xpopup/core/PositionPopupView
    //   27: ifne -> 348
    //   30: aload_1
    //   31: instanceof com/lxj/xpopup/core/AttachPopupView
    //   34: ifne -> 348
    //   37: aload_1
    //   38: instanceof com/lxj/xpopup/core/BubbleAttachPopupView
    //   41: ifeq -> 47
    //   44: goto -> 348
    //   47: new java/util/ArrayList
    //   50: dup
    //   51: invokespecial <init> : ()V
    //   54: astore #5
    //   56: aload #5
    //   58: aload_1
    //   59: invokestatic findAllEditText : (Ljava/util/ArrayList;Landroid/view/ViewGroup;)V
    //   62: aload #5
    //   64: invokevirtual iterator : ()Ljava/util/Iterator;
    //   67: astore #6
    //   69: aload #6
    //   71: invokeinterface hasNext : ()Z
    //   76: ifeq -> 102
    //   79: aload #6
    //   81: invokeinterface next : ()Ljava/lang/Object;
    //   86: checkcast android/widget/EditText
    //   89: astore #5
    //   91: aload #5
    //   93: invokevirtual isFocused : ()Z
    //   96: ifeq -> 69
    //   99: goto -> 105
    //   102: aconst_null
    //   103: astore #5
    //   105: aload_1
    //   106: invokevirtual getPopupContentView : ()Landroid/view/View;
    //   109: invokevirtual getHeight : ()I
    //   112: istore_3
    //   113: aload_1
    //   114: invokevirtual getPopupContentView : ()Landroid/view/View;
    //   117: invokevirtual getWidth : ()I
    //   120: istore #4
    //   122: iload_3
    //   123: istore_2
    //   124: aload_1
    //   125: invokevirtual getPopupImplView : ()Landroid/view/View;
    //   128: ifnull -> 156
    //   131: iload_3
    //   132: aload_1
    //   133: invokevirtual getPopupImplView : ()Landroid/view/View;
    //   136: invokevirtual getMeasuredHeight : ()I
    //   139: invokestatic min : (II)I
    //   142: istore_2
    //   143: iload #4
    //   145: aload_1
    //   146: invokevirtual getPopupImplView : ()Landroid/view/View;
    //   149: invokevirtual getMeasuredWidth : ()I
    //   152: invokestatic min : (II)I
    //   155: pop
    //   156: aload_1
    //   157: invokevirtual getMeasuredHeight : ()I
    //   160: istore #4
    //   162: aload #5
    //   164: ifnull -> 193
    //   167: iconst_2
    //   168: newarray int
    //   170: astore #6
    //   172: aload #5
    //   174: aload #6
    //   176: invokevirtual getLocationInWindow : ([I)V
    //   179: aload #6
    //   181: iconst_1
    //   182: iaload
    //   183: aload #5
    //   185: invokevirtual getMeasuredHeight : ()I
    //   188: iadd
    //   189: istore_3
    //   190: goto -> 195
    //   193: iconst_0
    //   194: istore_3
    //   195: aload_1
    //   196: instanceof com/lxj/xpopup/impl/FullScreenPopupView
    //   199: ifne -> 289
    //   202: aload_1
    //   203: instanceof com/lxj/xpopup/core/DrawerPopupView
    //   206: ifeq -> 212
    //   209: goto -> 289
    //   212: aload_1
    //   213: instanceof com/lxj/xpopup/core/CenterPopupView
    //   216: ifeq -> 238
    //   219: iconst_0
    //   220: iload_2
    //   221: iload #4
    //   223: iadd
    //   224: iconst_2
    //   225: idiv
    //   226: iload_0
    //   227: iadd
    //   228: iload #4
    //   230: isub
    //   231: invokestatic max : (II)I
    //   234: istore_0
    //   235: goto -> 315
    //   238: aload_1
    //   239: instanceof com/lxj/xpopup/core/BottomPopupView
    //   242: ifeq -> 248
    //   245: goto -> 315
    //   248: aload_1
    //   249: instanceof com/lxj/xpopup/impl/PartShadowPopupView
    //   252: ifeq -> 284
    //   255: iload_3
    //   256: iload_0
    //   257: iadd
    //   258: iload #4
    //   260: isub
    //   261: i2f
    //   262: aload_1
    //   263: invokevirtual getPopupContentView : ()Landroid/view/View;
    //   266: invokevirtual getTranslationY : ()F
    //   269: fsub
    //   270: f2i
    //   271: istore_0
    //   272: aload #5
    //   274: ifnull -> 284
    //   277: iload_0
    //   278: ifle -> 284
    //   281: goto -> 315
    //   284: iconst_0
    //   285: istore_0
    //   286: goto -> 315
    //   289: iload_3
    //   290: iload_0
    //   291: iadd
    //   292: iload #4
    //   294: isub
    //   295: i2f
    //   296: aload_1
    //   297: invokevirtual getPopupContentView : ()Landroid/view/View;
    //   300: invokevirtual getTranslationY : ()F
    //   303: fsub
    //   304: f2i
    //   305: istore_0
    //   306: aload #5
    //   308: ifnull -> 284
    //   311: iload_0
    //   312: ifle -> 284
    //   315: aload_1
    //   316: invokevirtual getPopupContentView : ()Landroid/view/View;
    //   319: invokevirtual animate : ()Landroid/view/ViewPropertyAnimator;
    //   322: iload_0
    //   323: ineg
    //   324: i2f
    //   325: invokevirtual translationY : (F)Landroid/view/ViewPropertyAnimator;
    //   328: sipush #180
    //   331: i2l
    //   332: invokevirtual setDuration : (J)Landroid/view/ViewPropertyAnimator;
    //   335: new androidx/interpolator/view/animation/LinearOutSlowInInterpolator
    //   338: dup
    //   339: invokespecial <init> : ()V
    //   342: invokevirtual setInterpolator : (Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;
    //   345: invokevirtual start : ()V
    //   348: return
  }
  
  public static Bitmap renderScriptBlur(Context paramContext, Bitmap paramBitmap, float paramFloat, boolean paramBoolean) {
    if (!paramBoolean)
      paramBitmap = paramBitmap.copy(paramBitmap.getConfig(), true); 
    try {
      RenderScript renderScript = RenderScript.create(paramContext);
    } finally {
      paramBitmap = null;
    } 
    if (paramContext != null)
      paramContext.destroy(); 
    throw paramBitmap;
  }
  
  public static Bitmap rotate(Bitmap paramBitmap, int paramInt, float paramFloat1, float paramFloat2) {
    if (paramInt == 0)
      return paramBitmap; 
    Matrix matrix = new Matrix();
    matrix.setRotate(paramInt, paramFloat1, paramFloat2);
    return Bitmap.createBitmap(paramBitmap, 0, 0, paramBitmap.getWidth(), paramBitmap.getHeight(), matrix, true);
  }
  
  public static void saveBmpToAlbum(final Context context, final XPopupImageLoader imageLoader, final Object uri) {
    Executors.newSingleThreadExecutor().execute(new Runnable() {
          final Context val$context;
          
          final XPopupImageLoader val$imageLoader;
          
          final Object val$uri;
          
          public void run() {
            File file = imageLoader.getImageFile(context, uri);
            if (file == null) {
              Context context = context;
              XPopupUtils.showToast(context, context.getString(R.string.xpopup_image_not_exist));
              return;
            } 
            try {
              File file2 = new File();
              this(Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_DCIM), context.getPackageName());
              if (!file2.exists())
                file2.mkdirs(); 
              File file1 = new File();
              StringBuilder stringBuilder = new StringBuilder();
              this();
              this(file2, stringBuilder.append(System.currentTimeMillis()).append(".").append(XPopupUtils.getImageType(file)).toString());
              if (Build.VERSION.SDK_INT < 29) {
                Intent intent;
                if (file1.exists())
                  file1.delete(); 
                file1.createNewFile();
                FileOutputStream fileOutputStream = new FileOutputStream();
                this(file1);
                try {
                  FileInputStream fileInputStream = new FileInputStream();
                  this(file);
                  XPopupUtils.writeFileFromIS(fileOutputStream, fileInputStream);
                  fileOutputStream.close();
                  intent = new Intent();
                  this("android.intent.action.MEDIA_SCANNER_SCAN_FILE");
                  StringBuilder stringBuilder1 = new StringBuilder();
                  this("file://");
                  intent.setData(Uri.parse(stringBuilder1.append(file1.getAbsolutePath()).toString()));
                } finally {
                  file1 = null;
                } 
              } else {
                Uri uri1;
                Context context1;
                ContentValues contentValues = new ContentValues();
                this();
                contentValues.put("_display_name", file1.getName());
                contentValues.put("mime_type", "image/*");
                if (Environment.getExternalStorageState().equals("mounted")) {
                  uri1 = MediaStore.Images.Media.EXTERNAL_CONTENT_URI;
                } else {
                  uri1 = MediaStore.Images.Media.INTERNAL_CONTENT_URI;
                } 
                stringBuilder = new StringBuilder();
                this();
                contentValues.put("relative_path", stringBuilder.append(Environment.DIRECTORY_DCIM).append("/").append(context.getPackageName()).toString());
                contentValues.put("is_pending", Integer.valueOf(1));
                Uri uri2 = context.getContentResolver().insert(uri1, contentValues);
                if (uri2 == null) {
                  context1 = context;
                  XPopupUtils.showToast(context1, context1.getString(R.string.xpopup_saved_fail));
                  return;
                } 
                ContentResolver contentResolver = context.getContentResolver();
                OutputStream outputStream = contentResolver.openOutputStream(uri2);
                try {
                  FileInputStream fileInputStream = new FileInputStream();
                  this(file);
                  XPopupUtils.writeFileFromIS(outputStream, fileInputStream);
                  if (outputStream != null)
                    outputStream.close(); 
                  contentValues.clear();
                  contentValues.put("is_pending", Integer.valueOf(0));
                  contentResolver.update(uri2, contentValues, null, null);
                  context1 = context;
                } finally {
                  file = null;
                } 
                return;
              } 
              Context context = context;
              XPopupUtils.showToast(context, context.getString(R.string.xpopup_saved_to_gallery));
            } catch (Exception exception) {
              exception.printStackTrace();
              Context context = context;
              XPopupUtils.showToast(context, context.getString(R.string.xpopup_saved_fail));
            } 
          }
        });
  }
  
  public static void setCursorDrawableColor(EditText paramEditText, int paramInt) {}
  
  public static void setVisible(View paramView, boolean paramBoolean) {
    if (paramView != null) {
      byte b;
      if (paramBoolean) {
        b = 0;
      } else {
        b = 8;
      } 
      paramView.setVisibility(b);
    } 
  }
  
  public static void setWidthHeight(View paramView, int paramInt1, int paramInt2) {
    if (paramInt1 <= 0 && paramInt2 <= 0)
      return; 
    ViewGroup.LayoutParams layoutParams = paramView.getLayoutParams();
    if (paramInt1 > 0)
      layoutParams.width = paramInt1; 
    if (paramInt2 > 0)
      layoutParams.height = paramInt2; 
    paramView.setLayoutParams(layoutParams);
  }
  
  private static void showToast(final Context context, final String text) {
    (new Handler(Looper.getMainLooper())).post(new Runnable() {
          final Context val$context;
          
          final String val$text;
          
          public void run() {
            Context context = context;
            if (context != null)
              Toast.makeText(context, text, 0).show(); 
          }
        });
  }
  
  public static Bitmap view2Bitmap(View paramView) {
    return view2Bitmap(paramView, -1, 1);
  }
  
  public static Bitmap view2Bitmap(View paramView, int paramInt1, int paramInt2) {
    if (paramView == null)
      return null; 
    boolean bool2 = paramView.isDrawingCacheEnabled();
    boolean bool1 = paramView.willNotCacheDrawing();
    paramView.setDrawingCacheEnabled(true);
    paramView.setWillNotCacheDrawing(false);
    Bitmap bitmap2 = paramView.getDrawingCache();
    if (bitmap2 == null) {
      paramView.measure(View.MeasureSpec.makeMeasureSpec(0, 0), View.MeasureSpec.makeMeasureSpec(0, 0));
      paramView.layout(0, 0, paramView.getMeasuredWidth(), paramView.getMeasuredHeight());
      paramView.buildDrawingCache();
      bitmap2 = paramView.getDrawingCache();
      if (bitmap2 != null) {
        int i = bitmap2.getWidth();
        if (paramInt1 <= 0)
          paramInt1 = bitmap2.getHeight(); 
        bitmap2 = Bitmap.createBitmap(bitmap2, 0, 0, i, paramInt1);
      } else {
        int i = paramView.getMeasuredWidth();
        if (paramInt1 <= 0)
          paramInt1 = paramView.getMeasuredHeight(); 
        bitmap2 = Bitmap.createBitmap(i, paramInt1, Bitmap.Config.ARGB_8888);
        paramView.draw(new Canvas(bitmap2));
      } 
    } else {
      int i = bitmap2.getWidth();
      if (paramInt1 <= 0)
        paramInt1 = bitmap2.getHeight(); 
      bitmap2 = Bitmap.createBitmap(bitmap2, 0, 0, i, paramInt1);
    } 
    paramView.destroyDrawingCache();
    paramView.setWillNotCacheDrawing(bool1);
    paramView.setDrawingCacheEnabled(bool2);
    Bitmap bitmap1 = Bitmap.createScaledBitmap(bitmap2, paramView.getMeasuredWidth() / paramInt2, paramView.getMeasuredHeight() / paramInt2, true);
    if (!bitmap2.isRecycled() && bitmap2 != bitmap1)
      bitmap2.recycle(); 
    return bitmap1;
  }
  
  private static boolean writeFileFromIS(OutputStream paramOutputStream, InputStream paramInputStream) {
    // Byte code:
    //   0: aconst_null
    //   1: astore #5
    //   3: aconst_null
    //   4: astore #6
    //   6: aload #6
    //   8: astore_3
    //   9: new java/io/BufferedOutputStream
    //   12: astore #4
    //   14: aload #6
    //   16: astore_3
    //   17: aload #4
    //   19: aload_0
    //   20: invokespecial <init> : (Ljava/io/OutputStream;)V
    //   23: sipush #8192
    //   26: newarray byte
    //   28: astore_0
    //   29: aload_1
    //   30: aload_0
    //   31: iconst_0
    //   32: sipush #8192
    //   35: invokevirtual read : ([BII)I
    //   38: istore_2
    //   39: iload_2
    //   40: iconst_m1
    //   41: if_icmpeq -> 55
    //   44: aload #4
    //   46: aload_0
    //   47: iconst_0
    //   48: iload_2
    //   49: invokevirtual write : ([BII)V
    //   52: goto -> 29
    //   55: aload_1
    //   56: invokevirtual close : ()V
    //   59: goto -> 67
    //   62: astore_0
    //   63: aload_0
    //   64: invokevirtual printStackTrace : ()V
    //   67: aload #4
    //   69: invokevirtual close : ()V
    //   72: goto -> 80
    //   75: astore_0
    //   76: aload_0
    //   77: invokevirtual printStackTrace : ()V
    //   80: iconst_1
    //   81: ireturn
    //   82: astore_0
    //   83: aload #4
    //   85: astore_3
    //   86: goto -> 145
    //   89: astore_3
    //   90: aload #4
    //   92: astore_0
    //   93: aload_3
    //   94: astore #4
    //   96: goto -> 108
    //   99: astore_0
    //   100: goto -> 145
    //   103: astore #4
    //   105: aload #5
    //   107: astore_0
    //   108: aload_0
    //   109: astore_3
    //   110: aload #4
    //   112: invokevirtual printStackTrace : ()V
    //   115: aload_1
    //   116: invokevirtual close : ()V
    //   119: goto -> 127
    //   122: astore_1
    //   123: aload_1
    //   124: invokevirtual printStackTrace : ()V
    //   127: aload_0
    //   128: ifnull -> 143
    //   131: aload_0
    //   132: invokevirtual close : ()V
    //   135: goto -> 143
    //   138: astore_0
    //   139: aload_0
    //   140: invokevirtual printStackTrace : ()V
    //   143: iconst_0
    //   144: ireturn
    //   145: aload_1
    //   146: invokevirtual close : ()V
    //   149: goto -> 157
    //   152: astore_1
    //   153: aload_1
    //   154: invokevirtual printStackTrace : ()V
    //   157: aload_3
    //   158: ifnull -> 173
    //   161: aload_3
    //   162: invokevirtual close : ()V
    //   165: goto -> 173
    //   168: astore_1
    //   169: aload_1
    //   170: invokevirtual printStackTrace : ()V
    //   173: aload_0
    //   174: athrow
    // Exception table:
    //   from	to	target	type
    //   9	14	103	java/io/IOException
    //   9	14	99	finally
    //   17	23	103	java/io/IOException
    //   17	23	99	finally
    //   23	29	89	java/io/IOException
    //   23	29	82	finally
    //   29	39	89	java/io/IOException
    //   29	39	82	finally
    //   44	52	89	java/io/IOException
    //   44	52	82	finally
    //   55	59	62	java/io/IOException
    //   67	72	75	java/io/IOException
    //   110	115	99	finally
    //   115	119	122	java/io/IOException
    //   131	135	138	java/io/IOException
    //   145	149	152	java/io/IOException
    //   161	165	168	java/io/IOException
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\lxj\xpopu\\util\XPopupUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */