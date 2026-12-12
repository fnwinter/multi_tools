package com.blankj.utilcode.util;

import java.io.PrintWriter;
import java.io.StringWriter;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.StringTokenizer;

public class ThrowableUtils {
  private static final String LINE_SEP = System.getProperty("line.separator");
  
  private ThrowableUtils() {
    throw new UnsupportedOperationException("u can't instantiate me...");
  }
  
  public static String getFullStackTrace(Throwable paramThrowable) {
    ArrayList<Throwable> arrayList = new ArrayList();
    while (paramThrowable != null && !arrayList.contains(paramThrowable)) {
      arrayList.add(paramThrowable);
      paramThrowable = paramThrowable.getCause();
    } 
    int i = arrayList.size();
    ArrayList<String> arrayList1 = new ArrayList();
    int j = i - 1;
    List<String> list = getStackFrameList(arrayList.get(j));
    while (true) {
      int k = i - 1;
      if (k >= 0) {
        List<String> list1;
        if (k != 0) {
          list1 = getStackFrameList(arrayList.get(i - 2));
          removeCommonFrames(list, list1);
        } else {
          list1 = list;
        } 
        if (k == j) {
          arrayList1.add(((Throwable)arrayList.get(k)).toString());
        } else {
          arrayList1.add(" Caused by: " + ((Throwable)arrayList.get(k)).toString());
        } 
        arrayList1.addAll(list);
        list = list1;
        i = k;
        continue;
      } 
      StringBuilder stringBuilder = new StringBuilder();
      Iterator<String> iterator = arrayList1.iterator();
      while (iterator.hasNext())
        stringBuilder.append(iterator.next()).append(LINE_SEP); 
      return stringBuilder.toString();
    } 
  }
  
  private static List<String> getStackFrameList(Throwable paramThrowable) {
    StringWriter stringWriter = new StringWriter();
    paramThrowable.printStackTrace(new PrintWriter(stringWriter, true));
    StringTokenizer stringTokenizer = new StringTokenizer(stringWriter.toString(), LINE_SEP);
    ArrayList<String> arrayList = new ArrayList();
    boolean bool = false;
    while (stringTokenizer.hasMoreTokens()) {
      String str = stringTokenizer.nextToken();
      int i = str.indexOf("at");
      if (i != -1 && str.substring(0, i).trim().isEmpty()) {
        arrayList.add(str);
        bool = true;
        continue;
      } 
      if (bool)
        break; 
    } 
    return arrayList;
  }
  
  private static void removeCommonFrames(List<String> paramList1, List<String> paramList2) {
    int j = paramList1.size() - 1;
    for (int i = paramList2.size() - 1; j >= 0 && i >= 0; i--) {
      if (((String)paramList1.get(j)).equals(paramList2.get(i)))
        paramList1.remove(j); 
      j--;
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\blank\\utilcod\\util\ThrowableUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */