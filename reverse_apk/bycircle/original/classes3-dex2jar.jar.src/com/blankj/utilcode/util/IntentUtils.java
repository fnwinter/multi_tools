package com.blankj.utilcode.util;

import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import android.os.Bundle;
import android.os.Parcelable;
import androidx.core.content.FileProvider;
import java.io.File;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.LinkedList;
import java.util.List;

public final class IntentUtils {
  private IntentUtils() {
    throw new UnsupportedOperationException("u can't instantiate me...");
  }
  
  public static Intent getCallIntent(String paramString) {
    return getIntent(new Intent("android.intent.action.CALL", Uri.parse("tel:" + Uri.encode(paramString))), true);
  }
  
  public static Intent getCaptureIntent(Uri paramUri) {
    return getCaptureIntent(paramUri, false);
  }
  
  public static Intent getCaptureIntent(Uri paramUri, boolean paramBoolean) {
    Intent intent = new Intent("android.media.action.IMAGE_CAPTURE");
    intent.putExtra("output", (Parcelable)paramUri);
    intent.addFlags(1);
    return getIntent(intent, paramBoolean);
  }
  
  public static Intent getComponentIntent(String paramString1, String paramString2) {
    return getComponentIntent(paramString1, paramString2, null, false);
  }
  
  public static Intent getComponentIntent(String paramString1, String paramString2, Bundle paramBundle) {
    return getComponentIntent(paramString1, paramString2, paramBundle, false);
  }
  
  public static Intent getComponentIntent(String paramString1, String paramString2, Bundle paramBundle, boolean paramBoolean) {
    Intent intent = new Intent();
    if (paramBundle != null)
      intent.putExtras(paramBundle); 
    intent.setComponent(new ComponentName(paramString1, paramString2));
    return getIntent(intent, paramBoolean);
  }
  
  public static Intent getComponentIntent(String paramString1, String paramString2, boolean paramBoolean) {
    return getComponentIntent(paramString1, paramString2, null, paramBoolean);
  }
  
  public static Intent getDialIntent(String paramString) {
    return getIntent(new Intent("android.intent.action.DIAL", Uri.parse("tel:" + Uri.encode(paramString))), true);
  }
  
  public static Intent getInstallAppIntent(Uri paramUri) {
    if (paramUri == null)
      return null; 
    Intent intent = new Intent("android.intent.action.VIEW");
    intent.setDataAndType(paramUri, "application/vnd.android.package-archive");
    intent.setFlags(1);
    return intent.addFlags(268435456);
  }
  
  public static Intent getInstallAppIntent(File paramFile) {
    if (!UtilsBridge.isFileExists(paramFile))
      return null; 
    String str = Utils.getApp().getPackageName() + ".utilcode.fileprovider";
    return getInstallAppIntent(FileProvider.getUriForFile((Context)Utils.getApp(), str, paramFile));
  }
  
  public static Intent getInstallAppIntent(String paramString) {
    return getInstallAppIntent(UtilsBridge.getFileByPath(paramString));
  }
  
  private static Intent getIntent(Intent paramIntent, boolean paramBoolean) {
    Intent intent = paramIntent;
    if (paramBoolean)
      intent = paramIntent.addFlags(268435456); 
    return intent;
  }
  
  public static Intent getLaunchAppDetailsSettingsIntent(String paramString) {
    return getLaunchAppDetailsSettingsIntent(paramString, false);
  }
  
  public static Intent getLaunchAppDetailsSettingsIntent(String paramString, boolean paramBoolean) {
    Intent intent = new Intent("android.settings.APPLICATION_DETAILS_SETTINGS");
    intent.setData(Uri.parse("package:" + paramString));
    return getIntent(intent, paramBoolean);
  }
  
  public static Intent getLaunchAppIntent(String paramString) {
    String str = UtilsBridge.getLauncherActivity(paramString);
    if (UtilsBridge.isSpace(str))
      return null; 
    Intent intent = new Intent("android.intent.action.MAIN");
    intent.addCategory("android.intent.category.LAUNCHER");
    intent.setClassName(paramString, str);
    return intent.addFlags(268435456);
  }
  
  public static Intent getSendSmsIntent(String paramString1, String paramString2) {
    Intent intent = new Intent("android.intent.action.SENDTO", Uri.parse("smsto:" + Uri.encode(paramString1)));
    intent.putExtra("sms_body", paramString2);
    return getIntent(intent, true);
  }
  
  public static Intent getShareImageIntent(Uri paramUri) {
    return getShareTextImageIntent("", paramUri);
  }
  
  public static Intent getShareImageIntent(File paramFile) {
    return getShareTextImageIntent("", paramFile);
  }
  
  public static Intent getShareImageIntent(String paramString) {
    return getShareTextImageIntent("", paramString);
  }
  
  public static Intent getShareImageIntent(ArrayList<Uri> paramArrayList) {
    return getShareTextImageIntent("", paramArrayList);
  }
  
  public static Intent getShareImageIntent(LinkedList<String> paramLinkedList) {
    return getShareTextImageIntent("", paramLinkedList);
  }
  
  public static Intent getShareImageIntent(List<File> paramList) {
    return getShareTextImageIntent("", paramList);
  }
  
  public static Intent getShareTextImageIntent(String paramString, Uri paramUri) {
    Intent intent = new Intent("android.intent.action.SEND");
    intent.putExtra("android.intent.extra.TEXT", paramString);
    intent.putExtra("android.intent.extra.STREAM", (Parcelable)paramUri);
    intent.setType("image/*");
    return getIntent(Intent.createChooser(intent, ""), true);
  }
  
  public static Intent getShareTextImageIntent(String paramString, File paramFile) {
    return getShareTextImageIntent(paramString, UtilsBridge.file2Uri(paramFile));
  }
  
  public static Intent getShareTextImageIntent(String paramString1, String paramString2) {
    return getShareTextImageIntent(paramString1, UtilsBridge.getFileByPath(paramString2));
  }
  
  public static Intent getShareTextImageIntent(String paramString, ArrayList<Uri> paramArrayList) {
    Intent intent = new Intent("android.intent.action.SEND_MULTIPLE");
    intent.putExtra("android.intent.extra.TEXT", paramString);
    intent.putParcelableArrayListExtra("android.intent.extra.STREAM", paramArrayList);
    intent.setType("image/*");
    return getIntent(Intent.createChooser(intent, ""), true);
  }
  
  public static Intent getShareTextImageIntent(String paramString, LinkedList<String> paramLinkedList) {
    ArrayList<File> arrayList = new ArrayList();
    if (paramLinkedList != null) {
      Iterator<String> iterator = paramLinkedList.iterator();
      while (iterator.hasNext()) {
        File file = UtilsBridge.getFileByPath(iterator.next());
        if (file != null)
          arrayList.add(file); 
      } 
    } 
    return getShareTextImageIntent(paramString, arrayList);
  }
  
  public static Intent getShareTextImageIntent(String paramString, List<File> paramList) {
    ArrayList<Uri> arrayList = new ArrayList();
    if (paramList != null) {
      Iterator<File> iterator = paramList.iterator();
      while (iterator.hasNext()) {
        Uri uri = UtilsBridge.file2Uri(iterator.next());
        if (uri != null)
          arrayList.add(uri); 
      } 
    } 
    return getShareTextImageIntent(paramString, arrayList);
  }
  
  public static Intent getShareTextIntent(String paramString) {
    Intent intent = new Intent("android.intent.action.SEND");
    intent.setType("text/plain");
    intent.putExtra("android.intent.extra.TEXT", paramString);
    return getIntent(Intent.createChooser(intent, ""), true);
  }
  
  public static Intent getShutdownIntent() {
    Intent intent = new Intent("com.android.internal.intent.action.REQUEST_SHUTDOWN");
    intent.putExtra("android.intent.extra.KEY_CONFIRM", false);
    return intent.addFlags(268435456);
  }
  
  public static Intent getUninstallAppIntent(String paramString) {
    Intent intent = new Intent("android.intent.action.DELETE");
    intent.setData(Uri.parse("package:" + paramString));
    return intent.addFlags(268435456);
  }
  
  public static boolean isIntentAvailable(Intent paramIntent) {
    boolean bool;
    if (Utils.getApp().getPackageManager().queryIntentActivities(paramIntent, 65536).size() > 0) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\blank\\utilcod\\util\IntentUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */