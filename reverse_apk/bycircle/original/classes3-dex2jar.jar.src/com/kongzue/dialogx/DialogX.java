package com.kongzue.dialogx;

import android.content.Context;
import android.content.res.Resources;
import android.util.Log;
import com.kongzue.dialogx.interfaces.BaseDialog;
import com.kongzue.dialogx.interfaces.DialogLifecycleCallback;
import com.kongzue.dialogx.interfaces.DialogXStyle;
import com.kongzue.dialogx.style.MaterialStyle;
import com.kongzue.dialogx.util.DialogListBuilder;
import com.kongzue.dialogx.util.InputInfo;
import com.kongzue.dialogx.util.TextInfo;

public class DialogX {
  public static boolean DEBUGMODE = true;
  
  public static final String ERROR_INIT_TIPS = "DialogX.init: 初始化异常，context 为 null 或未初始化，详情请查看 https://github.com/kongzue/DialogX/wiki";
  
  public static boolean autoRunOnUIThread;
  
  public static boolean autoShowInputKeyboard;
  
  public static int backgroundColor;
  
  public static int bottomDialogNavbarColor;
  
  public static TextInfo buttonTextInfo;
  
  public static String cancelButtonText;
  
  public static boolean cancelable;
  
  public static boolean cancelableTipDialog;
  
  public static DialogLifecycleCallback<BaseDialog> dialogLifeCycleListener;
  
  public static int dialogMaxWidth;
  
  public static long enterAnimDuration;
  
  public static long exitAnimDuration;
  
  public static boolean globalHoverWindow;
  
  public static DialogXStyle globalStyle = (DialogXStyle)MaterialStyle.style();
  
  public static THEME globalTheme = THEME.LIGHT;
  
  public static IMPL_MODE implIMPLMode = IMPL_MODE.VIEW;
  
  public static InputInfo inputInfo;
  
  public static TextInfo menuTextInfo;
  
  public static TextInfo menuTitleInfo;
  
  public static TextInfo messageTextInfo;
  
  public static TextInfo okButtonTextInfo;
  
  public static boolean onlyOnePopNotification;
  
  public static boolean onlyOnePopTip;
  
  public static TextInfo popTextInfo;
  
  public static int tipBackgroundColor;
  
  public static int tipProgressColor;
  
  public static TextInfo tipTextInfo;
  
  public static THEME tipTheme;
  
  public static TextInfo titleTextInfo;
  
  public static int touchSlideTriggerThreshold;
  
  @Deprecated
  public static boolean useActivityLayoutTranslationNavigationBar;
  
  public static boolean useHaptic;
  
  static {
    autoShowInputKeyboard = true;
    onlyOnePopTip = false;
    onlyOnePopNotification = true;
    backgroundColor = -1;
    tipBackgroundColor = -1;
    tipProgressColor = -1;
    cancelable = true;
    cancelableTipDialog = false;
    enterAnimDuration = -1L;
    exitAnimDuration = -1L;
    autoRunOnUIThread = true;
    useHaptic = true;
    useActivityLayoutTranslationNavigationBar = false;
    bottomDialogNavbarColor = 0;
    touchSlideTriggerThreshold = dip2px(35.0F);
    globalHoverWindow = false;
  }
  
  private static int dip2px(float paramFloat) {
    return (int)(paramFloat * (Resources.getSystem().getDisplayMetrics()).density + 0.5F);
  }
  
  public static void error(Object paramObject) {
    if (DEBUGMODE)
      Log.e(">>>", paramObject.toString()); 
  }
  
  public static void init(Context paramContext) {
    if (paramContext == null) {
      error("DialogX.init: 初始化异常，context 为 null 或未初始化，详情请查看 https://github.com/kongzue/DialogX/wiki");
      return;
    } 
    BaseDialog.init(paramContext);
  }
  
  public static DialogListBuilder showDialogList(BaseDialog... paramVarArgs) {
    return DialogListBuilder.create(paramVarArgs).show();
  }
  
  public enum IMPL_MODE {
    DIALOG_FRAGMENT, FLOATING_ACTIVITY, VIEW, WINDOW;
    
    private static final IMPL_MODE[] $VALUES;
    
    static {
      IMPL_MODE iMPL_MODE4 = new IMPL_MODE("VIEW", 0);
      VIEW = iMPL_MODE4;
      IMPL_MODE iMPL_MODE2 = new IMPL_MODE("WINDOW", 1);
      WINDOW = iMPL_MODE2;
      IMPL_MODE iMPL_MODE1 = new IMPL_MODE("DIALOG_FRAGMENT", 2);
      DIALOG_FRAGMENT = iMPL_MODE1;
      IMPL_MODE iMPL_MODE3 = new IMPL_MODE("FLOATING_ACTIVITY", 3);
      FLOATING_ACTIVITY = iMPL_MODE3;
      $VALUES = new IMPL_MODE[] { iMPL_MODE4, iMPL_MODE2, iMPL_MODE1, iMPL_MODE3 };
    }
  }
  
  public enum THEME {
    AUTO, DARK, LIGHT;
    
    private static final THEME[] $VALUES;
    
    static {
      THEME tHEME2 = new THEME("LIGHT", 0);
      LIGHT = tHEME2;
      THEME tHEME3 = new THEME("DARK", 1);
      DARK = tHEME3;
      THEME tHEME1 = new THEME("AUTO", 2);
      AUTO = tHEME1;
      $VALUES = new THEME[] { tHEME2, tHEME3, tHEME1 };
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\kongzue\dialogx\DialogX.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */