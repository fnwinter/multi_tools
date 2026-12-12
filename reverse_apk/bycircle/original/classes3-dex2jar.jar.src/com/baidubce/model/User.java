package com.baidubce.model;

public class User {
  private String displayName;
  
  private String id;
  
  public User() {}
  
  public User(String paramString1, String paramString2) {
    setId(paramString1);
    setDisplayName(paramString2);
  }
  
  public boolean equals(Object paramObject) {
    if (this == paramObject)
      return true; 
    if (paramObject == null)
      return false; 
    if (getClass() != paramObject.getClass())
      return false; 
    paramObject = paramObject;
    String str = this.displayName;
    if (str == null) {
      if (((User)paramObject).displayName != null)
        return false; 
    } else if (!str.equals(((User)paramObject).displayName)) {
      return false;
    } 
    str = this.id;
    if (str == null) {
      if (((User)paramObject).id != null)
        return false; 
    } else if (!str.equals(((User)paramObject).id)) {
      return false;
    } 
    return true;
  }
  
  public String getDisplayName() {
    return this.displayName;
  }
  
  public String getId() {
    return this.id;
  }
  
  public int hashCode() {
    int i;
    String str = this.displayName;
    int j = 0;
    if (str == null) {
      i = 0;
    } else {
      i = str.hashCode();
    } 
    str = this.id;
    if (str != null)
      j = str.hashCode(); 
    return (i + 31) * 31 + j;
  }
  
  public void setDisplayName(String paramString) {
    this.displayName = paramString;
  }
  
  public void setId(String paramString) {
    this.id = paramString;
  }
  
  public String toString() {
    return "User [id=" + this.id + ", displayName=" + this.displayName + "]";
  }
  
  public User withDisplayName(String paramString) {
    setDisplayName(paramString);
    return this;
  }
  
  public User withId(String paramString) {
    setId(paramString);
    return this;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidubce\model\User.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */