package com.blankj.utilcode.util;

import android.graphics.drawable.Drawable;
import android.os.Bundle;
import android.util.Log;
import android.view.View;
import androidx.fragment.app.Fragment;
import androidx.fragment.app.FragmentManager;
import androidx.fragment.app.FragmentTransaction;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;

public final class FragmentUtils {
  private static final String ARGS_ID = "args_id";
  
  private static final String ARGS_IS_ADD_STACK = "args_is_add_stack";
  
  private static final String ARGS_IS_HIDE = "args_is_hide";
  
  private static final String ARGS_TAG = "args_tag";
  
  private static final int TYPE_ADD_FRAGMENT = 1;
  
  private static final int TYPE_HIDE_FRAGMENT = 4;
  
  private static final int TYPE_REMOVE_FRAGMENT = 32;
  
  private static final int TYPE_REMOVE_TO_FRAGMENT = 64;
  
  private static final int TYPE_REPLACE_FRAGMENT = 16;
  
  private static final int TYPE_SHOW_FRAGMENT = 2;
  
  private static final int TYPE_SHOW_HIDE_FRAGMENT = 8;
  
  private FragmentUtils() {
    throw new UnsupportedOperationException("u can't instantiate me...");
  }
  
  public static void add(FragmentManager paramFragmentManager, Fragment paramFragment, int paramInt) {
    add(paramFragmentManager, paramFragment, paramInt, (String)null, false, false);
  }
  
  public static void add(FragmentManager paramFragmentManager, Fragment paramFragment, int paramInt1, int paramInt2, int paramInt3) {
    add(paramFragmentManager, paramFragment, paramInt1, null, false, paramInt2, paramInt3, 0, 0);
  }
  
  public static void add(FragmentManager paramFragmentManager, Fragment paramFragment, int paramInt1, int paramInt2, int paramInt3, int paramInt4, int paramInt5) {
    add(paramFragmentManager, paramFragment, paramInt1, null, false, paramInt2, paramInt3, paramInt4, paramInt5);
  }
  
  public static void add(FragmentManager paramFragmentManager, Fragment paramFragment, int paramInt, String paramString) {
    add(paramFragmentManager, paramFragment, paramInt, paramString, false, false);
  }
  
  public static void add(FragmentManager paramFragmentManager, Fragment paramFragment, int paramInt1, String paramString, int paramInt2, int paramInt3) {
    add(paramFragmentManager, paramFragment, paramInt1, paramString, false, paramInt2, paramInt3, 0, 0);
  }
  
  public static void add(FragmentManager paramFragmentManager, Fragment paramFragment, int paramInt1, String paramString, int paramInt2, int paramInt3, int paramInt4, int paramInt5) {
    add(paramFragmentManager, paramFragment, paramInt1, paramString, false, paramInt2, paramInt3, paramInt4, paramInt5);
  }
  
  public static void add(FragmentManager paramFragmentManager, Fragment paramFragment, int paramInt, String paramString, boolean paramBoolean) {
    add(paramFragmentManager, paramFragment, paramInt, paramString, paramBoolean, false);
  }
  
  public static void add(FragmentManager paramFragmentManager, Fragment paramFragment, int paramInt1, String paramString, boolean paramBoolean, int paramInt2, int paramInt3) {
    add(paramFragmentManager, paramFragment, paramInt1, paramString, paramBoolean, paramInt2, paramInt3, 0, 0);
  }
  
  public static void add(FragmentManager paramFragmentManager, Fragment paramFragment, int paramInt1, String paramString, boolean paramBoolean, int paramInt2, int paramInt3, int paramInt4, int paramInt5) {
    FragmentTransaction fragmentTransaction = paramFragmentManager.beginTransaction();
    putArgs(paramFragment, new Args(paramInt1, paramString, false, paramBoolean));
    addAnim(fragmentTransaction, paramInt2, paramInt3, paramInt4, paramInt5);
    operate(1, paramFragmentManager, fragmentTransaction, null, new Fragment[] { paramFragment });
  }
  
  public static void add(FragmentManager paramFragmentManager, Fragment paramFragment, int paramInt, String paramString, boolean paramBoolean1, boolean paramBoolean2) {
    putArgs(paramFragment, new Args(paramInt, paramString, paramBoolean1, paramBoolean2));
    operateNoAnim(1, paramFragmentManager, null, new Fragment[] { paramFragment });
  }
  
  public static void add(FragmentManager paramFragmentManager, Fragment paramFragment, int paramInt, String paramString, boolean paramBoolean, View... paramVarArgs) {
    FragmentTransaction fragmentTransaction = paramFragmentManager.beginTransaction();
    putArgs(paramFragment, new Args(paramInt, paramString, false, paramBoolean));
    addSharedElement(fragmentTransaction, paramVarArgs);
    operate(1, paramFragmentManager, fragmentTransaction, null, new Fragment[] { paramFragment });
  }
  
  public static void add(FragmentManager paramFragmentManager, Fragment paramFragment, int paramInt, String paramString, View... paramVarArgs) {
    add(paramFragmentManager, paramFragment, paramInt, paramString, false, paramVarArgs);
  }
  
  public static void add(FragmentManager paramFragmentManager, Fragment paramFragment, int paramInt, boolean paramBoolean) {
    add(paramFragmentManager, paramFragment, paramInt, (String)null, paramBoolean, false);
  }
  
  public static void add(FragmentManager paramFragmentManager, Fragment paramFragment, int paramInt1, boolean paramBoolean, int paramInt2, int paramInt3) {
    add(paramFragmentManager, paramFragment, paramInt1, null, paramBoolean, paramInt2, paramInt3, 0, 0);
  }
  
  public static void add(FragmentManager paramFragmentManager, Fragment paramFragment, int paramInt1, boolean paramBoolean, int paramInt2, int paramInt3, int paramInt4, int paramInt5) {
    add(paramFragmentManager, paramFragment, paramInt1, null, paramBoolean, paramInt2, paramInt3, paramInt4, paramInt5);
  }
  
  public static void add(FragmentManager paramFragmentManager, Fragment paramFragment, int paramInt, boolean paramBoolean1, boolean paramBoolean2) {
    add(paramFragmentManager, paramFragment, paramInt, (String)null, paramBoolean1, paramBoolean2);
  }
  
  public static void add(FragmentManager paramFragmentManager, Fragment paramFragment, int paramInt, boolean paramBoolean, View... paramVarArgs) {
    add(paramFragmentManager, paramFragment, paramInt, (String)null, paramBoolean, paramVarArgs);
  }
  
  public static void add(FragmentManager paramFragmentManager, Fragment paramFragment, int paramInt, View... paramVarArgs) {
    add(paramFragmentManager, paramFragment, paramInt, (String)null, false, paramVarArgs);
  }
  
  public static void add(FragmentManager paramFragmentManager, List<Fragment> paramList, int paramInt1, int paramInt2) {
    add(paramFragmentManager, paramList.<Fragment>toArray(new Fragment[0]), paramInt1, (String[])null, paramInt2);
  }
  
  public static void add(FragmentManager paramFragmentManager, List<Fragment> paramList, int paramInt1, String[] paramArrayOfString, int paramInt2) {
    add(paramFragmentManager, paramList.<Fragment>toArray(new Fragment[0]), paramInt1, paramArrayOfString, paramInt2);
  }
  
  public static void add(FragmentManager paramFragmentManager, Fragment[] paramArrayOfFragment, int paramInt1, int paramInt2) {
    add(paramFragmentManager, paramArrayOfFragment, paramInt1, (String[])null, paramInt2);
  }
  
  public static void add(FragmentManager paramFragmentManager, Fragment[] paramArrayOfFragment, int paramInt1, String[] paramArrayOfString, int paramInt2) {
    Fragment fragment;
    if (paramArrayOfString == null) {
      int i = paramArrayOfFragment.length;
      for (byte b = 0; b < i; b++) {
        boolean bool;
        fragment = paramArrayOfFragment[b];
        if (paramInt2 != b) {
          bool = true;
        } else {
          bool = false;
        } 
        putArgs(fragment, new Args(paramInt1, null, bool, false));
      } 
    } else {
      int i = paramArrayOfFragment.length;
      for (byte b = 0; b < i; b++) {
        boolean bool;
        Fragment fragment1 = paramArrayOfFragment[b];
        Fragment fragment2 = fragment[b];
        if (paramInt2 != b) {
          bool = true;
        } else {
          bool = false;
        } 
        putArgs(fragment1, new Args(paramInt1, (String)fragment2, bool, false));
      } 
    } 
    operateNoAnim(1, paramFragmentManager, null, paramArrayOfFragment);
  }
  
  private static void addAnim(FragmentTransaction paramFragmentTransaction, int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    paramFragmentTransaction.setCustomAnimations(paramInt1, paramInt2, paramInt3, paramInt4);
  }
  
  private static void addSharedElement(FragmentTransaction paramFragmentTransaction, View... paramVarArgs) {
    int i = paramVarArgs.length;
    for (byte b = 0; b < i; b++) {
      View view = paramVarArgs[b];
      paramFragmentTransaction.addSharedElement(view, view.getTransitionName());
    } 
  }
  
  public static boolean dispatchBackPress(Fragment paramFragment) {
    boolean bool;
    if (paramFragment.isResumed() && paramFragment.isVisible() && paramFragment.getUserVisibleHint() && paramFragment instanceof OnBackClickListener && ((OnBackClickListener)paramFragment).onBackClick()) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public static boolean dispatchBackPress(FragmentManager paramFragmentManager) {
    List<Fragment> list = getFragments(paramFragmentManager);
    if (list != null && !list.isEmpty())
      for (int i = list.size() - 1; i >= 0; i--) {
        Fragment fragment = list.get(i);
        if (fragment != null && fragment.isResumed() && fragment.isVisible() && fragment.getUserVisibleHint() && fragment instanceof OnBackClickListener && ((OnBackClickListener)fragment).onBackClick())
          return true; 
      }  
    return false;
  }
  
  public static Fragment findFragment(FragmentManager paramFragmentManager, Class<? extends Fragment> paramClass) {
    return paramFragmentManager.findFragmentByTag(paramClass.getName());
  }
  
  public static Fragment findFragment(FragmentManager paramFragmentManager, String paramString) {
    return paramFragmentManager.findFragmentByTag(paramString);
  }
  
  public static List<FragmentNode> getAllFragments(FragmentManager paramFragmentManager) {
    return getAllFragments(paramFragmentManager, new ArrayList<>());
  }
  
  private static List<FragmentNode> getAllFragments(FragmentManager paramFragmentManager, List<FragmentNode> paramList) {
    List<Fragment> list = getFragments(paramFragmentManager);
    for (int i = list.size() - 1; i >= 0; i--) {
      Fragment fragment = list.get(i);
      if (fragment != null)
        paramList.add(new FragmentNode(fragment, getAllFragments(fragment.getChildFragmentManager(), new ArrayList<>()))); 
    } 
    return paramList;
  }
  
  public static List<FragmentNode> getAllFragmentsInStack(FragmentManager paramFragmentManager) {
    return getAllFragmentsInStack(paramFragmentManager, new ArrayList<>());
  }
  
  private static List<FragmentNode> getAllFragmentsInStack(FragmentManager paramFragmentManager, List<FragmentNode> paramList) {
    List<Fragment> list = getFragments(paramFragmentManager);
    for (int i = list.size() - 1; i >= 0; i--) {
      Fragment fragment = list.get(i);
      if (fragment != null) {
        Bundle bundle = fragment.getArguments();
        if (bundle != null && bundle.getBoolean("args_is_add_stack"))
          paramList.add(new FragmentNode(fragment, getAllFragmentsInStack(fragment.getChildFragmentManager(), new ArrayList<>()))); 
      } 
    } 
    return paramList;
  }
  
  private static Args getArgs(Fragment paramFragment) {
    Bundle bundle2 = paramFragment.getArguments();
    Bundle bundle1 = bundle2;
    if (bundle2 == null)
      bundle1 = Bundle.EMPTY; 
    return new Args(bundle1.getInt("args_id", paramFragment.getId()), bundle1.getBoolean("args_is_hide"), bundle1.getBoolean("args_is_add_stack"));
  }
  
  public static List<Fragment> getFragments(FragmentManager paramFragmentManager) {
    List<Fragment> list = paramFragmentManager.getFragments();
    return (list == null || list.isEmpty()) ? Collections.emptyList() : list;
  }
  
  public static List<Fragment> getFragmentsInStack(FragmentManager paramFragmentManager) {
    List<Fragment> list = getFragments(paramFragmentManager);
    ArrayList<Fragment> arrayList = new ArrayList();
    for (Fragment fragment : list) {
      if (fragment != null) {
        Bundle bundle = fragment.getArguments();
        if (bundle != null && bundle.getBoolean("args_is_add_stack"))
          arrayList.add(fragment); 
      } 
    } 
    return arrayList;
  }
  
  public static String getSimpleName(Fragment paramFragment) {
    String str;
    if (paramFragment == null) {
      str = "null";
    } else {
      str = str.getClass().getSimpleName();
    } 
    return str;
  }
  
  public static Fragment getTop(FragmentManager paramFragmentManager) {
    return getTopIsInStack(paramFragmentManager, null, false);
  }
  
  public static Fragment getTopInStack(FragmentManager paramFragmentManager) {
    return getTopIsInStack(paramFragmentManager, null, true);
  }
  
  private static Fragment getTopIsInStack(FragmentManager paramFragmentManager, Fragment paramFragment, boolean paramBoolean) {
    List<Fragment> list = getFragments(paramFragmentManager);
    for (int i = list.size() - 1; i >= 0; i--) {
      Fragment fragment = list.get(i);
      if (fragment != null)
        if (paramBoolean) {
          Bundle bundle = fragment.getArguments();
          if (bundle != null && bundle.getBoolean("args_is_add_stack"))
            return getTopIsInStack(fragment.getChildFragmentManager(), fragment, true); 
        } else {
          return getTopIsInStack(fragment.getChildFragmentManager(), fragment, false);
        }  
    } 
    return paramFragment;
  }
  
  public static Fragment getTopShow(FragmentManager paramFragmentManager) {
    return getTopShowIsInStack(paramFragmentManager, null, false);
  }
  
  public static Fragment getTopShowInStack(FragmentManager paramFragmentManager) {
    return getTopShowIsInStack(paramFragmentManager, null, true);
  }
  
  private static Fragment getTopShowIsInStack(FragmentManager paramFragmentManager, Fragment paramFragment, boolean paramBoolean) {
    List<Fragment> list = getFragments(paramFragmentManager);
    for (int i = list.size() - 1; i >= 0; i--) {
      Fragment fragment = list.get(i);
      if (fragment != null && fragment.isResumed() && fragment.isVisible() && fragment.getUserVisibleHint())
        if (paramBoolean) {
          Bundle bundle = fragment.getArguments();
          if (bundle != null && bundle.getBoolean("args_is_add_stack"))
            return getTopShowIsInStack(fragment.getChildFragmentManager(), fragment, true); 
        } else {
          return getTopShowIsInStack(fragment.getChildFragmentManager(), fragment, false);
        }  
    } 
    return paramFragment;
  }
  
  public static void hide(Fragment paramFragment) {
    putArgs(paramFragment, true);
    operateNoAnim(4, paramFragment.getFragmentManager(), null, new Fragment[] { paramFragment });
  }
  
  public static void hide(FragmentManager paramFragmentManager) {
    List<Fragment> list = getFragments(paramFragmentManager);
    Iterator<Fragment> iterator = list.iterator();
    while (iterator.hasNext())
      putArgs(iterator.next(), true); 
    operateNoAnim(4, paramFragmentManager, null, list.<Fragment>toArray(new Fragment[0]));
  }
  
  private static void operate(int paramInt, FragmentManager paramFragmentManager, FragmentTransaction paramFragmentTransaction, Fragment paramFragment, Fragment... paramVarArgs) {
    if (paramFragment != null && paramFragment.isRemoving()) {
      Log.e("FragmentUtils", paramFragment.getClass().getName() + " is isRemoving");
      return;
    } 
    int j = 0;
    boolean bool2 = false;
    boolean bool1 = false;
    int i = 0;
    boolean bool3 = false;
    if (paramInt != 1) {
      if (paramInt != 2) {
        if (paramInt != 4) {
          String str;
          if (paramInt != 8) {
            if (paramInt != 16) {
              if (paramInt != 32) {
                if (paramInt == 64)
                  for (paramInt = paramVarArgs.length - 1; paramInt >= 0; paramInt--) {
                    Fragment fragment = paramVarArgs[paramInt];
                    if (fragment == paramVarArgs[0]) {
                      if (paramFragment != null)
                        paramFragmentTransaction.remove(fragment); 
                      break;
                    } 
                    paramFragmentTransaction.remove(fragment);
                  }  
              } else {
                i = paramVarArgs.length;
                for (paramInt = bool3; paramInt < i; paramInt++) {
                  Fragment fragment = paramVarArgs[paramInt];
                  if (fragment != paramFragment)
                    paramFragmentTransaction.remove(fragment); 
                } 
              } 
            } else {
              Bundle bundle = paramVarArgs[0].getArguments();
              if (bundle == null)
                return; 
              str = bundle.getString("args_tag", paramVarArgs[0].getClass().getName());
              paramFragmentTransaction.replace(bundle.getInt("args_id"), paramVarArgs[0], str);
              if (bundle.getBoolean("args_is_add_stack"))
                paramFragmentTransaction.addToBackStack(str); 
            } 
          } else {
            paramFragmentTransaction.show((Fragment)str);
            i = paramVarArgs.length;
            for (paramInt = j; paramInt < i; paramInt++) {
              Fragment fragment = paramVarArgs[paramInt];
              if (fragment != str)
                paramFragmentTransaction.hide(fragment); 
            } 
          } 
        } else {
          i = paramVarArgs.length;
          for (paramInt = bool2; paramInt < i; paramInt++)
            paramFragmentTransaction.hide(paramVarArgs[paramInt]); 
        } 
      } else {
        i = paramVarArgs.length;
        for (paramInt = bool1; paramInt < i; paramInt++)
          paramFragmentTransaction.show(paramVarArgs[paramInt]); 
      } 
    } else {
      j = paramVarArgs.length;
      for (paramInt = i; paramInt < j; paramInt++) {
        Fragment fragment2 = paramVarArgs[paramInt];
        Bundle bundle = fragment2.getArguments();
        if (bundle == null)
          return; 
        String str = bundle.getString("args_tag", fragment2.getClass().getName());
        Fragment fragment1 = paramFragmentManager.findFragmentByTag(str);
        if (fragment1 != null && fragment1.isAdded())
          paramFragmentTransaction.remove(fragment1); 
        paramFragmentTransaction.add(bundle.getInt("args_id"), fragment2, str);
        if (bundle.getBoolean("args_is_hide"))
          paramFragmentTransaction.hide(fragment2); 
        if (bundle.getBoolean("args_is_add_stack"))
          paramFragmentTransaction.addToBackStack(str); 
      } 
    } 
    paramFragmentTransaction.commitAllowingStateLoss();
    paramFragmentManager.executePendingTransactions();
  }
  
  private static void operateNoAnim(int paramInt, FragmentManager paramFragmentManager, Fragment paramFragment, Fragment... paramVarArgs) {
    if (paramFragmentManager == null)
      return; 
    operate(paramInt, paramFragmentManager, paramFragmentManager.beginTransaction(), paramFragment, paramVarArgs);
  }
  
  public static void pop(FragmentManager paramFragmentManager) {
    pop(paramFragmentManager, true);
  }
  
  public static void pop(FragmentManager paramFragmentManager, boolean paramBoolean) {
    if (paramBoolean) {
      paramFragmentManager.popBackStackImmediate();
    } else {
      paramFragmentManager.popBackStack();
    } 
  }
  
  public static void popAll(FragmentManager paramFragmentManager) {
    popAll(paramFragmentManager, true);
  }
  
  public static void popAll(FragmentManager paramFragmentManager, boolean paramBoolean) {
    if (paramFragmentManager.getBackStackEntryCount() > 0) {
      FragmentManager.BackStackEntry backStackEntry = paramFragmentManager.getBackStackEntryAt(0);
      if (paramBoolean) {
        paramFragmentManager.popBackStackImmediate(backStackEntry.getId(), 1);
      } else {
        paramFragmentManager.popBackStack(backStackEntry.getId(), 1);
      } 
    } 
  }
  
  public static void popTo(FragmentManager paramFragmentManager, Class<? extends Fragment> paramClass, boolean paramBoolean) {
    popTo(paramFragmentManager, paramClass, paramBoolean, true);
  }
  
  public static void popTo(FragmentManager paramFragmentManager, Class<? extends Fragment> paramClass, boolean paramBoolean1, boolean paramBoolean2) {
    if (paramBoolean2) {
      paramFragmentManager.popBackStackImmediate(paramClass.getName(), paramBoolean1);
    } else {
      paramFragmentManager.popBackStack(paramClass.getName(), paramBoolean1);
    } 
  }
  
  private static void putArgs(Fragment paramFragment, Args paramArgs) {
    Bundle bundle2 = paramFragment.getArguments();
    Bundle bundle1 = bundle2;
    if (bundle2 == null) {
      bundle1 = new Bundle();
      paramFragment.setArguments(bundle1);
    } 
    bundle1.putInt("args_id", paramArgs.id);
    bundle1.putBoolean("args_is_hide", paramArgs.isHide);
    bundle1.putBoolean("args_is_add_stack", paramArgs.isAddStack);
    bundle1.putString("args_tag", paramArgs.tag);
  }
  
  private static void putArgs(Fragment paramFragment, boolean paramBoolean) {
    Bundle bundle2 = paramFragment.getArguments();
    Bundle bundle1 = bundle2;
    if (bundle2 == null) {
      bundle1 = new Bundle();
      paramFragment.setArguments(bundle1);
    } 
    bundle1.putBoolean("args_is_hide", paramBoolean);
  }
  
  public static void remove(Fragment paramFragment) {
    operateNoAnim(32, paramFragment.getFragmentManager(), null, new Fragment[] { paramFragment });
  }
  
  public static void removeAll(FragmentManager paramFragmentManager) {
    operateNoAnim(32, paramFragmentManager, null, getFragments(paramFragmentManager).<Fragment>toArray(new Fragment[0]));
  }
  
  public static void removeTo(Fragment paramFragment, boolean paramBoolean) {
    Fragment fragment;
    FragmentManager fragmentManager = paramFragment.getFragmentManager();
    if (paramBoolean) {
      fragment = paramFragment;
    } else {
      fragment = null;
    } 
    operateNoAnim(64, fragmentManager, fragment, new Fragment[] { paramFragment });
  }
  
  public static void replace(Fragment paramFragment1, Fragment paramFragment2) {
    replace(paramFragment1, paramFragment2, (String)null, false);
  }
  
  public static void replace(Fragment paramFragment1, Fragment paramFragment2, int paramInt1, int paramInt2) {
    replace(paramFragment1, paramFragment2, (String)null, false, paramInt1, paramInt2, 0, 0);
  }
  
  public static void replace(Fragment paramFragment1, Fragment paramFragment2, int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    replace(paramFragment1, paramFragment2, (String)null, false, paramInt1, paramInt2, paramInt3, paramInt4);
  }
  
  public static void replace(Fragment paramFragment1, Fragment paramFragment2, String paramString) {
    replace(paramFragment1, paramFragment2, paramString, false);
  }
  
  public static void replace(Fragment paramFragment1, Fragment paramFragment2, String paramString, int paramInt1, int paramInt2) {
    replace(paramFragment1, paramFragment2, paramString, false, paramInt1, paramInt2, 0, 0);
  }
  
  public static void replace(Fragment paramFragment1, Fragment paramFragment2, String paramString, int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    replace(paramFragment1, paramFragment2, paramString, false, paramInt1, paramInt2, paramInt3, paramInt4);
  }
  
  public static void replace(Fragment paramFragment1, Fragment paramFragment2, String paramString, boolean paramBoolean) {
    FragmentManager fragmentManager = paramFragment1.getFragmentManager();
    if (fragmentManager == null)
      return; 
    replace(fragmentManager, paramFragment2, (getArgs(paramFragment1)).id, paramString, paramBoolean);
  }
  
  public static void replace(Fragment paramFragment1, Fragment paramFragment2, String paramString, boolean paramBoolean, int paramInt1, int paramInt2) {
    replace(paramFragment1, paramFragment2, paramString, paramBoolean, paramInt1, paramInt2, 0, 0);
  }
  
  public static void replace(Fragment paramFragment1, Fragment paramFragment2, String paramString, boolean paramBoolean, int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    FragmentManager fragmentManager = paramFragment1.getFragmentManager();
    if (fragmentManager == null)
      return; 
    replace(fragmentManager, paramFragment2, (getArgs(paramFragment1)).id, paramString, paramBoolean, paramInt1, paramInt2, paramInt3, paramInt4);
  }
  
  public static void replace(Fragment paramFragment1, Fragment paramFragment2, String paramString, boolean paramBoolean, View... paramVarArgs) {
    FragmentManager fragmentManager = paramFragment1.getFragmentManager();
    if (fragmentManager == null)
      return; 
    replace(fragmentManager, paramFragment2, (getArgs(paramFragment1)).id, paramString, paramBoolean, paramVarArgs);
  }
  
  public static void replace(Fragment paramFragment1, Fragment paramFragment2, String paramString, View... paramVarArgs) {
    replace(paramFragment1, paramFragment2, paramString, false, paramVarArgs);
  }
  
  public static void replace(Fragment paramFragment1, Fragment paramFragment2, boolean paramBoolean) {
    replace(paramFragment1, paramFragment2, (String)null, paramBoolean);
  }
  
  public static void replace(Fragment paramFragment1, Fragment paramFragment2, boolean paramBoolean, int paramInt1, int paramInt2) {
    replace(paramFragment1, paramFragment2, (String)null, paramBoolean, paramInt1, paramInt2, 0, 0);
  }
  
  public static void replace(Fragment paramFragment1, Fragment paramFragment2, boolean paramBoolean, int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    replace(paramFragment1, paramFragment2, (String)null, paramBoolean, paramInt1, paramInt2, paramInt3, paramInt4);
  }
  
  public static void replace(Fragment paramFragment1, Fragment paramFragment2, boolean paramBoolean, View... paramVarArgs) {
    replace(paramFragment1, paramFragment2, (String)null, paramBoolean, paramVarArgs);
  }
  
  public static void replace(Fragment paramFragment1, Fragment paramFragment2, View... paramVarArgs) {
    replace(paramFragment1, paramFragment2, (String)null, false, paramVarArgs);
  }
  
  public static void replace(FragmentManager paramFragmentManager, Fragment paramFragment, int paramInt) {
    replace(paramFragmentManager, paramFragment, paramInt, (String)null, false);
  }
  
  public static void replace(FragmentManager paramFragmentManager, Fragment paramFragment, int paramInt1, int paramInt2, int paramInt3) {
    replace(paramFragmentManager, paramFragment, paramInt1, null, false, paramInt2, paramInt3, 0, 0);
  }
  
  public static void replace(FragmentManager paramFragmentManager, Fragment paramFragment, int paramInt1, int paramInt2, int paramInt3, int paramInt4, int paramInt5) {
    replace(paramFragmentManager, paramFragment, paramInt1, null, false, paramInt2, paramInt3, paramInt4, paramInt5);
  }
  
  public static void replace(FragmentManager paramFragmentManager, Fragment paramFragment, int paramInt, String paramString) {
    replace(paramFragmentManager, paramFragment, paramInt, paramString, false);
  }
  
  public static void replace(FragmentManager paramFragmentManager, Fragment paramFragment, int paramInt1, String paramString, int paramInt2, int paramInt3) {
    replace(paramFragmentManager, paramFragment, paramInt1, paramString, false, paramInt2, paramInt3, 0, 0);
  }
  
  public static void replace(FragmentManager paramFragmentManager, Fragment paramFragment, int paramInt1, String paramString, int paramInt2, int paramInt3, int paramInt4, int paramInt5) {
    replace(paramFragmentManager, paramFragment, paramInt1, paramString, false, paramInt2, paramInt3, paramInt4, paramInt5);
  }
  
  public static void replace(FragmentManager paramFragmentManager, Fragment paramFragment, int paramInt, String paramString, boolean paramBoolean) {
    FragmentTransaction fragmentTransaction = paramFragmentManager.beginTransaction();
    putArgs(paramFragment, new Args(paramInt, paramString, false, paramBoolean));
    operate(16, paramFragmentManager, fragmentTransaction, null, new Fragment[] { paramFragment });
  }
  
  public static void replace(FragmentManager paramFragmentManager, Fragment paramFragment, int paramInt1, String paramString, boolean paramBoolean, int paramInt2, int paramInt3) {
    replace(paramFragmentManager, paramFragment, paramInt1, paramString, paramBoolean, paramInt2, paramInt3, 0, 0);
  }
  
  public static void replace(FragmentManager paramFragmentManager, Fragment paramFragment, int paramInt1, String paramString, boolean paramBoolean, int paramInt2, int paramInt3, int paramInt4, int paramInt5) {
    FragmentTransaction fragmentTransaction = paramFragmentManager.beginTransaction();
    putArgs(paramFragment, new Args(paramInt1, paramString, false, paramBoolean));
    addAnim(fragmentTransaction, paramInt2, paramInt3, paramInt4, paramInt5);
    operate(16, paramFragmentManager, fragmentTransaction, null, new Fragment[] { paramFragment });
  }
  
  public static void replace(FragmentManager paramFragmentManager, Fragment paramFragment, int paramInt, String paramString, boolean paramBoolean, View... paramVarArgs) {
    FragmentTransaction fragmentTransaction = paramFragmentManager.beginTransaction();
    putArgs(paramFragment, new Args(paramInt, paramString, false, paramBoolean));
    addSharedElement(fragmentTransaction, paramVarArgs);
    operate(16, paramFragmentManager, fragmentTransaction, null, new Fragment[] { paramFragment });
  }
  
  public static void replace(FragmentManager paramFragmentManager, Fragment paramFragment, int paramInt, String paramString, View... paramVarArgs) {
    replace(paramFragmentManager, paramFragment, paramInt, paramString, false, paramVarArgs);
  }
  
  public static void replace(FragmentManager paramFragmentManager, Fragment paramFragment, int paramInt, boolean paramBoolean) {
    replace(paramFragmentManager, paramFragment, paramInt, (String)null, paramBoolean);
  }
  
  public static void replace(FragmentManager paramFragmentManager, Fragment paramFragment, int paramInt1, boolean paramBoolean, int paramInt2, int paramInt3) {
    replace(paramFragmentManager, paramFragment, paramInt1, null, paramBoolean, paramInt2, paramInt3, 0, 0);
  }
  
  public static void replace(FragmentManager paramFragmentManager, Fragment paramFragment, int paramInt1, boolean paramBoolean, int paramInt2, int paramInt3, int paramInt4, int paramInt5) {
    replace(paramFragmentManager, paramFragment, paramInt1, null, paramBoolean, paramInt2, paramInt3, paramInt4, paramInt5);
  }
  
  public static void replace(FragmentManager paramFragmentManager, Fragment paramFragment, int paramInt, boolean paramBoolean, View... paramVarArgs) {
    replace(paramFragmentManager, paramFragment, paramInt, (String)null, paramBoolean, paramVarArgs);
  }
  
  public static void replace(FragmentManager paramFragmentManager, Fragment paramFragment, int paramInt, View... paramVarArgs) {
    replace(paramFragmentManager, paramFragment, paramInt, (String)null, false, paramVarArgs);
  }
  
  public static void setBackground(Fragment paramFragment, Drawable paramDrawable) {
    View view = paramFragment.getView();
    if (view == null)
      return; 
    view.setBackground(paramDrawable);
  }
  
  public static void setBackgroundColor(Fragment paramFragment, int paramInt) {
    View view = paramFragment.getView();
    if (view != null)
      view.setBackgroundColor(paramInt); 
  }
  
  public static void setBackgroundResource(Fragment paramFragment, int paramInt) {
    View view = paramFragment.getView();
    if (view != null)
      view.setBackgroundResource(paramInt); 
  }
  
  public static void show(Fragment paramFragment) {
    putArgs(paramFragment, false);
    operateNoAnim(2, paramFragment.getFragmentManager(), null, new Fragment[] { paramFragment });
  }
  
  public static void show(FragmentManager paramFragmentManager) {
    List<Fragment> list = getFragments(paramFragmentManager);
    Iterator<Fragment> iterator = list.iterator();
    while (iterator.hasNext())
      putArgs(iterator.next(), false); 
    operateNoAnim(2, paramFragmentManager, null, list.<Fragment>toArray(new Fragment[0]));
  }
  
  public static void showHide(int paramInt, List<Fragment> paramList) {
    showHide(paramList.get(paramInt), paramList);
  }
  
  public static void showHide(int paramInt1, List<Fragment> paramList, int paramInt2, int paramInt3, int paramInt4, int paramInt5) {
    showHide(paramList.get(paramInt1), paramList, paramInt2, paramInt3, paramInt4, paramInt5);
  }
  
  public static void showHide(int paramInt, Fragment... paramVarArgs) {
    showHide(paramVarArgs[paramInt], paramVarArgs);
  }
  
  public static void showHide(Fragment paramFragment1, Fragment paramFragment2) {
    showHide(paramFragment1, Collections.singletonList(paramFragment2));
  }
  
  public static void showHide(Fragment paramFragment1, Fragment paramFragment2, int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    showHide(paramFragment1, Collections.singletonList(paramFragment2), paramInt1, paramInt2, paramInt3, paramInt4);
  }
  
  public static void showHide(Fragment paramFragment, List<Fragment> paramList) {
    Iterator<Fragment> iterator = paramList.iterator();
    while (true) {
      boolean bool1 = iterator.hasNext();
      boolean bool = false;
      if (bool1) {
        Fragment fragment = iterator.next();
        if (fragment != paramFragment)
          bool = true; 
        putArgs(fragment, bool);
        continue;
      } 
      operateNoAnim(8, paramFragment.getFragmentManager(), paramFragment, paramList.<Fragment>toArray(new Fragment[0]));
      return;
    } 
  }
  
  public static void showHide(Fragment paramFragment, List<Fragment> paramList, int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    Iterator<Fragment> iterator = paramList.iterator();
    while (true) {
      boolean bool1 = iterator.hasNext();
      boolean bool = false;
      if (bool1) {
        Fragment fragment = iterator.next();
        if (fragment != paramFragment)
          bool = true; 
        putArgs(fragment, bool);
        continue;
      } 
      FragmentManager fragmentManager = paramFragment.getFragmentManager();
      if (fragmentManager != null) {
        FragmentTransaction fragmentTransaction = fragmentManager.beginTransaction();
        addAnim(fragmentTransaction, paramInt1, paramInt2, paramInt3, paramInt4);
        operate(8, fragmentManager, fragmentTransaction, paramFragment, paramList.<Fragment>toArray(new Fragment[0]));
      } 
      return;
    } 
  }
  
  public static void showHide(Fragment paramFragment, Fragment... paramVarArgs) {
    showHide(paramFragment, Arrays.asList(paramVarArgs));
  }
  
  private static class Args {
    final int id;
    
    final boolean isAddStack;
    
    final boolean isHide;
    
    final String tag;
    
    Args(int param1Int, String param1String, boolean param1Boolean1, boolean param1Boolean2) {
      this.id = param1Int;
      this.tag = param1String;
      this.isHide = param1Boolean1;
      this.isAddStack = param1Boolean2;
    }
    
    Args(int param1Int, boolean param1Boolean1, boolean param1Boolean2) {
      this(param1Int, null, param1Boolean1, param1Boolean2);
    }
  }
  
  public static class FragmentNode {
    final Fragment fragment;
    
    final List<FragmentNode> next;
    
    public FragmentNode(Fragment param1Fragment, List<FragmentNode> param1List) {
      this.fragment = param1Fragment;
      this.next = param1List;
    }
    
    public Fragment getFragment() {
      return this.fragment;
    }
    
    public List<FragmentNode> getNext() {
      return this.next;
    }
    
    public String toString() {
      StringBuilder stringBuilder = (new StringBuilder()).append(this.fragment.getClass().getSimpleName()).append("->");
      List<FragmentNode> list = this.next;
      if (list == null || list.isEmpty()) {
        String str1 = "no child";
        return stringBuilder.append(str1).toString();
      } 
      String str = this.next.toString();
      return stringBuilder.append(str).toString();
    }
  }
  
  public static interface OnBackClickListener {
    boolean onBackClick();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\blank\\utilcod\\util\FragmentUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */