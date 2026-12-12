package com.baidu.trace.a;

import java.io.DataOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.net.InetSocketAddress;
import java.net.Socket;

public final class k implements b {
  private Socket a = null;
  
  private DataOutputStream b = null;
  
  protected static k e() {
    return new k();
  }
  
  public final void a() {
    try {
      DataOutputStream dataOutputStream = this.b;
      if (dataOutputStream != null)
        dataOutputStream.close(); 
    } catch (Exception exception) {
    
    } finally {
      this.b = null;
      this.a = null;
    } 
    this.b = null;
    this.a = null;
  }
  
  public final void a(e parame) {
    try {
      Socket socket = new Socket();
      this();
      this.a = socket;
      InetSocketAddress inetSocketAddress = new InetSocketAddress();
      this("gateway.yingyan.baidu.com", 8300);
      socket.connect(inetSocketAddress, 8000);
      return;
    } catch (Exception exception) {
      return;
    } finally {
      Exception exception = null;
      if (a.a.a == a.a())
        parame.b(); 
    } 
  }
  
  public final void a(byte[] paramArrayOfbyte) throws IOException {
    if (this.b == null)
      this.b = new DataOutputStream(this.a.getOutputStream()); 
    if (paramArrayOfbyte != null) {
      this.b.write(paramArrayOfbyte);
      this.b.flush();
    } 
  }
  
  public final boolean b() {
    Socket socket = this.a;
    return (socket == null) ? false : (!(!socket.isConnected() || this.a.isClosed() || this.a.isInputShutdown() || this.a.isOutputShutdown()));
  }
  
  public final int c() {
    Socket socket = this.a;
    return (socket != null) ? socket.getLocalPort() : 0;
  }
  
  public final InputStream d() throws IOException {
    return this.a.getInputStream();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\a\k.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */