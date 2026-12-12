package cn.jzvd;

import java.util.HashMap;
import java.util.Iterator;
import java.util.LinkedHashMap;

public class JZDataSource {
  public static final String URL_KEY_DEFAULT = "URL_KEY_DEFAULT";
  
  public int currentUrlIndex;
  
  public HashMap<String, String> headerMap = new HashMap<>();
  
  public boolean looping = false;
  
  public Object[] objects;
  
  public String title = "";
  
  public LinkedHashMap urlsMap = new LinkedHashMap<>();
  
  public JZDataSource(Object paramObject) {
    this.urlsMap.put("URL_KEY_DEFAULT", paramObject);
    this.currentUrlIndex = 0;
  }
  
  public JZDataSource(String paramString) {
    this.urlsMap.put("URL_KEY_DEFAULT", paramString);
    this.currentUrlIndex = 0;
  }
  
  public JZDataSource(String paramString1, String paramString2) {
    this.urlsMap.put("URL_KEY_DEFAULT", paramString1);
    this.title = paramString2;
    this.currentUrlIndex = 0;
  }
  
  public JZDataSource(LinkedHashMap paramLinkedHashMap) {
    this.urlsMap.clear();
    this.urlsMap.putAll(paramLinkedHashMap);
    this.currentUrlIndex = 0;
  }
  
  public JZDataSource(LinkedHashMap paramLinkedHashMap, String paramString) {
    this.urlsMap.clear();
    this.urlsMap.putAll(paramLinkedHashMap);
    this.title = paramString;
    this.currentUrlIndex = 0;
  }
  
  public JZDataSource cloneMe() {
    LinkedHashMap<Object, Object> linkedHashMap = new LinkedHashMap<>();
    linkedHashMap.putAll(this.urlsMap);
    return new JZDataSource(linkedHashMap, this.title);
  }
  
  public boolean containsTheUrl(Object paramObject) {
    return (paramObject != null) ? this.urlsMap.containsValue(paramObject) : false;
  }
  
  public Object getCurrentKey() {
    return getKeyFromDataSource(this.currentUrlIndex);
  }
  
  public Object getCurrentUrl() {
    return getValueFromLinkedMap(this.currentUrlIndex);
  }
  
  public String getKeyFromDataSource(int paramInt) {
    Iterator<Object> iterator = this.urlsMap.keySet().iterator();
    for (int i = 0; iterator.hasNext(); i++) {
      Object object = iterator.next();
      if (i == paramInt)
        return object.toString(); 
    } 
    return null;
  }
  
  public Object getValueFromLinkedMap(int paramInt) {
    Iterator<Object> iterator = this.urlsMap.keySet().iterator();
    for (int i = 0; iterator.hasNext(); i++) {
      Object object = iterator.next();
      if (i == paramInt)
        return this.urlsMap.get(object); 
    } 
    return null;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\cn\jzvd\JZDataSource.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */