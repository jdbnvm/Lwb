package org.p017jf.util;

import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/* loaded from: classes2.dex */
public class ConsoleUtil {
    public static int getConsoleWidth() {
        try {
            if (System.getProperty("os.name").toLowerCase().contains("windows")) {
                return attemptMode();
            }
            return attemptStty();
        } catch (Exception unused) {
            return 80;
        }
    }

    private static int attemptStty() {
        String attemptCommand = attemptCommand(new String[]{"sh", "-c", "stty size < /dev/tty"});
        if (attemptCommand == null) {
            return 80;
        }
        String[] split = attemptCommand.split(" ");
        if (split.length < 2) {
            return 80;
        }
        return Integer.parseInt(split[1]);
    }

    private static int attemptMode() {
        String attemptCommand = attemptCommand(new String[]{"mode", "con"});
        if (attemptCommand == null) {
            return 80;
        }
        Matcher matcher = Pattern.compile("Columns:[ \t]*(\\d+)").matcher(attemptCommand);
        if (matcher.find()) {
            return Integer.parseInt(matcher.group(1));
        }
        return 80;
    }

    private static String attemptCommand(String[] strArr) {
        try {
            BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(Runtime.getRuntime().exec(strArr).getInputStream()));
            StringBuffer stringBuffer = null;
            while (true) {
                String readLine = bufferedReader.readLine();
                if (readLine == null) {
                    break;
                }
                if (stringBuffer == null) {
                    stringBuffer = new StringBuffer();
                }
                stringBuffer.append(readLine);
            }
            if (stringBuffer != null) {
                return stringBuffer.toString();
            }
        } catch (Exception unused) {
        }
        return null;
    }
}
