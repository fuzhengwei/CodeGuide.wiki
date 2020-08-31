作者：黑小马

### 阿里图传

```java
import com.alibaba.fastjson.JSON;
import com.alibaba.fastjson.JSONObject;
import org.jsoup.Connection;
import org.jsoup.Jsoup;
import top.hserver.core.ioc.annotation.Bean;

import java.io.File;
import java.io.FileInputStream;
import java.io.InputStream;
import java.util.HashMap;
import java.util.Map;

/**
 * 阿里巴巴国际的图片上传
 *
 * @author hxm
 */
@Bean
public class AliService {

    /**
     * 图片上传
     */
    public static String uploadImg(File file){
        try {
            InputStream inputStream = new FileInputStream(file);
            Map<String,String> head=new HashMap<String, String>();
            head.put("User-Agent","Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:77.0) Gecko/20100101 Firefox/77.0");
            head.put("Referer","https://www.alibaba.com/");
            head.put("Origin","https://www.alibaba.com");
            head.put("Host","kfupload.alibaba.com");
            String text = Jsoup.connect("https://kfupload.alibaba.com/kupload").headers(head).data("name", file.getName()).data("scene", "scImageSearchNsRule").data("file", file.getName(), inputStream).ignoreContentType(true).post().body().text();
            JSONObject jsonObject = JSON.parseObject(text);
            return jsonObject.getString("url");
        }catch (Exception e){
            e.printStackTrace();
        }
        return null;
    }
    public static void main(String[] args) {
        uploadImg(new File("C:\\Users\\hxm\\Pictures\\a.jpg"));
    }
}
```



### 头条图传

```java
package top.hserver.api.figurebed.service;

import com.alibaba.fastjson.JSON;
import com.alibaba.fastjson.JSONObject;
import org.jsoup.Jsoup;
import top.hserver.core.ioc.annotation.Bean;

import java.io.File;
import java.io.FileInputStream;
import java.io.InputStream;
import java.util.HashMap;
import java.util.Map;

/**
 * 今日头条首页中的.富文本编辑器中的图床
 *
 * @author hxm
 */
@Bean
public class TouTiaoService {
    /**
     * 图片上传
     * @param file
     * @return
     */
    public static String uploadImg(File file) {
        try {
            InputStream inputStream = new FileInputStream(file);
            Map<String, String> head = new HashMap<String, String>();
            head.put("User-Agent", "Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:77.0) Gecko/20100101 Firefox/77.0");
            String text = Jsoup.connect("https://www.toutiao.com/mp/agw/article_material/photo/upload_picture/?without_check=1&type=ueditor&pgc_watermark=1&action=uploadimage&encode=utf-8").headers(head).data("type","image/png").data("upfile", file.getName(), inputStream).ignoreContentType(true).post().body().text();
            JSONObject jsonObject = JSON.parseObject(text);
            return jsonObject.getString("url");
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    public static void main(String[] args) {
        String s = uploadImg(new File("C:\\Users\\hxm\\Pictures\\a.jpg"));
        System.out.println(s);
    }

}
```



### 网易严选

```java
package top.hserver.api.figurebed.service;

import com.alibaba.fastjson.JSON;
import com.alibaba.fastjson.JSONObject;
import org.jsoup.Jsoup;
import top.hserver.core.ioc.annotation.Bean;

import java.io.File;
import java.io.FileInputStream;
import java.io.InputStream;
import java.util.HashMap;
import java.util.Map;

/**
 * 网易严选，商品反馈底部接口
 * @author hxm
 */
@Bean
public class YanXuanService {

    /**
     * 图片上传
     * @param file
     * @return
     */
    public static String uploadImg(File file) {
        try {
            InputStream inputStream = new FileInputStream(file);
            Map<String, String> head = new HashMap<String, String>();
            head.put("User-Agent", "Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:77.0) Gecko/20100101 Firefox/77.0");
            head.put("Host", "you.163.com");
            String text = Jsoup.connect("http://you.163.com/xhr/file/upload.json").headers(head).data("file", file.getName(), inputStream).ignoreContentType(true).post().body().text();
            JSONObject jsonObject = JSON.parseObject(text);
            return jsonObject.getJSONArray("data").getString(0);
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    public static void main(String[] args) {
        uploadImg(new File("C:\\Users\\hxm\\Pictures\\a.jpg"));
    }
}
```





#### 以上接口更具网络上流传的接口进行分析 挖掘发现.网络库 Jsoup