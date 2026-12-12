package com.baidu.bbalbscesium;

import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.pm.ActivityInfo;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.content.pm.Signature;
import android.os.Bundle;
import android.text.TextUtils;
import android.util.Log;
import com.baidu.bbalbscesium.k.d.a;
import com.baidu.bbalbscesium.k.d.d;
import com.baidu.bbalbscesium.k.d.e;
import com.baidu.bbalbscesium.m.b;
import com.baidu.bbalbscesium.m.d;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import org.json.JSONArray;
import org.json.JSONObject;

public class d {
  private static final String c = "CuidBuddyInfoManager";
  
  private static final boolean d = false;
  
  private static final String e = "com.baidu.intent.action.GALAXY";
  
  private static final String f = "galaxy_data";
  
  private static final String g = "galaxy_sf";
  
  private d a;
  
  private List<c> b;
  
  public d() {
    a();
  }
  
  private static String a(byte[] paramArrayOfbyte) {
    if (paramArrayOfbyte != null) {
      String str = "";
      for (byte b = 0; b < paramArrayOfbyte.length; b++) {
        StringBuilder stringBuilder;
        String str1 = Integer.toHexString(paramArrayOfbyte[b] & 0xFF);
        if (str1.length() == 1) {
          stringBuilder = (new StringBuilder()).append(str).append("0");
        } else {
          stringBuilder = (new StringBuilder()).append((String)stringBuilder);
        } 
        str = stringBuilder.append(str1).toString();
      } 
      return str.toLowerCase();
    } 
    throw new IllegalArgumentException("Argument b ( byte array ) is null! ");
  }
  
  private void a() {
    this.a = (d)new e(e.a(), e.b());
  }
  
  private boolean a(String[] paramArrayOfString1, String[] paramArrayOfString2) {
    boolean bool = false;
    if (paramArrayOfString1 == null || paramArrayOfString2 == null || paramArrayOfString1.length != paramArrayOfString2.length)
      return false; 
    HashSet<String> hashSet2 = new HashSet();
    int i = paramArrayOfString1.length;
    byte b;
    for (b = 0; b < i; b++)
      hashSet2.add(paramArrayOfString1[b]); 
    HashSet<String> hashSet1 = new HashSet();
    i = paramArrayOfString2.length;
    for (b = bool; b < i; b++)
      hashSet1.add(paramArrayOfString2[b]); 
    return hashSet2.equals(hashSet1);
  }
  
  private static byte[] a(byte[] paramArrayOfbyte, d paramd) throws Exception {
    a a = a.a();
    a.a(2, paramd);
    return a.a(paramArrayOfbyte);
  }
  
  private String[] a(Signature[] paramArrayOfSignature) {
    int i = paramArrayOfSignature.length;
    String[] arrayOfString = new String[i];
    for (byte b = 0; b < i; b++)
      arrayOfString[b] = a(d.a(paramArrayOfSignature[b].toByteArray())); 
    return arrayOfString;
  }
  
  List<c> a(Context paramContext, Intent paramIntent, boolean paramBoolean) {
    ArrayList<c> arrayList = new ArrayList();
    PackageManager packageManager = paramContext.getPackageManager();
    List list = packageManager.queryBroadcastReceivers(paramIntent, 0);
    if (list != null) {
      Iterator<ResolveInfo> iterator = list.iterator();
      while (true) {
        if (iterator.hasNext()) {
          ResolveInfo resolveInfo = iterator.next();
          ActivityInfo activityInfo = resolveInfo.activityInfo;
          if (activityInfo != null && activityInfo.applicationInfo != null)
            try {
              ComponentName componentName = new ComponentName();
              this(resolveInfo.activityInfo.packageName, resolveInfo.activityInfo.name);
              Bundle bundle = (packageManager.getReceiverInfo(componentName, 128)).metaData;
              if (bundle == null)
                continue; 
              String str = bundle.getString("galaxy_data");
              if (TextUtils.isEmpty(str))
                continue; 
              byte[] arrayOfByte = b.a(str.getBytes("utf-8"));
              str = new String();
              this(arrayOfByte);
              JSONObject jSONObject = new JSONObject();
              this(str);
              c c = new c();
              this();
              c.b = jSONObject.getInt("priority");
              c.a = resolveInfo.activityInfo.applicationInfo;
              if (paramContext.getPackageName().equals(resolveInfo.activityInfo.applicationInfo.packageName))
                c.d = true; 
              if (paramBoolean) {
                String str1 = bundle.getString("galaxy_sf");
                if (!TextUtils.isEmpty(str1)) {
                  PackageInfo packageInfo = packageManager.getPackageInfo(resolveInfo.activityInfo.applicationInfo.packageName, 64);
                  JSONArray jSONArray = jSONObject.getJSONArray("sigs");
                  int i = jSONArray.length();
                  String[] arrayOfString = new String[i];
                  for (byte b = 0; b < i; b++)
                    arrayOfString[b] = jSONArray.getString(b); 
                  if (a(arrayOfString, a(packageInfo.signatures))) {
                    byte[] arrayOfByte1 = a(b.a(str1.getBytes()), this.a);
                    arrayOfByte = d.a(arrayOfByte);
                    if (arrayOfByte1 != null && Arrays.equals(arrayOfByte1, arrayOfByte))
                      c.c = true; 
                  } 
                } 
              } 
              arrayList.add(c);
            } catch (Exception exception) {} 
          continue;
        } 
        Collections.sort(arrayList, new a(this));
        return arrayList;
      } 
    } 
    Collections.sort(arrayList, new a(this));
    return arrayList;
  }
  
  public boolean a(Context paramContext) {
    List<c> list = a(paramContext, (new Intent("com.baidu.intent.action.GALAXY")).setPackage(paramContext.getPackageName()), true);
    boolean bool1 = false;
    byte b = 0;
    if (list == null || list.size() == 0) {
      boolean bool2;
      b = 0;
      while (true) {
        bool2 = bool1;
        if (b < 3) {
          Log.w("CuidBuddyInfoManager", "galaxy lib host missing meta-data,make sure you know the right way to integrate galaxy");
          b++;
          continue;
        } 
        break;
      } 
      return bool2;
    } 
    boolean bool = ((c)list.get(0)).c;
    if (!bool)
      while (b < 3) {
        Log.w("CuidBuddyInfoManager", "galaxy config err, In the release version of the signature should be matched");
        b++;
      }  
    return bool;
  }
  
  List<c> b(Context paramContext) {
    List<c> list2 = this.b;
    if (list2 != null)
      return list2; 
    a(paramContext);
    List<c> list1 = a(paramContext, new Intent("com.baidu.intent.action.GALAXY"), true);
    this.b = list1;
    return list1;
  }
  
  class a implements Comparator<c> {
    final d a;
    
    a(d this$0) {}
    
    public int a(c param1c1, c param1c2) {
      int i = param1c2.b - param1c1.b;
      if (i == 0) {
        if (param1c1.d && param1c2.d)
          return 0; 
        if (param1c1.d)
          return -1; 
        if (param1c2.d)
          return 1; 
      } 
      return i;
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\bbalbscesium\d.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */