package com.kestrel.BBVP;

import android.app.Application;
import org.apache.http.HttpResponse;
import org.apache.http.client.HttpClient;
import org.apache.http.client.methods.HttpGet;
import org.apache.http.client.params.HttpClientParams;
import org.apache.http.impl.client.DefaultHttpClient;
import org.apache.http.params.BasicHttpParams;
import org.apache.http.params.HttpConnectionParams;
import org.apache.http.params.HttpParams;
import org.apache.http.util.EntityUtils;

/* JADX INFO: loaded from: classes.dex */
public class DetailLoading extends Application {
    public static String handleGet(String strUrl) {
        String result;
        try {
            HttpParams params = new BasicHttpParams();
            HttpConnectionParams.setConnectionTimeout(params, 20000);
            HttpConnectionParams.setSoTimeout(params, 20000);
            HttpClientParams.setRedirecting(params, true);
            HttpClient client = new DefaultHttpClient(params);
            HttpGet request = new HttpGet(strUrl);
            HttpResponse response = client.execute(request);
            if (response.getStatusLine().getStatusCode() == 200) {
                result = EntityUtils.toString(response.getEntity(), "UTF-8");
                System.out.println("成功");
            } else {
                result = response.getStatusLine().toString();
                System.out.println("失败");
            }
            return result;
        } catch (Exception e) {
            return e.getMessage();
        }
    }
}
