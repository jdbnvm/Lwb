package org.p017jf.util.jcommander;

import com.beust.jcommander.JCommander;
import com.beust.jcommander.ParameterDescription;
import com.beust.jcommander.Parameters;
import java.io.IOException;
import java.io.StringWriter;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collection;
import java.util.Collections;
import java.util.Comparator;
import java.util.List;
import java.util.Map;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import org.p017jf.util.StringUtils;
import org.p017jf.util.WrappedIndentingWriter;
import org.p017jf.util.collection.Iterables;
import org.p017jf.util.collection.ListUtil;

/* loaded from: classes3.dex */
public class HelpFormatter {
    private int width = 80;

    public HelpFormatter width(int i) {
        this.width = i;
        return this;
    }

    private static ExtendedParameters getExtendedParameters(JCommander jCommander) {
        ExtendedParameters extendedParameters = (ExtendedParameters) jCommander.getObjects().get(0).getClass().getAnnotation(ExtendedParameters.class);
        if (extendedParameters != null) {
            return extendedParameters;
        }
        throw new IllegalStateException("All commands should have an ExtendedParameters annotation");
    }

    private static List<String> getCommandAliases(JCommander jCommander) {
        return ListUtil.newArrayList(getExtendedParameters(jCommander).commandAliases());
    }

    private static boolean includeParametersInUsage(JCommander jCommander) {
        return getExtendedParameters(jCommander).includeParametersInUsage();
    }

    private static String getPostfixDescription(JCommander jCommander) {
        return getExtendedParameters(jCommander).postfixDescription();
    }

    private int getParameterArity(ParameterDescription parameterDescription) {
        if (parameterDescription.getParameter().arity() > 0) {
            return parameterDescription.getParameter().arity();
        }
        Class<?> type = parameterDescription.getParameterized().getType();
        return (type == Boolean.TYPE || type == Boolean.class) ? 0 : 1;
    }

    private List<ParameterDescription> getSortedParameters(JCommander jCommander) {
        ArrayList newArrayList = ListUtil.newArrayList((Collection) jCommander.getParameters());
        final Pattern compile = Pattern.compile("^-*(.*)$");
        Collections.sort(newArrayList, new Comparator<ParameterDescription>() { // from class: org.jf.util.jcommander.HelpFormatter.1
            @Override // java.util.Comparator
            public int compare(ParameterDescription parameterDescription, ParameterDescription parameterDescription2) {
                Matcher matcher = compile.matcher(parameterDescription.getParameter().names()[0]);
                if (matcher.matches()) {
                    String group = matcher.group(1);
                    Matcher matcher2 = compile.matcher(parameterDescription2.getParameter().names()[0]);
                    if (!matcher2.matches()) {
                        throw new IllegalStateException();
                    }
                    return group.compareTo(matcher2.group(1));
                }
                throw new IllegalStateException();
            }
        });
        return newArrayList;
    }

    public String format(JCommander... jCommanderArr) {
        return format(Arrays.asList(jCommanderArr));
    }

    /* JADX WARN: Removed duplicated region for block: B:117:0x01f5 A[Catch: IOException -> 0x0306, TryCatch #0 {IOException -> 0x0306, blocks: (B:3:0x0002, B:4:0x0023, B:7:0x002b, B:9:0x003c, B:11:0x0043, B:12:0x004b, B:14:0x0051, B:17:0x0061, B:22:0x008c, B:24:0x0096, B:25:0x009b, B:28:0x00a5, B:30:0x00b0, B:31:0x00b6, B:33:0x00be, B:36:0x00c9, B:38:0x00ce, B:39:0x00d1, B:41:0x00d8, B:43:0x00db, B:46:0x00e6, B:47:0x00ec, B:50:0x00fd, B:53:0x024f, B:55:0x0259, B:56:0x027a, B:58:0x0280, B:60:0x02ae, B:62:0x02c2, B:63:0x02d1, B:65:0x02d7, B:66:0x02dd, B:71:0x02e4, B:72:0x02e8, B:74:0x02f2, B:75:0x02fa, B:79:0x0107, B:80:0x0117, B:82:0x011d, B:84:0x012d, B:86:0x013d, B:87:0x0151, B:89:0x0157, B:90:0x015d, B:92:0x0163, B:94:0x0169, B:96:0x017a, B:97:0x0175, B:100:0x017d, B:102:0x0183, B:104:0x018d, B:105:0x0197, B:107:0x019d, B:109:0x01a9, B:111:0x01b5, B:113:0x01c5, B:115:0x01d1, B:117:0x01f5, B:119:0x01da, B:120:0x01e3, B:123:0x0200, B:130:0x020c, B:132:0x0214, B:134:0x0226, B:135:0x0237, B:137:0x023d, B:138:0x0247, B:139:0x0232, B:140:0x024b, B:141:0x007d, B:143:0x0087), top: B:2:0x0002 }] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public String format(List<JCommander> list) {
        int i;
        int i2;
        String str;
        try {
            StringWriter stringWriter = new StringWriter();
            int i3 = this.width;
            WrappedIndentingWriter wrappedIndentingWriter = new WrappedIndentingWriter(stringWriter, i3 - 5, i3);
            JCommander jCommander = (JCommander) Iterables.getLast(list);
            wrappedIndentingWriter.write("usage:");
            wrappedIndentingWriter.indent(2);
            for (JCommander jCommander2 : list) {
                wrappedIndentingWriter.write(" ");
                wrappedIndentingWriter.write(ExtendedCommands.commandName(jCommander2));
            }
            int i4 = 0;
            if (includeParametersInUsage(jCommander)) {
                for (ParameterDescription parameterDescription : jCommander.getParameters()) {
                    if (!parameterDescription.getParameter().hidden()) {
                        wrappedIndentingWriter.write(" [");
                        wrappedIndentingWriter.write(parameterDescription.getParameter().getParameter().names()[0]);
                        wrappedIndentingWriter.write("]");
                    }
                }
            } else if (!jCommander.getParameters().isEmpty()) {
                wrappedIndentingWriter.write(" [<options>]");
            }
            if (!jCommander.getCommands().isEmpty()) {
                wrappedIndentingWriter.write(" [<command [<args>]]");
            }
            if (jCommander.getMainParameter() != null) {
                String[] parameterArgumentNames = ExtendedCommands.parameterArgumentNames(jCommander.getMainParameter());
                if (parameterArgumentNames.length == 0) {
                    wrappedIndentingWriter.write(" <args>");
                } else {
                    String str2 = parameterArgumentNames[0];
                    boolean z = (str2.startsWith("<") || str2.startsWith("[")) ? false : true;
                    wrappedIndentingWriter.write(" ");
                    if (z) {
                        wrappedIndentingWriter.write("<");
                    }
                    wrappedIndentingWriter.write(parameterArgumentNames[0]);
                    if (z) {
                        wrappedIndentingWriter.write(">");
                    }
                }
            }
            wrappedIndentingWriter.deindent(2);
            String commandDescription = ExtendedCommands.getCommandDescription(jCommander);
            if (commandDescription != null) {
                wrappedIndentingWriter.write("\n");
                wrappedIndentingWriter.write(commandDescription);
            }
            int i5 = 4;
            if (jCommander.getParameters().isEmpty() && jCommander.getMainParameter() == null) {
                i = 0;
            } else {
                wrappedIndentingWriter.write("\n\nOptions:");
                wrappedIndentingWriter.indent(2);
                for (ParameterDescription parameterDescription2 : getSortedParameters(jCommander)) {
                    if (parameterDescription2.getParameter().hidden()) {
                        i2 = i4;
                    } else {
                        wrappedIndentingWriter.write("\n");
                        wrappedIndentingWriter.indent(i5);
                        if (parameterDescription2.getNames().isEmpty()) {
                            i2 = i4;
                        } else {
                            i2 = i4;
                            wrappedIndentingWriter.write(StringUtils.join(",", parameterDescription2.getParameter().names()));
                        }
                        if (getParameterArity(parameterDescription2) > 0) {
                            String[] parameterArgumentNames2 = ExtendedCommands.parameterArgumentNames(parameterDescription2);
                            for (int i6 = i2; i6 < getParameterArity(parameterDescription2); i6++) {
                                wrappedIndentingWriter.write(" ");
                                if (i6 < parameterArgumentNames2.length) {
                                    wrappedIndentingWriter.write("<");
                                    wrappedIndentingWriter.write(parameterArgumentNames2[i6]);
                                    wrappedIndentingWriter.write(">");
                                } else {
                                    wrappedIndentingWriter.write("<arg>");
                                }
                            }
                        }
                        if (parameterDescription2.getDescription() != null && !parameterDescription2.getDescription().isEmpty()) {
                            wrappedIndentingWriter.write(" - ");
                            wrappedIndentingWriter.write(parameterDescription2.getDescription());
                        }
                        if (parameterDescription2.getDefault() != null) {
                            if (parameterDescription2.getParameterized().getType() == Boolean.class || parameterDescription2.getParameterized().getType() == Boolean.TYPE) {
                                if (((Boolean) parameterDescription2.getDefault()).booleanValue()) {
                                    str = "True";
                                    if (str != null) {
                                        wrappedIndentingWriter.write(" (default: ");
                                        wrappedIndentingWriter.write(str);
                                        wrappedIndentingWriter.write(")");
                                    }
                                }
                                str = null;
                                if (str != null) {
                                }
                            } else {
                                if (List.class.isAssignableFrom(parameterDescription2.getParameterized().getType())) {
                                    if (!((List) parameterDescription2.getDefault()).isEmpty()) {
                                        str = parameterDescription2.getDefault().toString();
                                    }
                                    str = null;
                                } else {
                                    str = parameterDescription2.getDefault().toString();
                                }
                                if (str != null) {
                                }
                            }
                        }
                        wrappedIndentingWriter.deindent(4);
                    }
                    i4 = i2;
                    i5 = 4;
                }
                i = i4;
                if (jCommander.getMainParameter() != null) {
                    String[] parameterArgumentNames3 = ExtendedCommands.parameterArgumentNames(jCommander.getMainParameter());
                    wrappedIndentingWriter.write("\n");
                    wrappedIndentingWriter.indent(4);
                    if (parameterArgumentNames3.length > 0) {
                        wrappedIndentingWriter.write("<");
                        wrappedIndentingWriter.write(parameterArgumentNames3[i]);
                        wrappedIndentingWriter.write(">");
                    } else {
                        wrappedIndentingWriter.write("<args>");
                    }
                    if (jCommander.getMainParameterDescription() != null) {
                        wrappedIndentingWriter.write(" - ");
                        wrappedIndentingWriter.write(jCommander.getMainParameterDescription());
                    }
                    wrappedIndentingWriter.deindent(4);
                }
                wrappedIndentingWriter.deindent(2);
            }
            if (!jCommander.getCommands().isEmpty()) {
                wrappedIndentingWriter.write("\n\nCommands:");
                wrappedIndentingWriter.indent(2);
                ArrayList<Map.Entry> newArrayList = ListUtil.newArrayList((Collection) jCommander.getCommands().entrySet());
                Collections.sort(newArrayList, new Comparator<Map.Entry<String, JCommander>>() { // from class: org.jf.util.jcommander.HelpFormatter.2
                    @Override // java.util.Comparator
                    public int compare(Map.Entry<String, JCommander> entry, Map.Entry<String, JCommander> entry2) {
                        return entry.getKey().compareTo(entry2.getKey());
                    }
                });
                for (Map.Entry entry : newArrayList) {
                    String str3 = (String) entry.getKey();
                    JCommander jCommander3 = (JCommander) entry.getValue();
                    int i7 = i;
                    if (!((Parameters) jCommander3.getObjects().get(i7).getClass().getAnnotation(Parameters.class)).hidden()) {
                        wrappedIndentingWriter.write("\n");
                        wrappedIndentingWriter.indent(4);
                        wrappedIndentingWriter.write(str3);
                        List<String> commandAliases = getCommandAliases(jCommander3);
                        if (!commandAliases.isEmpty()) {
                            wrappedIndentingWriter.write("(");
                            wrappedIndentingWriter.write(StringUtils.join(",", commandAliases));
                            wrappedIndentingWriter.write(")");
                        }
                        String commandDescription2 = jCommander.getCommandDescription(str3);
                        if (commandDescription2 != null) {
                            wrappedIndentingWriter.write(" - ");
                            wrappedIndentingWriter.write(commandDescription2);
                        }
                        wrappedIndentingWriter.deindent(4);
                    }
                    i = i7;
                }
                wrappedIndentingWriter.deindent(2);
            }
            String postfixDescription = getPostfixDescription(jCommander);
            if (!postfixDescription.isEmpty()) {
                wrappedIndentingWriter.write("\n\n");
                wrappedIndentingWriter.write(postfixDescription);
            }
            wrappedIndentingWriter.flush();
            return stringWriter.getBuffer().toString();
        } catch (IOException e) {
            throw new RuntimeException(e);
        }
    }
}
