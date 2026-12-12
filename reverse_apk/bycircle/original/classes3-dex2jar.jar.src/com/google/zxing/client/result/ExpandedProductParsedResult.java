package com.google.zxing.client.result;

import java.util.Map;
import java.util.Objects;

public final class ExpandedProductParsedResult extends ParsedResult {
  public static final String KILOGRAM = "KG";
  
  public static final String POUND = "LB";
  
  private final String bestBeforeDate;
  
  private final String expirationDate;
  
  private final String lotNumber;
  
  private final String packagingDate;
  
  private final String price;
  
  private final String priceCurrency;
  
  private final String priceIncrement;
  
  private final String productID;
  
  private final String productionDate;
  
  private final String rawText;
  
  private final String sscc;
  
  private final Map<String, String> uncommonAIs;
  
  private final String weight;
  
  private final String weightIncrement;
  
  private final String weightType;
  
  public ExpandedProductParsedResult(String paramString1, String paramString2, String paramString3, String paramString4, String paramString5, String paramString6, String paramString7, String paramString8, String paramString9, String paramString10, String paramString11, String paramString12, String paramString13, String paramString14, Map<String, String> paramMap) {
    super(ParsedResultType.PRODUCT);
    this.rawText = paramString1;
    this.productID = paramString2;
    this.sscc = paramString3;
    this.lotNumber = paramString4;
    this.productionDate = paramString5;
    this.packagingDate = paramString6;
    this.bestBeforeDate = paramString7;
    this.expirationDate = paramString8;
    this.weight = paramString9;
    this.weightType = paramString10;
    this.weightIncrement = paramString11;
    this.price = paramString12;
    this.priceIncrement = paramString13;
    this.priceCurrency = paramString14;
    this.uncommonAIs = paramMap;
  }
  
  public boolean equals(Object paramObject) {
    boolean bool = paramObject instanceof ExpandedProductParsedResult;
    boolean bool1 = false;
    if (!bool)
      return false; 
    paramObject = paramObject;
    bool = bool1;
    if (Objects.equals(this.productID, ((ExpandedProductParsedResult)paramObject).productID)) {
      bool = bool1;
      if (Objects.equals(this.sscc, ((ExpandedProductParsedResult)paramObject).sscc)) {
        bool = bool1;
        if (Objects.equals(this.lotNumber, ((ExpandedProductParsedResult)paramObject).lotNumber)) {
          bool = bool1;
          if (Objects.equals(this.productionDate, ((ExpandedProductParsedResult)paramObject).productionDate)) {
            bool = bool1;
            if (Objects.equals(this.bestBeforeDate, ((ExpandedProductParsedResult)paramObject).bestBeforeDate)) {
              bool = bool1;
              if (Objects.equals(this.expirationDate, ((ExpandedProductParsedResult)paramObject).expirationDate)) {
                bool = bool1;
                if (Objects.equals(this.weight, ((ExpandedProductParsedResult)paramObject).weight)) {
                  bool = bool1;
                  if (Objects.equals(this.weightType, ((ExpandedProductParsedResult)paramObject).weightType)) {
                    bool = bool1;
                    if (Objects.equals(this.weightIncrement, ((ExpandedProductParsedResult)paramObject).weightIncrement)) {
                      bool = bool1;
                      if (Objects.equals(this.price, ((ExpandedProductParsedResult)paramObject).price)) {
                        bool = bool1;
                        if (Objects.equals(this.priceIncrement, ((ExpandedProductParsedResult)paramObject).priceIncrement)) {
                          bool = bool1;
                          if (Objects.equals(this.priceCurrency, ((ExpandedProductParsedResult)paramObject).priceCurrency)) {
                            bool = bool1;
                            if (Objects.equals(this.uncommonAIs, ((ExpandedProductParsedResult)paramObject).uncommonAIs))
                              bool = true; 
                          } 
                        } 
                      } 
                    } 
                  } 
                } 
              } 
            } 
          } 
        } 
      } 
    } 
    return bool;
  }
  
  public String getBestBeforeDate() {
    return this.bestBeforeDate;
  }
  
  public String getDisplayResult() {
    return String.valueOf(this.rawText);
  }
  
  public String getExpirationDate() {
    return this.expirationDate;
  }
  
  public String getLotNumber() {
    return this.lotNumber;
  }
  
  public String getPackagingDate() {
    return this.packagingDate;
  }
  
  public String getPrice() {
    return this.price;
  }
  
  public String getPriceCurrency() {
    return this.priceCurrency;
  }
  
  public String getPriceIncrement() {
    return this.priceIncrement;
  }
  
  public String getProductID() {
    return this.productID;
  }
  
  public String getProductionDate() {
    return this.productionDate;
  }
  
  public String getRawText() {
    return this.rawText;
  }
  
  public String getSscc() {
    return this.sscc;
  }
  
  public Map<String, String> getUncommonAIs() {
    return this.uncommonAIs;
  }
  
  public String getWeight() {
    return this.weight;
  }
  
  public String getWeightIncrement() {
    return this.weightIncrement;
  }
  
  public String getWeightType() {
    return this.weightType;
  }
  
  public int hashCode() {
    return Objects.hashCode(this.productID) ^ Objects.hashCode(this.sscc) ^ Objects.hashCode(this.lotNumber) ^ Objects.hashCode(this.productionDate) ^ Objects.hashCode(this.bestBeforeDate) ^ Objects.hashCode(this.expirationDate) ^ Objects.hashCode(this.weight) ^ Objects.hashCode(this.weightType) ^ Objects.hashCode(this.weightIncrement) ^ Objects.hashCode(this.price) ^ Objects.hashCode(this.priceIncrement) ^ Objects.hashCode(this.priceCurrency) ^ Objects.hashCode(this.uncommonAIs);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\client\result\ExpandedProductParsedResult.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */