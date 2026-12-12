package com.google.gson;

import com.google.gson.internal.ReflectionAccessFilterHelper;

public interface ReflectionAccessFilter {
  public static final ReflectionAccessFilter BLOCK_ALL_ANDROID;
  
  public static final ReflectionAccessFilter BLOCK_ALL_JAVA;
  
  public static final ReflectionAccessFilter BLOCK_ALL_PLATFORM;
  
  public static final ReflectionAccessFilter BLOCK_INACCESSIBLE_JAVA = new ReflectionAccessFilter() {
      public ReflectionAccessFilter.FilterResult check(Class<?> param1Class) {
        ReflectionAccessFilter.FilterResult filterResult;
        if (ReflectionAccessFilterHelper.isJavaType(param1Class)) {
          filterResult = ReflectionAccessFilter.FilterResult.BLOCK_INACCESSIBLE;
        } else {
          filterResult = ReflectionAccessFilter.FilterResult.INDECISIVE;
        } 
        return filterResult;
      }
      
      public String toString() {
        return "ReflectionAccessFilter#BLOCK_INACCESSIBLE_JAVA";
      }
    };
  
  static {
    BLOCK_ALL_JAVA = new ReflectionAccessFilter() {
        public ReflectionAccessFilter.FilterResult check(Class<?> param1Class) {
          ReflectionAccessFilter.FilterResult filterResult;
          if (ReflectionAccessFilterHelper.isJavaType(param1Class)) {
            filterResult = ReflectionAccessFilter.FilterResult.BLOCK_ALL;
          } else {
            filterResult = ReflectionAccessFilter.FilterResult.INDECISIVE;
          } 
          return filterResult;
        }
        
        public String toString() {
          return "ReflectionAccessFilter#BLOCK_ALL_JAVA";
        }
      };
    BLOCK_ALL_ANDROID = new ReflectionAccessFilter() {
        public ReflectionAccessFilter.FilterResult check(Class<?> param1Class) {
          ReflectionAccessFilter.FilterResult filterResult;
          if (ReflectionAccessFilterHelper.isAndroidType(param1Class)) {
            filterResult = ReflectionAccessFilter.FilterResult.BLOCK_ALL;
          } else {
            filterResult = ReflectionAccessFilter.FilterResult.INDECISIVE;
          } 
          return filterResult;
        }
        
        public String toString() {
          return "ReflectionAccessFilter#BLOCK_ALL_ANDROID";
        }
      };
    BLOCK_ALL_PLATFORM = new ReflectionAccessFilter() {
        public ReflectionAccessFilter.FilterResult check(Class<?> param1Class) {
          ReflectionAccessFilter.FilterResult filterResult;
          if (ReflectionAccessFilterHelper.isAnyPlatformType(param1Class)) {
            filterResult = ReflectionAccessFilter.FilterResult.BLOCK_ALL;
          } else {
            filterResult = ReflectionAccessFilter.FilterResult.INDECISIVE;
          } 
          return filterResult;
        }
        
        public String toString() {
          return "ReflectionAccessFilter#BLOCK_ALL_PLATFORM";
        }
      };
  }
  
  FilterResult check(Class<?> paramClass);
  
  public enum FilterResult {
    ALLOW, BLOCK_ALL, BLOCK_INACCESSIBLE, INDECISIVE;
    
    private static final FilterResult[] $VALUES;
    
    static {
      FilterResult filterResult4 = new FilterResult("ALLOW", 0);
      ALLOW = filterResult4;
      FilterResult filterResult3 = new FilterResult("INDECISIVE", 1);
      INDECISIVE = filterResult3;
      FilterResult filterResult2 = new FilterResult("BLOCK_INACCESSIBLE", 2);
      BLOCK_INACCESSIBLE = filterResult2;
      FilterResult filterResult1 = new FilterResult("BLOCK_ALL", 3);
      BLOCK_ALL = filterResult1;
      $VALUES = new FilterResult[] { filterResult4, filterResult3, filterResult2, filterResult1 };
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\gson\ReflectionAccessFilter.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */