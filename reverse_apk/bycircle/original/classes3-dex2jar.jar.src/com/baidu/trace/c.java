package com.baidu.trace;

import com.baidu.trace.b.i;
import java.util.ArrayList;
import org.json.JSONObject;

public final class c implements i {
  private static ArrayList<ac> a;
  
  protected static void b() {
    ArrayList<ac> arrayList = a;
    if (arrayList != null) {
      arrayList.clear();
      a = null;
    } 
  }
  
  public final void a() {
    if (a == null)
      a = new ArrayList<>(); 
    TraceJniInterface.a().clearAttributeData();
    for (ac ac : a)
      TraceJniInterface.a().addAttributeData(ac.a, ac.b); 
  }
  
  public final void a(JSONObject paramJSONObject) {
    new g();
    bm.a();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\c.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */