package com.kongzue.dialogx.dialogs;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.AdapterView;
import android.widget.BaseAdapter;
import android.widget.ListAdapter;
import android.widget.RelativeLayout;
import com.kongzue.dialogx.DialogX;
import com.kongzue.dialogx.R;
import com.kongzue.dialogx.interfaces.BaseDialog;
import com.kongzue.dialogx.interfaces.BottomMenuListViewTouchEvent;
import com.kongzue.dialogx.interfaces.DialogLifecycleCallback;
import com.kongzue.dialogx.interfaces.DialogXAnimInterface;
import com.kongzue.dialogx.interfaces.DialogXStyle;
import com.kongzue.dialogx.interfaces.MenuItemTextInfoInterceptor;
import com.kongzue.dialogx.interfaces.OnBackPressedListener;
import com.kongzue.dialogx.interfaces.OnBackgroundMaskClickListener;
import com.kongzue.dialogx.interfaces.OnBindView;
import com.kongzue.dialogx.interfaces.OnDialogButtonClickListener;
import com.kongzue.dialogx.interfaces.OnIconChangeCallBack;
import com.kongzue.dialogx.interfaces.OnMenuItemClickListener;
import com.kongzue.dialogx.interfaces.OnMenuItemSelectListener;
import com.kongzue.dialogx.util.BottomMenuArrayAdapter;
import com.kongzue.dialogx.util.TextInfo;
import com.kongzue.dialogx.util.views.BottomDialogListView;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collection;
import java.util.List;

public class BottomMenu extends BottomDialog {
  public static final int ITEM_CLICK_DELAY = 100;
  
  private long lastClickTime = 0L;
  
  private BottomDialogListView listView;
  
  protected BottomMenu me = this;
  
  private MenuItemTextInfoInterceptor<BottomMenu> menuItemTextInfoInterceptor;
  
  private List<CharSequence> menuList;
  
  private BaseAdapter menuListAdapter;
  
  private OnIconChangeCallBack<BottomMenu> onIconChangeCallBack;
  
  protected OnMenuItemClickListener<BottomMenu> onMenuItemClickListener;
  
  protected SELECT_MODE selectMode = SELECT_MODE.NONE;
  
  protected int selectionIndex = -1;
  
  protected ArrayList<Integer> selectionItems;
  
  private float touchDownY;
  
  public static BottomMenu build() {
    return new BottomMenu();
  }
  
  public static BottomMenu build(DialogXStyle paramDialogXStyle) {
    return (new BottomMenu()).setStyle(paramDialogXStyle);
  }
  
  public static BottomMenu build(OnBindView<BottomDialog> paramOnBindView) {
    return (new BottomMenu()).setCustomView(paramOnBindView);
  }
  
  private boolean isSameSize(int paramInt) {
    List<CharSequence> list = this.menuList;
    boolean bool2 = true;
    boolean bool1 = bool2;
    if (list != null)
      if (list.size() == 0) {
        bool1 = bool2;
      } else if (this.menuList.size() == paramInt) {
        bool1 = bool2;
      } else {
        bool1 = false;
      }  
    return bool1;
  }
  
  public static BottomMenu show(int paramInt1, int paramInt2, List<CharSequence> paramList) {
    BottomMenu bottomMenu = new BottomMenu();
    bottomMenu.title = bottomMenu.getString(paramInt1);
    bottomMenu.message = bottomMenu.getString(paramInt2);
    bottomMenu.setMenuList(paramList);
    bottomMenu.show();
    return bottomMenu;
  }
  
  public static BottomMenu show(int paramInt1, int paramInt2, List<CharSequence> paramList, OnMenuItemClickListener<BottomMenu> paramOnMenuItemClickListener) {
    BottomMenu bottomMenu = new BottomMenu();
    bottomMenu.title = bottomMenu.getString(paramInt1);
    bottomMenu.message = bottomMenu.getString(paramInt2);
    bottomMenu.setOnMenuItemClickListener(paramOnMenuItemClickListener);
    bottomMenu.setMenuList(paramList);
    bottomMenu.show();
    return bottomMenu;
  }
  
  public static BottomMenu show(int paramInt1, int paramInt2, CharSequence[] paramArrayOfCharSequence) {
    BottomMenu bottomMenu = new BottomMenu();
    bottomMenu.title = bottomMenu.getString(paramInt1);
    bottomMenu.message = bottomMenu.getString(paramInt2);
    bottomMenu.setMenuList(paramArrayOfCharSequence);
    bottomMenu.show();
    return bottomMenu;
  }
  
  public static BottomMenu show(int paramInt1, int paramInt2, CharSequence[] paramArrayOfCharSequence, OnMenuItemClickListener<BottomMenu> paramOnMenuItemClickListener) {
    BottomMenu bottomMenu = new BottomMenu();
    bottomMenu.title = bottomMenu.getString(paramInt1);
    bottomMenu.message = bottomMenu.getString(paramInt2);
    bottomMenu.setMenuList(paramArrayOfCharSequence);
    bottomMenu.setOnMenuItemClickListener(paramOnMenuItemClickListener);
    bottomMenu.show();
    return bottomMenu;
  }
  
  public static BottomMenu show(int paramInt1, int paramInt2, String[] paramArrayOfString) {
    BottomMenu bottomMenu = new BottomMenu();
    bottomMenu.title = bottomMenu.getString(paramInt1);
    bottomMenu.message = bottomMenu.getString(paramInt2);
    bottomMenu.setMenuList(paramArrayOfString);
    bottomMenu.show();
    return bottomMenu;
  }
  
  public static BottomMenu show(int paramInt1, int paramInt2, String[] paramArrayOfString, OnMenuItemClickListener<BottomMenu> paramOnMenuItemClickListener) {
    BottomMenu bottomMenu = new BottomMenu();
    bottomMenu.title = bottomMenu.getString(paramInt1);
    bottomMenu.message = bottomMenu.getString(paramInt2);
    bottomMenu.setMenuList(paramArrayOfString);
    bottomMenu.setOnMenuItemClickListener(paramOnMenuItemClickListener);
    bottomMenu.show();
    return bottomMenu;
  }
  
  public static BottomMenu show(int paramInt, List<CharSequence> paramList) {
    BottomMenu bottomMenu = new BottomMenu();
    bottomMenu.title = bottomMenu.getString(paramInt);
    bottomMenu.setMenuList(paramList);
    bottomMenu.show();
    return bottomMenu;
  }
  
  public static BottomMenu show(int paramInt, List<CharSequence> paramList, OnMenuItemClickListener<BottomMenu> paramOnMenuItemClickListener) {
    BottomMenu bottomMenu = new BottomMenu();
    bottomMenu.title = bottomMenu.getString(paramInt);
    bottomMenu.setOnMenuItemClickListener(paramOnMenuItemClickListener);
    bottomMenu.setMenuList(paramList);
    bottomMenu.show();
    return bottomMenu;
  }
  
  public static BottomMenu show(int paramInt, CharSequence[] paramArrayOfCharSequence) {
    BottomMenu bottomMenu = new BottomMenu();
    bottomMenu.title = bottomMenu.getString(paramInt);
    bottomMenu.setMenuList(paramArrayOfCharSequence);
    bottomMenu.show();
    return bottomMenu;
  }
  
  public static BottomMenu show(int paramInt, CharSequence[] paramArrayOfCharSequence, OnMenuItemClickListener<BottomMenu> paramOnMenuItemClickListener) {
    BottomMenu bottomMenu = new BottomMenu();
    bottomMenu.title = bottomMenu.getString(paramInt);
    bottomMenu.setMenuList(paramArrayOfCharSequence);
    bottomMenu.setOnMenuItemClickListener(paramOnMenuItemClickListener);
    bottomMenu.show();
    return bottomMenu;
  }
  
  public static BottomMenu show(int paramInt, String[] paramArrayOfString) {
    BottomMenu bottomMenu = new BottomMenu();
    bottomMenu.title = bottomMenu.getString(paramInt);
    bottomMenu.setMenuList(paramArrayOfString);
    bottomMenu.show();
    return bottomMenu;
  }
  
  public static BottomMenu show(int paramInt, String[] paramArrayOfString, OnMenuItemClickListener<BottomMenu> paramOnMenuItemClickListener) {
    BottomMenu bottomMenu = new BottomMenu();
    bottomMenu.title = bottomMenu.getString(paramInt);
    bottomMenu.setMenuList(paramArrayOfString);
    bottomMenu.setOnMenuItemClickListener(paramOnMenuItemClickListener);
    bottomMenu.show();
    return bottomMenu;
  }
  
  public static BottomMenu show(CharSequence paramCharSequence1, CharSequence paramCharSequence2, List<CharSequence> paramList) {
    BottomMenu bottomMenu = new BottomMenu();
    bottomMenu.title = paramCharSequence1;
    bottomMenu.message = paramCharSequence2;
    bottomMenu.setMenuList(paramList);
    bottomMenu.show();
    return bottomMenu;
  }
  
  public static BottomMenu show(CharSequence paramCharSequence1, CharSequence paramCharSequence2, List<CharSequence> paramList, OnMenuItemClickListener<BottomMenu> paramOnMenuItemClickListener) {
    BottomMenu bottomMenu = new BottomMenu();
    bottomMenu.title = paramCharSequence1;
    bottomMenu.message = paramCharSequence2;
    bottomMenu.setMenuList(paramList);
    bottomMenu.setOnMenuItemClickListener(paramOnMenuItemClickListener);
    bottomMenu.show();
    return bottomMenu;
  }
  
  public static BottomMenu show(CharSequence paramCharSequence1, CharSequence paramCharSequence2, CharSequence[] paramArrayOfCharSequence) {
    BottomMenu bottomMenu = new BottomMenu();
    bottomMenu.title = paramCharSequence1;
    bottomMenu.message = paramCharSequence2;
    bottomMenu.setMenuList(paramArrayOfCharSequence);
    bottomMenu.show();
    return bottomMenu;
  }
  
  public static BottomMenu show(CharSequence paramCharSequence1, CharSequence paramCharSequence2, CharSequence[] paramArrayOfCharSequence, OnMenuItemClickListener<BottomMenu> paramOnMenuItemClickListener) {
    BottomMenu bottomMenu = new BottomMenu();
    bottomMenu.title = paramCharSequence1;
    bottomMenu.message = paramCharSequence2;
    bottomMenu.setMenuList(paramArrayOfCharSequence);
    bottomMenu.setOnMenuItemClickListener(paramOnMenuItemClickListener);
    bottomMenu.show();
    return bottomMenu;
  }
  
  public static BottomMenu show(CharSequence paramCharSequence1, CharSequence paramCharSequence2, String[] paramArrayOfString) {
    BottomMenu bottomMenu = new BottomMenu();
    bottomMenu.title = paramCharSequence1;
    bottomMenu.message = paramCharSequence2;
    bottomMenu.setMenuList(paramArrayOfString);
    bottomMenu.show();
    return bottomMenu;
  }
  
  public static BottomMenu show(CharSequence paramCharSequence1, CharSequence paramCharSequence2, String[] paramArrayOfString, OnMenuItemClickListener<BottomMenu> paramOnMenuItemClickListener) {
    BottomMenu bottomMenu = new BottomMenu();
    bottomMenu.title = paramCharSequence1;
    bottomMenu.message = paramCharSequence2;
    bottomMenu.setMenuList(paramArrayOfString);
    bottomMenu.setOnMenuItemClickListener(paramOnMenuItemClickListener);
    bottomMenu.show();
    return bottomMenu;
  }
  
  public static BottomMenu show(CharSequence paramCharSequence, List<CharSequence> paramList) {
    BottomMenu bottomMenu = new BottomMenu();
    bottomMenu.title = paramCharSequence;
    bottomMenu.setMenuList(paramList);
    bottomMenu.show();
    return bottomMenu;
  }
  
  public static BottomMenu show(CharSequence paramCharSequence, List<CharSequence> paramList, OnMenuItemClickListener<BottomMenu> paramOnMenuItemClickListener) {
    BottomMenu bottomMenu = new BottomMenu();
    bottomMenu.title = paramCharSequence;
    bottomMenu.setMenuList(paramList);
    bottomMenu.setOnMenuItemClickListener(paramOnMenuItemClickListener);
    bottomMenu.show();
    return bottomMenu;
  }
  
  public static BottomMenu show(CharSequence paramCharSequence, CharSequence[] paramArrayOfCharSequence) {
    BottomMenu bottomMenu = new BottomMenu();
    bottomMenu.title = paramCharSequence;
    bottomMenu.setMenuList(paramArrayOfCharSequence);
    bottomMenu.show();
    return bottomMenu;
  }
  
  public static BottomMenu show(CharSequence paramCharSequence, CharSequence[] paramArrayOfCharSequence, OnMenuItemClickListener<BottomMenu> paramOnMenuItemClickListener) {
    BottomMenu bottomMenu = new BottomMenu();
    bottomMenu.title = paramCharSequence;
    bottomMenu.setMenuList(paramArrayOfCharSequence);
    bottomMenu.setOnMenuItemClickListener(paramOnMenuItemClickListener);
    bottomMenu.show();
    return bottomMenu;
  }
  
  public static BottomMenu show(CharSequence paramCharSequence, String[] paramArrayOfString) {
    BottomMenu bottomMenu = new BottomMenu();
    bottomMenu.title = paramCharSequence;
    bottomMenu.setMenuList(paramArrayOfString);
    bottomMenu.show();
    return bottomMenu;
  }
  
  public static BottomMenu show(CharSequence paramCharSequence, String[] paramArrayOfString, OnMenuItemClickListener<BottomMenu> paramOnMenuItemClickListener) {
    BottomMenu bottomMenu = new BottomMenu();
    bottomMenu.title = paramCharSequence;
    bottomMenu.setMenuList(paramArrayOfString);
    bottomMenu.setOnMenuItemClickListener(paramOnMenuItemClickListener);
    bottomMenu.show();
    return bottomMenu;
  }
  
  public static BottomMenu show(String paramString1, String paramString2, List<CharSequence> paramList) {
    BottomMenu bottomMenu = new BottomMenu();
    bottomMenu.title = paramString1;
    bottomMenu.message = paramString2;
    bottomMenu.setMenuList(paramList);
    bottomMenu.show();
    return bottomMenu;
  }
  
  public static BottomMenu show(String paramString1, String paramString2, List<CharSequence> paramList, OnMenuItemClickListener<BottomMenu> paramOnMenuItemClickListener) {
    BottomMenu bottomMenu = new BottomMenu();
    bottomMenu.title = paramString1;
    bottomMenu.message = paramString2;
    bottomMenu.setMenuList(paramList);
    bottomMenu.setOnMenuItemClickListener(paramOnMenuItemClickListener);
    bottomMenu.show();
    return bottomMenu;
  }
  
  public static BottomMenu show(String paramString1, String paramString2, CharSequence[] paramArrayOfCharSequence) {
    BottomMenu bottomMenu = new BottomMenu();
    bottomMenu.title = paramString1;
    bottomMenu.message = paramString2;
    bottomMenu.setMenuList(paramArrayOfCharSequence);
    bottomMenu.show();
    return bottomMenu;
  }
  
  public static BottomMenu show(String paramString1, String paramString2, CharSequence[] paramArrayOfCharSequence, OnMenuItemClickListener<BottomMenu> paramOnMenuItemClickListener) {
    BottomMenu bottomMenu = new BottomMenu();
    bottomMenu.title = paramString1;
    bottomMenu.message = paramString2;
    bottomMenu.setMenuList(paramArrayOfCharSequence);
    bottomMenu.setOnMenuItemClickListener(paramOnMenuItemClickListener);
    bottomMenu.show();
    return bottomMenu;
  }
  
  public static BottomMenu show(String paramString1, String paramString2, String[] paramArrayOfString) {
    BottomMenu bottomMenu = new BottomMenu();
    bottomMenu.title = paramString1;
    bottomMenu.message = paramString2;
    bottomMenu.setMenuList(paramArrayOfString);
    bottomMenu.show();
    return bottomMenu;
  }
  
  public static BottomMenu show(String paramString1, String paramString2, String[] paramArrayOfString, OnMenuItemClickListener<BottomMenu> paramOnMenuItemClickListener) {
    BottomMenu bottomMenu = new BottomMenu();
    bottomMenu.title = paramString1;
    bottomMenu.message = paramString2;
    bottomMenu.setMenuList(paramArrayOfString);
    bottomMenu.setOnMenuItemClickListener(paramOnMenuItemClickListener);
    bottomMenu.show();
    return bottomMenu;
  }
  
  public static BottomMenu show(List<CharSequence> paramList) {
    BottomMenu bottomMenu = new BottomMenu();
    bottomMenu.setMenuList(paramList);
    bottomMenu.show();
    return bottomMenu;
  }
  
  public static BottomMenu show(List<CharSequence> paramList, OnMenuItemClickListener<BottomMenu> paramOnMenuItemClickListener) {
    BottomMenu bottomMenu = new BottomMenu();
    bottomMenu.setMenuList(paramList);
    bottomMenu.setOnMenuItemClickListener(paramOnMenuItemClickListener);
    bottomMenu.show();
    return bottomMenu;
  }
  
  public static BottomMenu show(CharSequence[] paramArrayOfCharSequence) {
    BottomMenu bottomMenu = new BottomMenu();
    bottomMenu.setMenuList(paramArrayOfCharSequence);
    bottomMenu.show();
    return bottomMenu;
  }
  
  public static BottomMenu show(CharSequence[] paramArrayOfCharSequence, OnMenuItemClickListener<BottomMenu> paramOnMenuItemClickListener) {
    BottomMenu bottomMenu = new BottomMenu();
    bottomMenu.setMenuList(paramArrayOfCharSequence);
    bottomMenu.setOnMenuItemClickListener(paramOnMenuItemClickListener);
    bottomMenu.show();
    return bottomMenu;
  }
  
  public static BottomMenu show(String[] paramArrayOfString) {
    BottomMenu bottomMenu = new BottomMenu();
    bottomMenu.setMenuList(paramArrayOfString);
    bottomMenu.show();
    return bottomMenu;
  }
  
  public static BottomMenu show(String[] paramArrayOfString, OnMenuItemClickListener<BottomMenu> paramOnMenuItemClickListener) {
    BottomMenu bottomMenu = new BottomMenu();
    bottomMenu.setMenuList(paramArrayOfString);
    bottomMenu.setOnMenuItemClickListener(paramOnMenuItemClickListener);
    bottomMenu.show();
    return bottomMenu;
  }
  
  public static BottomMenu showStringList(int paramInt1, int paramInt2, List<String> paramList) {
    BottomMenu bottomMenu = new BottomMenu();
    bottomMenu.title = bottomMenu.getString(paramInt1);
    bottomMenu.message = bottomMenu.getString(paramInt2);
    bottomMenu.setMenuStringList(paramList);
    bottomMenu.show();
    return bottomMenu;
  }
  
  public static BottomMenu showStringList(int paramInt1, int paramInt2, List<String> paramList, OnMenuItemClickListener<BottomMenu> paramOnMenuItemClickListener) {
    BottomMenu bottomMenu = new BottomMenu();
    bottomMenu.title = bottomMenu.getString(paramInt1);
    bottomMenu.message = bottomMenu.getString(paramInt2);
    bottomMenu.setMenuStringList(paramList);
    bottomMenu.setOnMenuItemClickListener(paramOnMenuItemClickListener);
    bottomMenu.show();
    return bottomMenu;
  }
  
  public static BottomMenu showStringList(CharSequence paramCharSequence1, CharSequence paramCharSequence2, List<String> paramList) {
    BottomMenu bottomMenu = new BottomMenu();
    bottomMenu.title = paramCharSequence1;
    bottomMenu.message = paramCharSequence2;
    bottomMenu.setMenuStringList(paramList);
    bottomMenu.show();
    return bottomMenu;
  }
  
  public static BottomMenu showStringList(CharSequence paramCharSequence1, CharSequence paramCharSequence2, List<String> paramList, OnMenuItemClickListener<BottomMenu> paramOnMenuItemClickListener) {
    BottomMenu bottomMenu = new BottomMenu();
    bottomMenu.title = paramCharSequence1;
    bottomMenu.message = paramCharSequence2;
    bottomMenu.setMenuStringList(paramList);
    bottomMenu.setOnMenuItemClickListener(paramOnMenuItemClickListener);
    bottomMenu.show();
    return bottomMenu;
  }
  
  public static BottomMenu showStringList(String paramString1, String paramString2, List<String> paramList) {
    BottomMenu bottomMenu = new BottomMenu();
    bottomMenu.title = paramString1;
    bottomMenu.message = paramString2;
    bottomMenu.setMenuStringList(paramList);
    bottomMenu.show();
    return bottomMenu;
  }
  
  public static BottomMenu showStringList(String paramString1, String paramString2, List<String> paramList, OnMenuItemClickListener<BottomMenu> paramOnMenuItemClickListener) {
    BottomMenu bottomMenu = new BottomMenu();
    bottomMenu.title = paramString1;
    bottomMenu.message = paramString2;
    bottomMenu.setMenuStringList(paramList);
    bottomMenu.setOnMenuItemClickListener(paramOnMenuItemClickListener);
    bottomMenu.show();
    return bottomMenu;
  }
  
  public static BottomMenu showStringList(List<String> paramList) {
    BottomMenu bottomMenu = new BottomMenu();
    bottomMenu.setMenuStringList(paramList);
    bottomMenu.show();
    return bottomMenu;
  }
  
  public static BottomMenu showStringList(List<String> paramList, OnMenuItemClickListener<BottomMenu> paramOnMenuItemClickListener) {
    BottomMenu bottomMenu = new BottomMenu();
    bottomMenu.setMenuStringList(paramList);
    bottomMenu.setOnMenuItemClickListener(paramOnMenuItemClickListener);
    bottomMenu.show();
    return bottomMenu;
  }
  
  public String dialogKey() {
    return getClass().getSimpleName() + "(" + Integer.toHexString(hashCode()) + ")";
  }
  
  public int getBackgroundColor() {
    return this.backgroundColor;
  }
  
  public float getBottomDialogMaxHeight() {
    return this.bottomDialogMaxHeight;
  }
  
  public CharSequence getCancelButton() {
    return this.cancelText;
  }
  
  public OnDialogButtonClickListener getCancelButtonClickListener() {
    return this.cancelButtonClickListener;
  }
  
  public TextInfo getCancelTextInfo() {
    return this.cancelTextInfo;
  }
  
  public View getCustomView() {
    return (this.onBindView == null) ? null : this.onBindView.getCustomView();
  }
  
  public BottomDialog.DialogImpl getDialogImpl() {
    return this.dialogImpl;
  }
  
  public DialogXAnimInterface<BottomDialog> getDialogXAnimImpl() {
    return this.dialogXAnimImpl;
  }
  
  public long getEnterAnimDuration() {
    return this.enterAnimDuration;
  }
  
  public long getExitAnimDuration() {
    return this.exitAnimDuration;
  }
  
  public MenuItemTextInfoInterceptor<BottomMenu> getMenuItemTextInfoInterceptor() {
    return this.menuItemTextInfoInterceptor;
  }
  
  public List<CharSequence> getMenuList() {
    return this.menuList;
  }
  
  public BaseAdapter getMenuListAdapter() {
    return this.menuListAdapter;
  }
  
  public TextInfo getMenuTextInfo() {
    return (this.menuTextInfo == null) ? DialogX.menuTextInfo : this.menuTextInfo;
  }
  
  public CharSequence getMessage() {
    return this.message;
  }
  
  public TextInfo getMessageTextInfo() {
    return this.messageTextInfo;
  }
  
  public CharSequence getOkButton() {
    return this.okText;
  }
  
  public OnBackPressedListener<BottomDialog> getOnBackPressedListener() {
    return this.onBackPressedListener;
  }
  
  public OnBackgroundMaskClickListener<BottomDialog> getOnBackgroundMaskClickListener() {
    return this.onBackgroundMaskClickListener;
  }
  
  public OnIconChangeCallBack<BottomMenu> getOnIconChangeCallBack() {
    return this.onIconChangeCallBack;
  }
  
  public OnMenuItemClickListener<BottomMenu> getOnMenuItemClickListener() {
    return this.onMenuItemClickListener;
  }
  
  public CharSequence getOtherButton() {
    return this.otherText;
  }
  
  public float getRadius() {
    return this.backgroundRadius;
  }
  
  public SELECT_MODE getSelectMode() {
    return this.selectMode;
  }
  
  public int getSelection() {
    return this.selectionIndex;
  }
  
  public ArrayList<Integer> getSelectionList() {
    return this.selectionItems;
  }
  
  public CharSequence getTitle() {
    return this.title;
  }
  
  public TextInfo getTitleTextInfo() {
    return this.titleTextInfo;
  }
  
  public boolean isAllowInterceptTouch() {
    return super.isAllowInterceptTouch();
  }
  
  public boolean isBkgInterceptTouch() {
    return this.bkgInterceptTouch;
  }
  
  public boolean isCancelable() {
    BaseDialog.BOOLEAN bOOLEAN = this.privateCancelable;
    boolean bool1 = true;
    boolean bool2 = true;
    if (bOOLEAN != null) {
      if (this.privateCancelable == BaseDialog.BOOLEAN.TRUE) {
        bool1 = bool2;
      } else {
        bool1 = false;
      } 
      return bool1;
    } 
    if (overrideCancelable != null) {
      if (overrideCancelable != BaseDialog.BOOLEAN.TRUE)
        bool1 = false; 
      return bool1;
    } 
    return this.cancelable;
  }
  
  protected void onDialogShow() {
    if (getDialogImpl() != null) {
      byte b;
      boolean bool;
      (getDialogImpl()).boxList.setVisibility(0);
      if (!isAllowInterceptTouch()) {
        (getDialogImpl()).bkg.setMaxHeight((int)this.bottomDialogMaxHeight);
        if (this.bottomDialogMaxHeight != 0.0F)
          this.dialogImpl.scrollView.lockScroll(true); 
      } 
      if (this.style.overrideBottomDialogRes() != null) {
        b = this.style.overrideBottomDialogRes().overrideMenuDividerDrawableRes(isLightTheme());
        bool = this.style.overrideBottomDialogRes().overrideMenuDividerHeight(isLightTheme());
      } else {
        b = 0;
        bool = true;
      } 
      int i = b;
      if (!b)
        if (isLightTheme()) {
          i = R.drawable.rect_dialogx_material_menu_split_divider;
        } else {
          i = R.drawable.rect_dialogx_material_menu_split_divider_night;
        }  
      if (!isLightTheme()) {
        this.listView = new BottomDialogListView(getDialogImpl(), (Context)getTopActivity(), R.style.DialogXCompatThemeDark);
      } else {
        this.listView = new BottomDialogListView(getDialogImpl(), (Context)getTopActivity());
      } 
      this.listView.setOverScrollMode(2);
      this.listView.setDivider(getResources().getDrawable(i));
      this.listView.setDividerHeight(bool);
      this.listView.setBottomMenuListViewTouchEvent(new BottomMenuListViewTouchEvent() {
            final BottomMenu this$0;
            
            public void down(MotionEvent param1MotionEvent) {
              BottomMenu bottomMenu = BottomMenu.this;
              BottomMenu.access$002(bottomMenu, (bottomMenu.getDialogImpl()).bkg.getY());
            }
          });
      this.listView.setOnItemClickListener(new AdapterView.OnItemClickListener() {
            final BottomMenu this$0;
            
            public void onItemClick(AdapterView<?> param1AdapterView, View param1View, int param1Int, long param1Long) {
              param1Long = System.currentTimeMillis();
              if (param1Long - BottomMenu.this.lastClickTime > 100L) {
                BottomMenu.access$102(BottomMenu.this, param1Long);
                if (Math.abs(BottomMenu.this.touchDownY - (BottomMenu.this.getDialogImpl()).bkg.getY()) > BottomMenu.this.dip2px(15.0F))
                  return; 
                int i = BottomMenu.null.$SwitchMap$com$kongzue$dialogx$dialogs$BottomMenu$SELECT_MODE[BottomMenu.this.selectMode.ordinal()];
                if (i != 1) {
                  if (i != 2) {
                    if (i == 3)
                      if (BottomMenu.this.onMenuItemClickListener instanceof OnMenuItemSelectListener) {
                        OnMenuItemSelectListener onMenuItemSelectListener = (OnMenuItemSelectListener)BottomMenu.this.onMenuItemClickListener;
                        if (!onMenuItemSelectListener.onClick(BottomMenu.this.me, BottomMenu.this.menuList.get(param1Int), param1Int)) {
                          BottomMenu.this.dismiss();
                        } else {
                          if (BottomMenu.this.selectionItems.contains(Integer.valueOf(param1Int))) {
                            BottomMenu.this.selectionItems.remove(new Integer(param1Int));
                          } else {
                            BottomMenu.this.selectionItems.add(Integer.valueOf(param1Int));
                          } 
                          BottomMenu.this.menuListAdapter.notifyDataSetInvalidated();
                          int[] arrayOfInt = new int[BottomMenu.this.selectionItems.size()];
                          CharSequence[] arrayOfCharSequence = new CharSequence[BottomMenu.this.selectionItems.size()];
                          for (param1Int = 0; param1Int < BottomMenu.this.selectionItems.size(); param1Int++) {
                            arrayOfInt[param1Int] = ((Integer)BottomMenu.this.selectionItems.get(param1Int)).intValue();
                            arrayOfCharSequence[param1Int] = BottomMenu.this.menuList.get(arrayOfInt[param1Int]);
                          } 
                          onMenuItemSelectListener.onMultiItemSelect(BottomMenu.this.me, arrayOfCharSequence, arrayOfInt);
                        } 
                      } else if (BottomMenu.this.onMenuItemClickListener != null) {
                        if (!BottomMenu.this.onMenuItemClickListener.onClick(BottomMenu.this.me, BottomMenu.this.menuList.get(param1Int), param1Int))
                          BottomMenu.this.dismiss(); 
                      } else {
                        BottomMenu.this.dismiss();
                      }  
                  } else if (BottomMenu.this.onMenuItemClickListener instanceof OnMenuItemSelectListener) {
                    OnMenuItemSelectListener onMenuItemSelectListener = (OnMenuItemSelectListener)BottomMenu.this.onMenuItemClickListener;
                    if (!onMenuItemSelectListener.onClick(BottomMenu.this.me, BottomMenu.this.menuList.get(param1Int), param1Int)) {
                      BottomMenu.this.dismiss();
                    } else {
                      BottomMenu.this.selectionIndex = param1Int;
                      BottomMenu.this.menuListAdapter.notifyDataSetInvalidated();
                      onMenuItemSelectListener.onOneItemSelect(BottomMenu.this.me, BottomMenu.this.menuList.get(param1Int), param1Int, true);
                    } 
                  } else if (BottomMenu.this.onMenuItemClickListener != null) {
                    if (!BottomMenu.this.onMenuItemClickListener.onClick(BottomMenu.this.me, BottomMenu.this.menuList.get(param1Int), param1Int))
                      BottomMenu.this.dismiss(); 
                  } else {
                    BottomMenu.this.dismiss();
                  } 
                } else if (BottomMenu.this.onMenuItemClickListener != null) {
                  if (!BottomMenu.this.onMenuItemClickListener.onClick(BottomMenu.this.me, BottomMenu.this.menuList.get(param1Int), param1Int))
                    BottomMenu.this.dismiss(); 
                } else {
                  BottomMenu.this.dismiss();
                } 
              } 
            }
          });
      if (this.style.overrideBottomDialogRes() != null && this.style.overrideBottomDialogRes().overrideMenuItemLayout(true, 0, 0, false) != 0)
        this.listView.setSelector(R.color.empty); 
      RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams(-1, -2);
      (getDialogImpl()).boxList.addView((View)this.listView, (ViewGroup.LayoutParams)layoutParams);
      refreshUI();
      this.listView.post(new Runnable() {
            final BottomMenu this$0;
            
            public void run() {
              if (BottomMenu.this.menuListAdapter instanceof BottomMenuArrayAdapter) {
                BottomMenuArrayAdapter bottomMenuArrayAdapter = (BottomMenuArrayAdapter)BottomMenu.this.menuListAdapter;
                final View selectItemView = BottomMenu.this.listView.getChildAt(BottomMenu.this.getSelection());
                if (view != null)
                  view.post(new Runnable() {
                        final BottomMenu.null this$1;
                        
                        final View val$selectItemView;
                        
                        public void run() {
                          selectItemView.setPressed(true);
                        }
                      }); 
              } 
            }
          });
    } 
  }
  
  public void preRefreshUI() {
    if (getDialogImpl() == null)
      return; 
    runOnMain(new Runnable() {
          final BottomMenu this$0;
          
          public void run() {
            BottomMenu.this.refreshUI();
          }
        });
  }
  
  public void refreshUI() {
    if (getDialogImpl() == null)
      return; 
    if (this.listView != null) {
      if (this.menuListAdapter == null)
        this.menuListAdapter = (BaseAdapter)new BottomMenuArrayAdapter(this.me, (Context)getTopActivity(), this.menuList); 
      if (this.listView.getAdapter() == null) {
        this.listView.setAdapter((ListAdapter)this.menuListAdapter);
      } else {
        ListAdapter listAdapter = this.listView.getAdapter();
        BaseAdapter baseAdapter = this.menuListAdapter;
        if (listAdapter != baseAdapter) {
          this.listView.setAdapter((ListAdapter)baseAdapter);
        } else {
          baseAdapter.notifyDataSetChanged();
        } 
      } 
    } 
    super.refreshUI();
  }
  
  public BottomMenu removeCustomView() {
    this.onBindView.clean();
    preRefreshUI();
    return this;
  }
  
  public BottomMenu setAllowInterceptTouch(boolean paramBoolean) {
    this.allowInterceptTouch = paramBoolean;
    preRefreshUI();
    return this;
  }
  
  public BottomMenu setBackgroundColor(int paramInt) {
    this.backgroundColor = paramInt;
    preRefreshUI();
    return this;
  }
  
  public BottomMenu setBackgroundColorRes(int paramInt) {
    this.backgroundColor = getColor(paramInt);
    preRefreshUI();
    return this;
  }
  
  public BottomMenu setBkgInterceptTouch(boolean paramBoolean) {
    this.bkgInterceptTouch = paramBoolean;
    return this;
  }
  
  public BottomMenu setBottomDialogMaxHeight(float paramFloat) {
    this.bottomDialogMaxHeight = paramFloat;
    return this;
  }
  
  public BottomMenu setCancelButton(int paramInt) {
    this.cancelText = getString(paramInt);
    preRefreshUI();
    return this;
  }
  
  public BottomMenu setCancelButton(int paramInt, OnDialogButtonClickListener<BottomDialog> paramOnDialogButtonClickListener) {
    this.cancelText = getString(paramInt);
    this.cancelButtonClickListener = paramOnDialogButtonClickListener;
    preRefreshUI();
    return this;
  }
  
  public BottomMenu setCancelButton(OnDialogButtonClickListener<BottomDialog> paramOnDialogButtonClickListener) {
    this.cancelButtonClickListener = paramOnDialogButtonClickListener;
    return this;
  }
  
  public BottomMenu setCancelButton(CharSequence paramCharSequence) {
    this.cancelText = paramCharSequence;
    preRefreshUI();
    return this;
  }
  
  public BottomMenu setCancelButton(CharSequence paramCharSequence, OnDialogButtonClickListener<BottomDialog> paramOnDialogButtonClickListener) {
    this.cancelText = paramCharSequence;
    this.cancelButtonClickListener = paramOnDialogButtonClickListener;
    preRefreshUI();
    return this;
  }
  
  public BottomMenu setCancelButtonClickListener(OnDialogButtonClickListener<BottomDialog> paramOnDialogButtonClickListener) {
    this.cancelButtonClickListener = paramOnDialogButtonClickListener;
    return this;
  }
  
  public BottomMenu setCancelTextInfo(TextInfo paramTextInfo) {
    this.cancelTextInfo = paramTextInfo;
    preRefreshUI();
    return this;
  }
  
  public BottomMenu setCancelable(boolean paramBoolean) {
    BaseDialog.BOOLEAN bOOLEAN;
    if (paramBoolean) {
      bOOLEAN = BaseDialog.BOOLEAN.TRUE;
    } else {
      bOOLEAN = BaseDialog.BOOLEAN.FALSE;
    } 
    this.privateCancelable = bOOLEAN;
    preRefreshUI();
    return this;
  }
  
  public BottomMenu setCustomView(OnBindView<BottomDialog> paramOnBindView) {
    this.onBindView = paramOnBindView;
    preRefreshUI();
    return this;
  }
  
  public BottomMenu setDialogImplMode(DialogX.IMPL_MODE paramIMPL_MODE) {
    this.dialogImplMode = paramIMPL_MODE;
    return this;
  }
  
  public BottomMenu setDialogLifecycleCallback(DialogLifecycleCallback<BottomDialog> paramDialogLifecycleCallback) {
    this.dialogLifecycleCallback = paramDialogLifecycleCallback;
    if (this.isShow)
      paramDialogLifecycleCallback.onShow(this.me); 
    return this;
  }
  
  public BottomMenu setDialogXAnimImpl(DialogXAnimInterface<BottomDialog> paramDialogXAnimInterface) {
    this.dialogXAnimImpl = paramDialogXAnimInterface;
    return this;
  }
  
  public BottomMenu setEnterAnimDuration(long paramLong) {
    this.enterAnimDuration = paramLong;
    return this;
  }
  
  public BottomMenu setExitAnimDuration(long paramLong) {
    this.exitAnimDuration = paramLong;
    return this;
  }
  
  public BottomMenu setMaskColor(int paramInt) {
    this.maskColor = paramInt;
    preRefreshUI();
    return this;
  }
  
  public BottomMenu setMaxWidth(int paramInt) {
    this.maxWidth = paramInt;
    refreshUI();
    return this;
  }
  
  public BottomMenu setMenuItemTextInfoInterceptor(MenuItemTextInfoInterceptor<BottomMenu> paramMenuItemTextInfoInterceptor) {
    this.menuItemTextInfoInterceptor = paramMenuItemTextInfoInterceptor;
    return this;
  }
  
  public BottomMenu setMenuList(List<CharSequence> paramList) {
    this.menuList = paramList;
    this.menuListAdapter = null;
    preRefreshUI();
    return this;
  }
  
  public BottomMenu setMenuList(CharSequence[] paramArrayOfCharSequence) {
    this.menuList = Arrays.asList(paramArrayOfCharSequence);
    this.menuListAdapter = null;
    preRefreshUI();
    return this;
  }
  
  public BottomMenu setMenuList(String[] paramArrayOfString) {
    ArrayList<CharSequence> arrayList = new ArrayList();
    this.menuList = arrayList;
    arrayList.addAll(Arrays.asList((CharSequence[])paramArrayOfString));
    this.menuListAdapter = null;
    preRefreshUI();
    return this;
  }
  
  public BottomMenu setMenuListAdapter(BaseAdapter paramBaseAdapter) {
    this.menuListAdapter = paramBaseAdapter;
    return this;
  }
  
  public BottomMenu setMenuStringList(List<String> paramList) {
    ArrayList<CharSequence> arrayList = new ArrayList();
    this.menuList = arrayList;
    arrayList.addAll((Collection)paramList);
    this.menuListAdapter = null;
    preRefreshUI();
    return this;
  }
  
  public BottomMenu setMenuTextInfo(TextInfo paramTextInfo) {
    this.menuTextInfo = paramTextInfo;
    return this;
  }
  
  public BottomMenu setMessage(int paramInt) {
    this.message = getString(paramInt);
    preRefreshUI();
    return this;
  }
  
  public BottomMenu setMessage(CharSequence paramCharSequence) {
    this.message = paramCharSequence;
    preRefreshUI();
    return this;
  }
  
  public BottomMenu setMessageTextInfo(TextInfo paramTextInfo) {
    this.messageTextInfo = paramTextInfo;
    preRefreshUI();
    return this;
  }
  
  public BottomMenu setMultiSelection() {
    this.selectMode = SELECT_MODE.MULTIPLE;
    this.selectionIndex = -1;
    this.selectionItems = new ArrayList<>();
    this.menuListAdapter = null;
    preRefreshUI();
    return this;
  }
  
  public BottomMenu setNoSelect() {
    this.selectMode = SELECT_MODE.NONE;
    this.selectionIndex = -1;
    this.selectionItems = null;
    this.menuListAdapter = null;
    preRefreshUI();
    return this;
  }
  
  public BottomMenu setOkButton(int paramInt) {
    this.okText = getString(paramInt);
    preRefreshUI();
    return this;
  }
  
  public BottomMenu setOkButton(int paramInt, OnDialogButtonClickListener<BottomDialog> paramOnDialogButtonClickListener) {
    this.okText = getString(paramInt);
    this.okButtonClickListener = paramOnDialogButtonClickListener;
    return this;
  }
  
  public BottomMenu setOkButton(OnDialogButtonClickListener<BottomDialog> paramOnDialogButtonClickListener) {
    this.okButtonClickListener = paramOnDialogButtonClickListener;
    return this;
  }
  
  public BottomMenu setOkButton(CharSequence paramCharSequence) {
    this.okText = paramCharSequence;
    preRefreshUI();
    return this;
  }
  
  public BottomMenu setOkButton(CharSequence paramCharSequence, OnDialogButtonClickListener<BottomDialog> paramOnDialogButtonClickListener) {
    this.okText = paramCharSequence;
    this.okButtonClickListener = paramOnDialogButtonClickListener;
    return this;
  }
  
  public BottomMenu setOnBackPressedListener(OnBackPressedListener<BottomDialog> paramOnBackPressedListener) {
    this.onBackPressedListener = paramOnBackPressedListener;
    preRefreshUI();
    return this;
  }
  
  public BottomMenu setOnBackgroundMaskClickListener(OnBackgroundMaskClickListener<BottomDialog> paramOnBackgroundMaskClickListener) {
    this.onBackgroundMaskClickListener = paramOnBackgroundMaskClickListener;
    return this;
  }
  
  public BottomMenu setOnIconChangeCallBack(OnIconChangeCallBack<BottomMenu> paramOnIconChangeCallBack) {
    this.onIconChangeCallBack = paramOnIconChangeCallBack;
    return this;
  }
  
  public BottomMenu setOnMenuItemClickListener(OnMenuItemClickListener<BottomMenu> paramOnMenuItemClickListener) {
    this.onMenuItemClickListener = paramOnMenuItemClickListener;
    return this;
  }
  
  public BottomMenu setOtherButton(int paramInt) {
    this.otherText = getString(paramInt);
    preRefreshUI();
    return this;
  }
  
  public BottomMenu setOtherButton(int paramInt, OnDialogButtonClickListener<BottomDialog> paramOnDialogButtonClickListener) {
    this.otherText = getString(paramInt);
    this.otherButtonClickListener = paramOnDialogButtonClickListener;
    return this;
  }
  
  public BottomMenu setOtherButton(OnDialogButtonClickListener<BottomDialog> paramOnDialogButtonClickListener) {
    this.otherButtonClickListener = paramOnDialogButtonClickListener;
    return this;
  }
  
  public BottomMenu setOtherButton(CharSequence paramCharSequence) {
    this.otherText = paramCharSequence;
    preRefreshUI();
    return this;
  }
  
  public BottomMenu setOtherButton(CharSequence paramCharSequence, OnDialogButtonClickListener<BottomDialog> paramOnDialogButtonClickListener) {
    this.otherText = paramCharSequence;
    this.otherButtonClickListener = paramOnDialogButtonClickListener;
    return this;
  }
  
  public BottomMenu setRadius(float paramFloat) {
    this.backgroundRadius = paramFloat;
    refreshUI();
    return this;
  }
  
  public BottomMenu setSelection(int paramInt) {
    this.selectMode = SELECT_MODE.SINGLE;
    this.selectionIndex = paramInt;
    this.selectionItems = null;
    this.menuListAdapter = null;
    preRefreshUI();
    return this;
  }
  
  public BottomMenu setSelection(List<Integer> paramList) {
    this.selectMode = SELECT_MODE.MULTIPLE;
    this.selectionIndex = -1;
    this.selectionItems = new ArrayList<>(paramList);
    this.menuListAdapter = null;
    preRefreshUI();
    return this;
  }
  
  public BottomMenu setSelection(int[] paramArrayOfint) {
    this.selectMode = SELECT_MODE.MULTIPLE;
    this.selectionIndex = -1;
    this.selectionItems = new ArrayList<>();
    if (paramArrayOfint != null) {
      int i = paramArrayOfint.length;
      for (byte b = 0; b < i; b++) {
        int j = paramArrayOfint[b];
        this.selectionItems.add(Integer.valueOf(j));
      } 
    } 
    this.menuListAdapter = null;
    preRefreshUI();
    return this;
  }
  
  public BottomMenu setSingleSelection() {
    this.selectMode = SELECT_MODE.SINGLE;
    this.selectionIndex = -1;
    this.selectionItems = null;
    this.menuListAdapter = null;
    preRefreshUI();
    return this;
  }
  
  public BottomMenu setStyle(DialogXStyle paramDialogXStyle) {
    this.style = paramDialogXStyle;
    return this;
  }
  
  public BottomMenu setTheme(DialogX.THEME paramTHEME) {
    this.theme = paramTHEME;
    return this;
  }
  
  public BottomMenu setTitle(int paramInt) {
    this.title = getString(paramInt);
    preRefreshUI();
    return this;
  }
  
  public BottomMenu setTitle(CharSequence paramCharSequence) {
    this.title = paramCharSequence;
    preRefreshUI();
    return this;
  }
  
  public BottomMenu setTitleIcon(int paramInt) {
    this.titleIcon = getResources().getDrawable(paramInt);
    refreshUI();
    return this;
  }
  
  public BottomMenu setTitleIcon(Bitmap paramBitmap) {
    this.titleIcon = (Drawable)new BitmapDrawable(getResources(), paramBitmap);
    refreshUI();
    return this;
  }
  
  public BottomMenu setTitleIcon(Drawable paramDrawable) {
    this.titleIcon = paramDrawable;
    refreshUI();
    return this;
  }
  
  public BottomMenu setTitleTextInfo(TextInfo paramTextInfo) {
    this.titleTextInfo = paramTextInfo;
    preRefreshUI();
    return this;
  }
  
  protected void shutdown() {
    dismiss();
  }
  
  public enum SELECT_MODE {
    MULTIPLE, NONE, SINGLE;
    
    private static final SELECT_MODE[] $VALUES;
    
    static {
      SELECT_MODE sELECT_MODE2 = new SELECT_MODE("NONE", 0);
      NONE = sELECT_MODE2;
      SELECT_MODE sELECT_MODE3 = new SELECT_MODE("SINGLE", 1);
      SINGLE = sELECT_MODE3;
      SELECT_MODE sELECT_MODE1 = new SELECT_MODE("MULTIPLE", 2);
      MULTIPLE = sELECT_MODE1;
      $VALUES = new SELECT_MODE[] { sELECT_MODE2, sELECT_MODE3, sELECT_MODE1 };
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\kongzue\dialogx\dialogs\BottomMenu.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */