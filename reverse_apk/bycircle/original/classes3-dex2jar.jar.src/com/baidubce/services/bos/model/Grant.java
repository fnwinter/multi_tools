package com.baidubce.services.bos.model;

import java.util.Iterator;
import java.util.List;

public class Grant {
  private List<Grantee> grantee;
  
  private List<Permission> permission;
  
  public Grant() {}
  
  public Grant(List<Grantee> paramList, List<Permission> paramList1) {
    setGrantee(paramList);
    setPermission(paramList1);
  }
  
  private boolean equalList(List paramList1, List paramList2) {
    if (paramList1.size() != paramList2.size())
      return false; 
    Iterator iterator = paramList1.iterator();
    while (iterator.hasNext()) {
      if (!paramList2.contains(iterator.next()))
        return false; 
    } 
    return true;
  }
  
  public boolean equals(Object<Grantee> paramObject) {
    if (this == paramObject)
      return true; 
    if (paramObject == null)
      return false; 
    if (getClass() != paramObject.getClass())
      return false; 
    Grant grant = (Grant)paramObject;
    paramObject = (Object<Grantee>)this.grantee;
    if (paramObject == null) {
      if (grant.grantee != null)
        return false; 
    } else if (!paramObject.equals(grant.grantee)) {
      return false;
    } 
    return !!equalList(this.permission, grant.permission);
  }
  
  public List<Grantee> getGrantee() {
    return this.grantee;
  }
  
  public List<Permission> getPermission() {
    return this.permission;
  }
  
  public int hashCode() {
    int i;
    List<Grantee> list1 = this.grantee;
    int j = 0;
    if (list1 == null) {
      i = 0;
    } else {
      i = list1.hashCode();
    } 
    List<Permission> list = this.permission;
    if (list != null)
      j = list.hashCode(); 
    return (i + 31) * 31 + j;
  }
  
  public void setGrantee(List<Grantee> paramList) {
    this.grantee = paramList;
  }
  
  public void setPermission(List<Permission> paramList) {
    this.permission = paramList;
  }
  
  public String toString() {
    return "Grant [grantee=" + this.grantee + ", permission=" + this.permission + "]";
  }
  
  public Grant withGrantee(List<Grantee> paramList) {
    setGrantee(paramList);
    return this;
  }
  
  public Grant withPermission(List<Permission> paramList) {
    setPermission(paramList);
    return this;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidubce\services\bos\model\Grant.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */