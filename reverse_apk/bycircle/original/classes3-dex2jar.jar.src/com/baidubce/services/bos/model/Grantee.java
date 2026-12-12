package com.baidubce.services.bos.model;

public class Grantee {
  private String id;
  
  public Grantee() {}
  
  public Grantee(String paramString) {
    setId(paramString);
  }
  
  public boolean equals(Object paramObject) {
    if (this == paramObject)
      return true; 
    if (paramObject == null)
      return false; 
    if (getClass() != paramObject.getClass())
      return false; 
    paramObject = paramObject;
    String str = this.id;
    if (str == null) {
      if (((Grantee)paramObject).id != null)
        return false; 
    } else if (!str.equals(((Grantee)paramObject).id)) {
      return false;
    } 
    return true;
  }
  
  public String getId() {
    return this.id;
  }
  
  public int hashCode() {
    int i;
    String str = this.id;
    if (str == null) {
      i = 0;
    } else {
      i = str.hashCode();
    } 
    return 31 + i;
  }
  
  public void setId(String paramString) {
    this.id = paramString;
  }
  
  public String toString() {
    return "Grantee [id=" + this.id + "]";
  }
  
  public Grantee withId(String paramString) {
    setId(paramString);
    return this;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidubce\services\bos\model\Grantee.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */