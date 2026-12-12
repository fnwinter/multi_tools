package com.socks.library.klog;

import android.util.Log;
import com.socks.library.KLog;
import com.socks.library.KLogUtil;
import java.io.StringReader;
import java.io.StringWriter;
import javax.xml.transform.Transformer;
import javax.xml.transform.TransformerFactory;
import javax.xml.transform.stream.StreamResult;
import javax.xml.transform.stream.StreamSource;

public class XmlLog {
  private static String formatXML(String paramString) {
    try {
      StreamSource streamSource = new StreamSource();
      StringReader stringReader = new StringReader();
      this(paramString);
      this(stringReader);
      StreamResult streamResult = new StreamResult();
      StringWriter stringWriter = new StringWriter();
      this();
      this(stringWriter);
      Transformer transformer = TransformerFactory.newInstance().newTransformer();
      transformer.setOutputProperty("indent", "yes");
      transformer.setOutputProperty("{http://xml.apache.org/xslt}indent-amount", "2");
      transformer.transform(streamSource, streamResult);
      return streamResult.getWriter().toString().replaceFirst(">", ">\n");
    } catch (Exception exception) {
      exception.printStackTrace();
      return paramString;
    } 
  }
  
  public static void printXml(String paramString1, String paramString2, String paramString3) {
    if (paramString2 != null) {
      paramString2 = formatXML(paramString2);
      paramString2 = paramString3 + "\n" + paramString2;
    } else {
      paramString2 = paramString3 + "Log with null object";
    } 
    KLogUtil.printLine(paramString1, true);
    for (String paramString3 : paramString2.split(KLog.LINE_SEPARATOR)) {
      if (!KLogUtil.isEmpty(paramString3))
        Log.d(paramString1, "║ " + paramString3); 
    } 
    KLogUtil.printLine(paramString1, false);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\socks\library\klog\XmlLog.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */