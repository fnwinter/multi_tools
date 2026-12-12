package com.google.android.material.internal;

import android.content.Context;
import android.os.Build;
import android.view.Window;
import androidx.core.graphics.ColorUtils;
import androidx.core.view.WindowCompat;
import com.google.android.material.color.MaterialColors;

public class EdgeToEdgeUtils {
  private static final int EDGE_TO_EDGE_BAR_ALPHA = 128;
  
  public static void applyEdgeToEdge(Window paramWindow, boolean paramBoolean) {
    applyEdgeToEdge(paramWindow, paramBoolean, null, null);
  }
  
  public static void applyEdgeToEdge(Window paramWindow, boolean paramBoolean, Integer paramInteger1, Integer paramInteger2) {
    // Byte code:
    //   0: iconst_0
    //   1: istore #5
    //   3: aload_2
    //   4: ifnull -> 23
    //   7: aload_2
    //   8: invokevirtual intValue : ()I
    //   11: ifne -> 17
    //   14: goto -> 23
    //   17: iconst_0
    //   18: istore #4
    //   20: goto -> 26
    //   23: iconst_1
    //   24: istore #4
    //   26: aload_3
    //   27: ifnull -> 37
    //   30: aload_3
    //   31: invokevirtual intValue : ()I
    //   34: ifne -> 40
    //   37: iconst_1
    //   38: istore #5
    //   40: iload #4
    //   42: ifne -> 56
    //   45: aload_2
    //   46: astore #8
    //   48: aload_3
    //   49: astore #7
    //   51: iload #5
    //   53: ifeq -> 101
    //   56: aload_0
    //   57: invokevirtual getContext : ()Landroid/content/Context;
    //   60: ldc 16842801
    //   62: ldc -16777216
    //   64: invokestatic getColor : (Landroid/content/Context;II)I
    //   67: istore #6
    //   69: iload #4
    //   71: ifeq -> 80
    //   74: iload #6
    //   76: invokestatic valueOf : (I)Ljava/lang/Integer;
    //   79: astore_2
    //   80: aload_2
    //   81: astore #8
    //   83: aload_3
    //   84: astore #7
    //   86: iload #5
    //   88: ifeq -> 101
    //   91: iload #6
    //   93: invokestatic valueOf : (I)Ljava/lang/Integer;
    //   96: astore #7
    //   98: aload_2
    //   99: astore #8
    //   101: aload_0
    //   102: iload_1
    //   103: iconst_1
    //   104: ixor
    //   105: invokestatic setDecorFitsSystemWindows : (Landroid/view/Window;Z)V
    //   108: aload_0
    //   109: invokevirtual getContext : ()Landroid/content/Context;
    //   112: iload_1
    //   113: invokestatic getStatusBarColor : (Landroid/content/Context;Z)I
    //   116: istore #4
    //   118: aload_0
    //   119: invokevirtual getContext : ()Landroid/content/Context;
    //   122: iload_1
    //   123: invokestatic getNavigationBarColor : (Landroid/content/Context;Z)I
    //   126: istore #5
    //   128: aload_0
    //   129: iload #4
    //   131: invokevirtual setStatusBarColor : (I)V
    //   134: aload_0
    //   135: iload #5
    //   137: invokevirtual setNavigationBarColor : (I)V
    //   140: aload_0
    //   141: iload #4
    //   143: aload #8
    //   145: invokevirtual intValue : ()I
    //   148: invokestatic isColorLight : (I)Z
    //   151: invokestatic isUsingLightSystemBar : (IZ)Z
    //   154: invokestatic setLightStatusBar : (Landroid/view/Window;Z)V
    //   157: aload_0
    //   158: iload #5
    //   160: aload #7
    //   162: invokevirtual intValue : ()I
    //   165: invokestatic isColorLight : (I)Z
    //   168: invokestatic isUsingLightSystemBar : (IZ)Z
    //   171: invokestatic setLightNavigationBar : (Landroid/view/Window;Z)V
    //   174: return
  }
  
  private static int getNavigationBarColor(Context paramContext, boolean paramBoolean) {
    return (paramBoolean && Build.VERSION.SDK_INT < 27) ? ColorUtils.setAlphaComponent(MaterialColors.getColor(paramContext, 16843858, -16777216), 128) : (paramBoolean ? 0 : MaterialColors.getColor(paramContext, 16843858, -16777216));
  }
  
  private static int getStatusBarColor(Context paramContext, boolean paramBoolean) {
    return paramBoolean ? 0 : MaterialColors.getColor(paramContext, 16843857, -16777216);
  }
  
  private static boolean isUsingLightSystemBar(int paramInt, boolean paramBoolean) {
    return (MaterialColors.isColorLight(paramInt) || (paramInt == 0 && paramBoolean));
  }
  
  public static void setLightNavigationBar(Window paramWindow, boolean paramBoolean) {
    WindowCompat.getInsetsController(paramWindow, paramWindow.getDecorView()).setAppearanceLightNavigationBars(paramBoolean);
  }
  
  public static void setLightStatusBar(Window paramWindow, boolean paramBoolean) {
    WindowCompat.getInsetsController(paramWindow, paramWindow.getDecorView()).setAppearanceLightStatusBars(paramBoolean);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\internal\EdgeToEdgeUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */