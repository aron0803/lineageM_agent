import com.sun.net.httpserver.HttpServer;
import com.sun.net.httpserver.HttpHandler;
import com.sun.net.httpserver.HttpExchange;

import javax.crypto.Cipher;
import javax.crypto.spec.IvParameterSpec;
import javax.crypto.spec.SecretKeySpec;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.URLDecoder;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.util.Base64;
import java.util.concurrent.Executors;

/**
 * LocalAuthServer — 天堂M助手/特工 認證封包導到本機（mock ttmtg.igcps.com 的 fauth API）。
 *
 * 协议（对照 fauth library smali）：
 *   POST {base}/index/auth/pass
 *     body = "data=" + base64( AES/CBC/PKCS5Padding( json, key=aesKey, iv=aesIv ) )
 *            json = {dev, win, card, time, signature, version, skipDev, token, password}
 *     resp = {"data":"<base64( AES/CBC/PKCS5Padding( authResultJson, key=md5_16(time+dev), iv=aesIv ) )>"}
 *     authResultJson = {status, code, endtime, remainingtimes, servertime, token, msg}
 *   GET  {base}/index/auth/get_version_link?type=apk  -> VersionModel json
 *   heartbeat = 同一個 /pass（fauth startHeartbeat 週期性重送 sendAuth）
 *
 * key/iv 来自 app 的 StringFog 解密：aesKey=2aadfff432acd556, aesIv=fcfaccbadbcaddaf。
 * md5_16(s) = md5hex(s).substring(8,24)（MD5Helper.encrypt16）。
 *
 * 用法：java LocalAuthServer.java [port] [mode]
 *   mode=free      -> endtime=now+30min, remainingtimes=3（對齊官方「免費試用30分鐘／每天3次」）
 *   mode=unlimited -> endtime=now+300000000s (~9.5y), remainingtimes=300000000
 */
public class LocalAuthServer {

    static final String AES_KEY = "2aadfff432acd556";
    static final String AES_IV  = "fcfaccbadbcaddaf";
    static final int PORT = 8765;
    static String MODE = "free";

    public static void main(String[] args) throws Exception {
        int port = args.length > 0 ? Integer.parseInt(args[0]) : PORT;
        if (args.length > 1) MODE = args[1];
        HttpServer server = HttpServer.create(new java.net.InetSocketAddress(port), 0);
        server.setExecutor(Executors.newFixedThreadPool(4));
        server.createContext("/index/auth/pass", new PassHandler());
        server.createContext("/index/auth/get_version_link", new VersionHandler());
        server.createContext("/", new CatchAll());
        server.start();
        System.out.println("[LocalAuthServer] listening on :" + port + " mode=" + MODE);
    }

    static String md5_16(String s) throws Exception {
        MessageDigest md = MessageDigest.getInstance("MD5");
        byte[] d = md.digest(s.getBytes(StandardCharsets.UTF_8));
        StringBuilder sb = new StringBuilder();
        for (byte b : d) sb.append(String.format("%02x", b));
        String hex = sb.toString();
        return hex.substring(8, 24);
    }

    static String aesEncrypt(String plain, String key, String iv) throws Exception {
        Cipher c = Cipher.getInstance("AES/CBC/PKCS5Padding");
        c.init(Cipher.ENCRYPT_MODE, new SecretKeySpec(key.getBytes(StandardCharsets.UTF_8), "AES"),
               new IvParameterSpec(iv.getBytes(StandardCharsets.UTF_8)));
        return Base64.getEncoder().encodeToString(c.doFinal(plain.getBytes(StandardCharsets.UTF_8)));
    }

    static String aesDecrypt(String b64, String key, String iv) throws Exception {
        Cipher c = Cipher.getInstance("AES/CBC/PKCS5Padding");
        c.init(Cipher.DECRYPT_MODE, new SecretKeySpec(key.getBytes(StandardCharsets.UTF_8), "AES"),
               new IvParameterSpec(iv.getBytes(StandardCharsets.UTF_8)));
        return new String(c.doFinal(Base64.getDecoder().decode(b64)), StandardCharsets.UTF_8);
    }

    static String jsonStr(String json, String field) {
        int i = json.indexOf("\"" + field + "\"");
        if (i < 0) return null;
        i = json.indexOf(':', i);
        if (i < 0) return null;
        i++;
        while (i < json.length() && (json.charAt(i) == ' ' || json.charAt(i) == '"')) i++;
        int j = i;
        while (j < json.length() && json.charAt(j) != '"' && json.charAt(j) != ',' && json.charAt(j) != '}') j++;
        return json.substring(i, j);
    }

    static void send(HttpExchange ex, int code, String body) throws Exception {
        byte[] b = body.getBytes(StandardCharsets.UTF_8);
        ex.getResponseHeaders().set("Content-Type", "application/json; charset=utf-8");
        ex.sendResponseHeaders(code, b.length);
        OutputStream os = ex.getResponseBody();
        os.write(b);
        os.close();
    }

    static class PassHandler implements HttpHandler {
        public void handle(HttpExchange ex) {
            try { handle0(ex); } catch (Exception e) { e.printStackTrace(); }
        }
        void handle0(HttpExchange ex) throws Exception {
            InputStream is = ex.getRequestBody();
            byte[] buf = is.readAllBytes();
            is.close();
            String body = new String(buf, StandardCharsets.UTF_8);
            String val = body;
            int eq = body.indexOf("data=");
            if (eq >= 0) val = body.substring(eq + 5);
            val = URLDecoder.decode(val, "UTF-8");
            String reqJson = aesDecrypt(val, AES_KEY, AES_IV);
            System.out.println("[pass] req=" + reqJson);

            String time = jsonStr(reqJson, "time");
            String dev  = jsonStr(reqJson, "dev");
            if (time == null) time = String.valueOf(System.currentTimeMillis() / 1000);
            if (dev == null) dev = "local";
            long now = System.currentTimeMillis() / 1000;
            long endtime;
            int remaining;
            if ("unlimited".equals(MODE)) { endtime = now + 300000000L; remaining = 300000000; }
            else { endtime = now + 1800L; remaining = 3; }

            String authJson = "{\"status\":0,\"code\":200,\"endtime\":" + endtime
                    + ",\"remainingtimes\":" + remaining
                    + ",\"servertime\":" + now
                    + ",\"token\":\"localmock\",\"msg\":\"\"}";
            String respKey = md5_16(time + dev);
            String data = aesEncrypt(authJson, respKey, AES_IV);
            String resp = "{\"data\":\"" + data + "\"}";
            System.out.println("[pass] resp=" + authJson);
            send(ex, 200, resp);
        }
    }

    static class VersionHandler implements HttpHandler {
        public void handle(HttpExchange ex) {
            try { handle0(ex); } catch (Exception e) { e.printStackTrace(); }
        }
        void handle0(HttpExchange ex) throws Exception {
            String q = ex.getRequestURI().getQuery();
            System.out.println("[version] query=" + q);
            String body = "{\"data\":{\"version\":\"261230\",\"date\":\"2026-12-30 00:00:00\","
                    + "\"link\":\"http://10.0.2.2:8765/local.apk\",\"md5_file\":\"local\","
                    + "\"update\":0,\"message\":\"local mock: no update\"},\"code\":200,\"status\":1}";
            send(ex, 200, body);
        }
    }

    static class CatchAll implements HttpHandler {
        public void handle(HttpExchange ex) {
            try { handle0(ex); } catch (Exception e) { e.printStackTrace(); }
        }
        void handle0(HttpExchange ex) throws Exception {
            InputStream is = ex.getRequestBody();
            byte[] buf = is.readAllBytes();
            is.close();
            String body = new String(buf, StandardCharsets.UTF_8);
            System.out.println("[catchall] " + ex.getRequestMethod() + " " + ex.getRequestURI()
                    + (body.isEmpty() ? "" : " body=" + body));
            send(ex, 200, "{\"code\":200,\"status\":1,\"data\":{}}");
        }
    }
}