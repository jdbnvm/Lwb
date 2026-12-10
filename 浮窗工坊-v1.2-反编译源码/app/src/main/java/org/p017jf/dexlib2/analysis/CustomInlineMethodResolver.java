package org.p017jf.dexlib2.analysis;

import java.io.BufferedReader;
import java.io.File;
import java.io.IOException;
import java.io.StringReader;
import java.util.ArrayList;
import java.util.Set;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import org.p017jf.dexlib2.HiddenApiRestriction;
import org.p017jf.dexlib2.iface.Annotation;
import org.p017jf.dexlib2.iface.Method;
import org.p017jf.dexlib2.iface.MethodImplementation;
import org.p017jf.dexlib2.iface.instruction.InlineIndexInstruction;
import org.p017jf.dexlib2.immutable.ImmutableMethod;
import org.p017jf.dexlib2.immutable.ImmutableMethodParameter;
import org.p017jf.dexlib2.immutable.reference.ImmutableMethodReference;
import org.p017jf.dexlib2.immutable.util.ParamUtil;
import org.p017jf.util.p019io.Files;

/* loaded from: classes3.dex */
public class CustomInlineMethodResolver extends InlineMethodResolver {
    static final /* synthetic */ boolean $assertionsDisabled = false;
    private static final Pattern longMethodPattern = Pattern.compile("(L[^;]+;)->([^(]+)\\(([^)]*)\\)(.+)");
    private final ClassPath classPath;
    private final Method[] inlineMethods;

    public CustomInlineMethodResolver(ClassPath classPath, String str) {
        this.classPath = classPath;
        StringReader stringReader = new StringReader(str);
        ArrayList arrayList = new ArrayList();
        BufferedReader bufferedReader = new BufferedReader(stringReader);
        try {
            for (String readLine = bufferedReader.readLine(); readLine != null; readLine = bufferedReader.readLine()) {
                if (readLine.length() > 0) {
                    arrayList.add(readLine);
                }
            }
            this.inlineMethods = new Method[arrayList.size()];
            int i = 0;
            while (true) {
                Method[] methodArr = this.inlineMethods;
                if (i >= methodArr.length) {
                    return;
                }
                methodArr[i] = parseAndResolveInlineMethod((String) arrayList.get(i));
                i++;
            }
        } catch (IOException e) {
            throw new RuntimeException("Error while parsing inline table", e);
        }
    }

    public CustomInlineMethodResolver(ClassPath classPath, File file) throws IOException {
        this(classPath, Files.readContent(file));
    }

    @Override // org.p017jf.dexlib2.analysis.InlineMethodResolver
    public Method resolveExecuteInline(AnalyzedInstruction analyzedInstruction) {
        int inlineIndex = ((InlineIndexInstruction) analyzedInstruction.instruction).getInlineIndex();
        if (inlineIndex >= 0) {
            Method[] methodArr = this.inlineMethods;
            if (inlineIndex < methodArr.length) {
                return methodArr[inlineIndex];
            }
        }
        throw new RuntimeException("Invalid method index: " + inlineIndex);
    }

    private Method parseAndResolveInlineMethod(String str) {
        int i;
        Matcher matcher = longMethodPattern.matcher(str);
        if (!matcher.matches()) {
            throw new RuntimeException("Invalid method descriptor: " + str);
        }
        boolean z = true;
        String group = matcher.group(1);
        String group2 = matcher.group(2);
        Iterable<ImmutableMethodParameter> parseParamString = ParamUtil.parseParamString(matcher.group(3));
        String group3 = matcher.group(4);
        ImmutableMethodReference immutableMethodReference = new ImmutableMethodReference(group, group2, parseParamString, group3);
        TypeProto typeProto = this.classPath.getClass(group);
        if (typeProto instanceof ClassProto) {
            for (Method method : ((ClassProto) typeProto).getClassDef().getMethods()) {
                if (method.equals(immutableMethodReference)) {
                    i = method.getAccessFlags();
                    break;
                }
            }
        }
        z = false;
        i = 0;
        if (!z) {
            throw new RuntimeException("Cannot resolve inline method: " + str);
        }
        return new ImmutableMethod(group, group2, parseParamString, group3, i, (Set<? extends Annotation>) null, (Set<HiddenApiRestriction>) null, (MethodImplementation) null);
    }
}
