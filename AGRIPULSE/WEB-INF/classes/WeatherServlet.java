// Source code is decompiled from a .class file using FernFlower decompiler (from Intellij IDEA).
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.net.HttpURLConnection;
import java.net.URL;
import java.util.Scanner;
import org.json.JSONArray;
import org.json.JSONObject;

public class WeatherServlet extends HttpServlet {
   public WeatherServlet() {
   }

   protected void doGet(HttpServletRequest var1, HttpServletResponse var2) throws ServletException, IOException {
      double var3 = 60.1;
      double var5 = 9.58;
      String var7 = String.format("https://api.met.no/weatherapi/locationforecast/2.0/compact?lat=%.4f&lon=%.4f", var3, var5);
      double var8 = Double.NaN;
      double var10 = Double.NaN;
      double var12 = Double.NaN;
      HttpURLConnection var14 = null;

      try {
         URL var15 = new URL(var7);
         var14 = (HttpURLConnection)var15.openConnection();
         var14.setRequestMethod("GET");
         var14.setRequestProperty("User-Agent", "AgriPulseApp/1.0 (keerthana@example.com)");
         int var16 = var14.getResponseCode();
         if (var16 != 200) {
            throw new IOException("MET API returned status " + var16);
         }

         Scanner var17 = new Scanner(var14.getInputStream());
         StringBuilder var18 = new StringBuilder();

         while(var17.hasNextLine()) {
            var18.append(var17.nextLine());
         }

         var17.close();
         JSONObject var19 = new JSONObject(var18.toString());
         JSONObject var20 = var19.getJSONObject("properties");
         JSONArray var21 = var20.getJSONArray("timeseries");
         JSONObject var22 = var21.getJSONObject(0);
         JSONObject var23 = var22.getJSONObject("data");
         JSONObject var24;
         JSONObject var25;
         if (var23.has("instant")) {
            var24 = var23.getJSONObject("instant");
            if (var24.has("details")) {
               var25 = var24.getJSONObject("details");
               var8 = var25.optDouble("air_temperature", Double.NaN);
               var12 = var25.optDouble("wind_speed", Double.NaN);
            }
         }

         if (var23.has("next_1_hours")) {
            var24 = var23.getJSONObject("next_1_hours");
            if (var24.has("details")) {
               var25 = var24.getJSONObject("details");
               var10 = var25.optDouble("precipitation_amount", Double.NaN);
            }
         }
      } catch (Exception var29) {
         var29.printStackTrace();
         var1.setAttribute("error", "Failed to fetch weather data: " + var29.getMessage());
      } finally {
         if (var14 != null) {
            var14.disconnect();
         }

      }

      var1.setAttribute("temperature", var8);
      var1.setAttribute("precipitation", var10);
      var1.setAttribute("windSpeed", var12);
      RequestDispatcher var31 = var1.getRequestDispatcher("recommend.jsp");
      var31.forward(var1, var2);
   }
}
