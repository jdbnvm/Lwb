package org.antlr.stringtemplate.language;

import antlr.MismatchedTokenException;
import antlr.NoViableAltException;
import antlr.RecognitionException;
import antlr.TreeParser;
import antlr.collections.AST;
import antlr.collections.impl.BitSet;
import java.io.StringWriter;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Map;
import java.util.Set;
import java.util.Vector;
import org.antlr.stringtemplate.StringTemplate;
import org.antlr.stringtemplate.StringTemplateWriter;

/* loaded from: classes3.dex */
public class ActionEvaluator extends TreeParser implements ActionEvaluatorTokenTypes {
    public static final String[] _tokenNames = {"<0>", "EOF", "<2>", "NULL_TREE_LOOKAHEAD", "APPLY", "MULTI_APPLY", "ARGS", "INCLUDE", "\"if\"", "VALUE", "TEMPLATE", "FUNCTION", "SINGLEVALUEARG", "LIST", "NOTHING", "SEMI", "LPAREN", "RPAREN", "\"elseif\"", "COMMA", "ID", "ASSIGN", "COLON", "NOT", "PLUS", "DOT", "\"first\"", "\"rest\"", "\"last\"", "\"length\"", "\"strip\"", "\"trunc\"", "\"super\"", "ANONYMOUS_TEMPLATE", "STRING", "INT", "LBRACK", "RBRACK", "DOTDOTDOT", "TEMPLATE_ARGS", "NESTED_ANONYMOUS_TEMPLATE", "ESC_CHAR", "WS", "WS_CHAR"};
    public static final BitSet _tokenSet_0 = new BitSet(mk_tokenSet_0());
    protected ASTExpr chunk;
    protected StringTemplateWriter out;
    protected StringTemplate self;

    public static class NameValuePair {
        public String name;
        public Object value;
    }

    public ActionEvaluator(StringTemplate stringTemplate, ASTExpr aSTExpr, StringTemplateWriter stringTemplateWriter) {
        this.self = stringTemplate;
        this.chunk = aSTExpr;
        this.out = stringTemplateWriter;
    }

    @Override // antlr.TreeParser
    public void reportError(RecognitionException recognitionException) {
        this.self.error("eval tree parse error", recognitionException);
    }

    public ActionEvaluator() {
        this.self = null;
        this.out = null;
        this.chunk = null;
        this.tokenNames = _tokenNames;
    }

    public final int action(AST ast) throws RecognitionException {
        int i;
        if (ast != ASTNULL) {
        }
        try {
            Object expr = expr(ast);
            ast = this._retTree;
            i = this.chunk.writeAttribute(this.self, expr, this.out);
        } catch (RecognitionException e) {
            reportError(e);
            i = 0;
            if (ast != null) {
                ast = ast.getNextSibling();
            }
        }
        this._retTree = ast;
        return i;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Removed duplicated region for block: B:48:0x00bb  */
    /* JADX WARN: Type inference failed for: r1v10 */
    /* JADX WARN: Type inference failed for: r1v17 */
    /* JADX WARN: Type inference failed for: r1v18 */
    /* JADX WARN: Type inference failed for: r1v19 */
    /* JADX WARN: Type inference failed for: r1v2, types: [int] */
    /* JADX WARN: Type inference failed for: r1v3 */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public final Object expr(AST ast) throws RecognitionException {
        if (ast != ASTNULL) {
        }
        Object obj = null;
        if (ast == null) {
            try {
                ast = ASTNULL;
            } catch (RecognitionException e) {
                e = e;
                reportError(e);
                if (ast != null) {
                    ast = ast.getNextSibling();
                }
                this._retTree = ast;
                return obj;
            }
        }
        ?? type = ast.getType();
        if (type == 4 || type == 5) {
            obj = templateApplication(ast);
            ast = this._retTree;
        } else if (type == 7) {
            obj = templateInclude(ast);
            ast = this._retTree;
        } else {
            try {
                if (type == 9) {
                    match(ast, 9);
                    Object expr = expr(ast.getFirstChild());
                    AST ast2 = this._retTree;
                    ast = ast.getNextSibling();
                    StringWriter stringWriter = new StringWriter();
                    StringTemplateWriter stringTemplateWriter = this.self.getGroup().getStringTemplateWriter(stringWriter);
                    type = stringWriter;
                    if (this.chunk.writeAttribute(this.self, expr, stringTemplateWriter) > 0) {
                        obj = stringWriter.toString();
                        type = stringWriter;
                    }
                } else if (type == 11) {
                    obj = function(ast);
                    ast = this._retTree;
                } else if (type != 13) {
                    if (type != 20) {
                        if (type == 24) {
                            match(ast, 24);
                            Object expr2 = expr(ast.getFirstChild());
                            Object expr3 = expr(this._retTree);
                            AST ast3 = this._retTree;
                            obj = this.chunk.add(expr2, expr3);
                            ast = ast.getNextSibling();
                            type = ast3;
                        } else if (type != 25) {
                            switch (type) {
                                case 33:
                                case 34:
                                case 35:
                                    break;
                                default:
                                    throw new NoViableAltException(ast);
                            }
                        }
                    }
                    obj = attribute(ast);
                    ast = this._retTree;
                } else {
                    obj = list(ast);
                    ast = this._retTree;
                }
            } catch (RecognitionException e2) {
                AST ast4 = type;
                e = e2;
                ast = ast4;
                reportError(e);
                if (ast != null) {
                }
                this._retTree = ast;
                return obj;
            }
        }
        this._retTree = ast;
        return obj;
    }

    /* JADX WARN: Removed duplicated region for block: B:30:0x00cb  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public final Object templateApplication(AST ast) throws RecognitionException {
        if (ast != ASTNULL) {
        }
        Vector vector = new Vector();
        ArrayList arrayList = new ArrayList();
        Object obj = null;
        if (ast == null) {
            try {
                ast = ASTNULL;
            } catch (RecognitionException e) {
                e = e;
                reportError(e);
                if (ast != null) {
                    ast = ast.getNextSibling();
                }
                this._retTree = ast;
                return obj;
            }
        }
        int type = ast.getType();
        int i = 0;
        if (type == 4) {
            match(ast, 4);
            AST firstChild = ast.getFirstChild();
            try {
                Object expr = expr(firstChild);
                AST ast2 = this._retTree;
                while (true) {
                    if (ast2 == null) {
                        ast2 = ASTNULL;
                    }
                    if (ast2.getType() != 10) {
                        break;
                    }
                    template(ast2, vector);
                    ast2 = this._retTree;
                    i++;
                }
                if (i < 1) {
                    throw new NoViableAltException(ast2);
                }
                obj = this.chunk.applyListOfAlternatingTemplates(this.self, expr, vector);
                ast = ast.getNextSibling();
            } catch (RecognitionException e2) {
                e = e2;
                ast = firstChild;
                reportError(e);
                if (ast != null) {
                }
                this._retTree = ast;
                return obj;
            }
        } else if (type == 5) {
            match(ast, 5);
            AST firstChild2 = ast.getFirstChild();
            while (true) {
                if (firstChild2 == null) {
                    try {
                        firstChild2 = ASTNULL;
                    } catch (RecognitionException e3) {
                        e = e3;
                        ast = firstChild2;
                        reportError(e);
                        if (ast != null) {
                        }
                        this._retTree = ast;
                        return obj;
                    }
                }
                if (!_tokenSet_0.member(firstChild2.getType())) {
                    break;
                }
                Object expr2 = expr(firstChild2);
                firstChild2 = this._retTree;
                arrayList.add(expr2);
                i++;
            }
            if (i < 1) {
                throw new NoViableAltException(firstChild2);
            }
            match(firstChild2, 22);
            AST nextSibling = firstChild2.getNextSibling();
            StringTemplateAST stringTemplateAST = (StringTemplateAST) nextSibling;
            match(nextSibling, 33);
            nextSibling.getNextSibling();
            vector.addElement(stringTemplateAST.getStringTemplate());
            obj = this.chunk.applyTemplateToListOfAttributes(this.self, arrayList, stringTemplateAST.getStringTemplate());
            ast = ast.getNextSibling();
        } else {
            throw new NoViableAltException(ast);
        }
        this._retTree = ast;
        return obj;
    }

    /* JADX WARN: Removed duplicated region for block: B:46:0x00f6  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public final Object attribute(AST ast) throws RecognitionException {
        Object obj;
        Object obj2;
        if (ast != ASTNULL) {
        }
        Object obj3 = null;
        if (ast == null) {
            try {
                ast = ASTNULL;
            } catch (RecognitionException e) {
                e = e;
                reportError(e);
                if (ast != null) {
                }
                obj = obj3;
                this._retTree = ast;
                return obj;
            }
        }
        int type = ast.getType();
        if (type == 20) {
            StringTemplateAST stringTemplateAST = (StringTemplateAST) ast;
            match(ast, 20);
            ast = ast.getNextSibling();
            obj = this.self.getAttribute(stringTemplateAST.getText());
        } else if (type == 25) {
            match(ast, 25);
            AST firstChild = ast.getFirstChild();
            try {
                Object expr = expr(firstChild);
                AST ast2 = this._retTree;
                if (ast2 == null) {
                    ast2 = ASTNULL;
                }
                int type2 = ast2.getType();
                if (type2 == 9) {
                    match(ast2, 9);
                    AST firstChild2 = ast2.getFirstChild();
                    try {
                        Object expr2 = expr(firstChild2);
                        AST ast3 = this._retTree;
                        ast2.getNextSibling();
                        obj2 = expr2 != null ? expr2 : null;
                    } catch (RecognitionException e2) {
                        e = e2;
                        ast = firstChild2;
                        reportError(e);
                        if (ast != null) {
                            ast = ast.getNextSibling();
                        }
                        obj = obj3;
                        this._retTree = ast;
                        return obj;
                    }
                } else if (type2 == 20) {
                    match(ast2, 20);
                    ast2.getNextSibling();
                    obj2 = ((StringTemplateAST) ast2).getText();
                } else {
                    throw new NoViableAltException(ast2);
                }
                ast = ast.getNextSibling();
                obj = this.chunk.getObjectProperty(this.self, expr, obj2);
            } catch (RecognitionException e3) {
                e = e3;
                ast = firstChild;
            }
        } else {
            switch (type) {
                case 33:
                    StringTemplateAST stringTemplateAST2 = (StringTemplateAST) ast;
                    match(ast, 33);
                    ast = ast.getNextSibling();
                    obj3 = stringTemplateAST2.getText();
                    if (stringTemplateAST2.getText() != null) {
                        StringTemplate stringTemplate = new StringTemplate(this.self.getGroup(), stringTemplateAST2.getText());
                        stringTemplate.setEnclosingInstance(this.self);
                        stringTemplate.setName("<anonymous template argument>");
                        obj = stringTemplate;
                        break;
                    }
                    obj = obj3;
                    break;
                case 34:
                    StringTemplateAST stringTemplateAST3 = (StringTemplateAST) ast;
                    match(ast, 34);
                    ast = ast.getNextSibling();
                    obj = stringTemplateAST3.getText();
                    break;
                case 35:
                    StringTemplateAST stringTemplateAST4 = (StringTemplateAST) ast;
                    match(ast, 35);
                    ast = ast.getNextSibling();
                    obj = new Integer(stringTemplateAST4.getText());
                    break;
                default:
                    throw new NoViableAltException(ast);
            }
        }
        this._retTree = ast;
        return obj;
    }

    /* JADX WARN: Removed duplicated region for block: B:42:0x008f  */
    /* JADX WARN: Removed duplicated region for block: B:43:0x0094  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public final Object templateInclude(AST ast) throws RecognitionException {
        AST ast2;
        RecognitionException e;
        String obj;
        StringTemplateAST stringTemplateAST;
        if (ast != ASTNULL) {
        }
        StringTemplate stringTemplate = null;
        try {
            match(ast, 7);
            ast2 = ast.getFirstChild();
            if (ast2 == null) {
                try {
                    ast2 = ASTNULL;
                } catch (RecognitionException e2) {
                    e = e2;
                    reportError(e);
                    ast = ast2 == null ? ast2.getNextSibling() : ast2;
                    this._retTree = ast;
                    return stringTemplate;
                }
            }
            int type = ast2.getType();
            if (type == 9) {
                match(ast2, 9);
                AST firstChild = ast2.getFirstChild();
                try {
                    Object expr = expr(firstChild);
                    AST ast3 = this._retTree;
                    StringTemplateAST stringTemplateAST2 = (StringTemplateAST) ast3;
                    if (ast3 == null) {
                        throw new MismatchedTokenException();
                    }
                    ast3.getNextSibling();
                    ast2.getNextSibling();
                    obj = expr != null ? expr.toString() : null;
                    stringTemplateAST = stringTemplateAST2;
                } catch (RecognitionException e3) {
                    e = e3;
                    ast2 = firstChild;
                    reportError(e);
                    if (ast2 == null) {
                    }
                    this._retTree = ast;
                    return stringTemplate;
                }
            } else if (type == 20) {
                StringTemplateAST stringTemplateAST3 = (StringTemplateAST) ast2;
                match(ast2, 20);
                AST nextSibling = ast2.getNextSibling();
                stringTemplateAST = (StringTemplateAST) nextSibling;
                if (nextSibling == null) {
                    throw new MismatchedTokenException();
                }
                nextSibling.getNextSibling();
                obj = stringTemplateAST3.getText();
            } else {
                throw new NoViableAltException(ast2);
            }
            ast = ast.getNextSibling();
            if (obj != null) {
                stringTemplate = this.chunk.getTemplateInclude(this.self, obj, stringTemplateAST);
            }
        } catch (RecognitionException e4) {
            ast2 = ast;
            e = e4;
        }
        this._retTree = ast;
        return stringTemplate;
    }

    public final Object function(AST ast) throws RecognitionException {
        AST ast2;
        RecognitionException e;
        AST nextSibling;
        if (ast != ASTNULL) {
        }
        Object obj = null;
        try {
            match(ast, 11);
            ast2 = ast.getFirstChild();
            if (ast2 == null) {
                try {
                    ast2 = ASTNULL;
                } catch (RecognitionException e2) {
                    e = e2;
                    reportError(e);
                    nextSibling = ast2 != null ? ast2.getNextSibling() : ast2;
                    this._retTree = nextSibling;
                    return obj;
                }
            }
            switch (ast2.getType()) {
                case 26:
                    match(ast2, 26);
                    Object singleFunctionArg = singleFunctionArg(ast2.getNextSibling());
                    AST ast3 = this._retTree;
                    obj = this.chunk.first(singleFunctionArg);
                    break;
                case 27:
                    match(ast2, 27);
                    Object singleFunctionArg2 = singleFunctionArg(ast2.getNextSibling());
                    AST ast4 = this._retTree;
                    obj = this.chunk.rest(singleFunctionArg2);
                    break;
                case 28:
                    match(ast2, 28);
                    Object singleFunctionArg3 = singleFunctionArg(ast2.getNextSibling());
                    AST ast5 = this._retTree;
                    obj = this.chunk.last(singleFunctionArg3);
                    break;
                case 29:
                    match(ast2, 29);
                    Object singleFunctionArg4 = singleFunctionArg(ast2.getNextSibling());
                    AST ast6 = this._retTree;
                    obj = this.chunk.length(singleFunctionArg4);
                    break;
                case 30:
                    match(ast2, 30);
                    Object singleFunctionArg5 = singleFunctionArg(ast2.getNextSibling());
                    AST ast7 = this._retTree;
                    obj = this.chunk.strip(singleFunctionArg5);
                    break;
                case 31:
                    match(ast2, 31);
                    Object singleFunctionArg6 = singleFunctionArg(ast2.getNextSibling());
                    AST ast8 = this._retTree;
                    obj = this.chunk.trunc(singleFunctionArg6);
                    break;
                default:
                    throw new NoViableAltException(ast2);
            }
            nextSibling = ast.getNextSibling();
        } catch (RecognitionException e3) {
            ast2 = ast;
            e = e3;
        }
        this._retTree = nextSibling;
        return obj;
    }

    public final Object list(AST ast) throws RecognitionException {
        AST ast2;
        RecognitionException e;
        Cat cat;
        int i;
        if (ast != ASTNULL) {
        }
        ArrayList arrayList = new ArrayList();
        try {
            match(ast, 13);
            ast2 = ast.getFirstChild();
            i = 0;
        } catch (RecognitionException e2) {
            ast2 = ast;
            e = e2;
        }
        while (true) {
            if (ast2 == null) {
                try {
                    ast2 = ASTNULL;
                } catch (RecognitionException e3) {
                    e = e3;
                    reportError(e);
                    cat = null;
                    ast = ast2 != null ? ast2.getNextSibling() : ast2;
                    this._retTree = ast;
                    return cat;
                }
            }
            int type = ast2.getType();
            if (type != 4 && type != 5 && type != 7 && type != 9 && type != 11 && type != 20 && type != 13) {
                if (type == 14) {
                    match(ast2, 14);
                    ast2 = ast2.getNextSibling();
                    arrayList.add(new ArrayList() { // from class: org.antlr.stringtemplate.language.ActionEvaluator.1
                        {
                            add(null);
                        }
                    }.iterator());
                    i++;
                } else if (type != 24 && type != 25) {
                    switch (type) {
                        case 33:
                        case 34:
                        case 35:
                            break;
                        default:
                            if (i < 1) {
                                throw new NoViableAltException(ast2);
                            }
                            ast = ast.getNextSibling();
                            cat = new Cat(arrayList);
                            this._retTree = ast;
                            return cat;
                    }
                }
            }
            Object expr = expr(ast2);
            ast2 = this._retTree;
            if (expr != null) {
                arrayList.add(expr);
            }
            i++;
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:44:0x00c8  */
    /* JADX WARN: Removed duplicated region for block: B:45:0x00cd  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public final void template(AST ast, Vector vector) throws RecognitionException {
        AST ast2;
        RecognitionException e;
        AST nextSibling;
        if (ast != ASTNULL) {
        }
        try {
            match(ast, 10);
            ast2 = ast.getFirstChild();
            if (ast2 == null) {
                try {
                    ast2 = ASTNULL;
                } catch (RecognitionException e2) {
                    e = e2;
                    reportError(e);
                    nextSibling = ast2 == null ? ast2.getNextSibling() : ast2;
                    this._retTree = nextSibling;
                }
            }
            int type = ast2.getType();
            if (type == 9) {
                match(ast2, 9);
                AST firstChild = ast2.getFirstChild();
                try {
                    Object expr = expr(firstChild);
                    AST ast3 = this._retTree;
                    StringTemplateAST stringTemplateAST = (StringTemplateAST) ast3;
                    if (ast3 == null) {
                        throw new MismatchedTokenException();
                    }
                    ast3.getNextSibling();
                    if (expr != null) {
                        StringTemplate embeddedInstanceOf = this.self.getGroup().getEmbeddedInstanceOf(this.self, expr.toString());
                        if (embeddedInstanceOf != null) {
                            embeddedInstanceOf.setArgumentsAST(stringTemplateAST);
                            vector.addElement(embeddedInstanceOf);
                        }
                    }
                    ast2.getNextSibling();
                } catch (RecognitionException e3) {
                    e = e3;
                    ast2 = firstChild;
                    reportError(e);
                    if (ast2 == null) {
                    }
                    this._retTree = nextSibling;
                }
            } else if (type == 20) {
                StringTemplateAST stringTemplateAST2 = (StringTemplateAST) ast2;
                match(ast2, 20);
                AST nextSibling2 = ast2.getNextSibling();
                StringTemplateAST stringTemplateAST3 = (StringTemplateAST) nextSibling2;
                if (nextSibling2 == null) {
                    throw new MismatchedTokenException();
                }
                nextSibling2.getNextSibling();
                StringTemplate embeddedInstanceOf2 = this.self.getGroup().getEmbeddedInstanceOf(this.self, stringTemplateAST2.getText());
                if (embeddedInstanceOf2 != null) {
                    embeddedInstanceOf2.setArgumentsAST(stringTemplateAST3);
                    vector.addElement(embeddedInstanceOf2);
                }
            } else if (type == 33) {
                match(ast2, 33);
                ast2.getNextSibling();
                StringTemplate stringTemplate = ((StringTemplateAST) ast2).getStringTemplate();
                stringTemplate.setGroup(this.self.getGroup());
                vector.addElement(stringTemplate);
            } else {
                throw new NoViableAltException(ast2);
            }
            nextSibling = ast.getNextSibling();
        } catch (RecognitionException e4) {
            ast2 = ast;
            e = e4;
        }
        this._retTree = nextSibling;
    }

    public final Object singleFunctionArg(AST ast) throws RecognitionException {
        AST firstChild;
        if (ast != ASTNULL) {
        }
        Object obj = null;
        try {
            match(ast, 12);
            firstChild = ast.getFirstChild();
        } catch (RecognitionException e) {
            e = e;
        }
        try {
            obj = expr(firstChild);
            AST ast2 = this._retTree;
            ast = ast.getNextSibling();
        } catch (RecognitionException e2) {
            e = e2;
            ast = firstChild;
            reportError(e);
            if (ast != null) {
                ast = ast.getNextSibling();
            }
            this._retTree = ast;
            return obj;
        }
        this._retTree = ast;
        return obj;
    }

    /* JADX WARN: Removed duplicated region for block: B:35:0x006c  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public final boolean ifCondition(AST ast) throws RecognitionException {
        boolean z;
        if (ast != ASTNULL) {
        }
        if (ast == null) {
            try {
                ast = ASTNULL;
            } catch (RecognitionException e) {
                e = e;
                reportError(e);
                z = false;
                if (ast != null) {
                    ast = ast.getNextSibling();
                }
                this._retTree = ast;
                return z;
            }
        }
        int type = ast.getType();
        if (type != 4 && type != 5 && type != 7 && type != 9 && type != 11 && type != 13 && type != 20) {
            switch (type) {
                case 23:
                    match(ast, 23);
                    AST firstChild = ast.getFirstChild();
                    try {
                        Object ifAtom = ifAtom(firstChild);
                        AST ast2 = this._retTree;
                        ast = ast.getNextSibling();
                        z = !this.chunk.testAttributeTrue(ifAtom);
                    } catch (RecognitionException e2) {
                        e = e2;
                        ast = firstChild;
                        reportError(e);
                        z = false;
                        if (ast != null) {
                        }
                        this._retTree = ast;
                        return z;
                    }
                    this._retTree = ast;
                    return z;
                default:
                    switch (type) {
                        case 33:
                        case 34:
                        case 35:
                            break;
                        default:
                            throw new NoViableAltException(ast);
                    }
                    this._retTree = ast;
                    return z;
                case 24:
                case 25:
                    Object ifAtom2 = ifAtom(ast);
                    ast = this._retTree;
                    z = this.chunk.testAttributeTrue(ifAtom2);
                    this._retTree = ast;
                    return z;
            }
        }
        Object ifAtom22 = ifAtom(ast);
        ast = this._retTree;
        z = this.chunk.testAttributeTrue(ifAtom22);
        this._retTree = ast;
        return z;
    }

    public final Object ifAtom(AST ast) throws RecognitionException {
        Object obj;
        if (ast != ASTNULL) {
        }
        try {
            obj = expr(ast);
            try {
                ast = this._retTree;
            } catch (RecognitionException e) {
                e = e;
                reportError(e);
                if (ast != null) {
                    ast = ast.getNextSibling();
                }
                this._retTree = ast;
                return obj;
            }
        } catch (RecognitionException e2) {
            e = e2;
            obj = null;
        }
        this._retTree = ast;
        return obj;
    }

    /* JADX WARN: Removed duplicated region for block: B:34:0x005b  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public final Map argList(AST ast, StringTemplate stringTemplate, Map map) throws RecognitionException {
        if (ast != ASTNULL) {
        }
        if (map == null) {
            map = new HashMap();
        }
        if (ast == null) {
            try {
                ast = ASTNULL;
            } catch (RecognitionException e) {
                e = e;
                reportError(e);
                if (ast != null) {
                    ast = ast.getNextSibling();
                }
                this._retTree = ast;
                return map;
            }
        }
        int type = ast.getType();
        if (type == 6) {
            match(ast, 6);
            AST firstChild = ast.getFirstChild();
            while (true) {
                if (firstChild == null) {
                    try {
                        firstChild = ASTNULL;
                    } catch (RecognitionException e2) {
                        e = e2;
                        ast = firstChild;
                        reportError(e);
                        if (ast != null) {
                        }
                        this._retTree = ast;
                        return map;
                    }
                }
                if (firstChild.getType() != 21 && firstChild.getType() != 38) {
                    break;
                }
                argumentAssignment(firstChild, stringTemplate, map);
                firstChild = this._retTree;
            }
            ast = ast.getNextSibling();
        } else if (type == 12) {
            singleTemplateArg(ast, stringTemplate, map);
            ast = this._retTree;
        } else {
            throw new NoViableAltException(ast);
        }
        this._retTree = ast;
        return map;
    }

    /* JADX WARN: Removed duplicated region for block: B:26:0x0061  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public final void argumentAssignment(AST ast, StringTemplate stringTemplate, Map map) throws RecognitionException {
        if (ast != ASTNULL) {
        }
        if (ast == null) {
            try {
                ast = ASTNULL;
            } catch (RecognitionException e) {
                e = e;
                reportError(e);
                if (ast != null) {
                    ast = ast.getNextSibling();
                }
                this._retTree = ast;
            }
        }
        int type = ast.getType();
        if (type == 21) {
            match(ast, 21);
            AST firstChild = ast.getFirstChild();
            try {
                StringTemplateAST stringTemplateAST = (StringTemplateAST) firstChild;
                match(firstChild, 20);
                Object expr = expr(firstChild.getNextSibling());
                AST ast2 = this._retTree;
                ast = ast.getNextSibling();
                if (expr != null) {
                    this.self.rawSetArgumentAttribute(stringTemplate, map, stringTemplateAST.getText(), expr);
                }
            } catch (RecognitionException e2) {
                e = e2;
                ast = firstChild;
                reportError(e);
                if (ast != null) {
                }
                this._retTree = ast;
            }
        } else if (type == 38) {
            match(ast, 38);
            ast = ast.getNextSibling();
            stringTemplate.setPassThroughAttributes(true);
        } else {
            throw new NoViableAltException(ast);
        }
        this._retTree = ast;
    }

    public final void singleTemplateArg(AST ast, StringTemplate stringTemplate, Map map) throws RecognitionException {
        AST firstChild;
        if (ast != ASTNULL) {
        }
        try {
            match(ast, 12);
            firstChild = ast.getFirstChild();
        } catch (RecognitionException e) {
            e = e;
        }
        try {
            Object expr = expr(firstChild);
            AST ast2 = this._retTree;
            ast = ast.getNextSibling();
            if (expr != null) {
                Map formalArguments = stringTemplate.getFormalArguments();
                boolean z = true;
                String str = null;
                if (formalArguments != null) {
                    Set keySet = formalArguments.keySet();
                    if (keySet.size() == 1) {
                        z = false;
                        str = (String) keySet.toArray()[0];
                    }
                }
                StringTemplate stringTemplate2 = this.self;
                if (z) {
                    stringTemplate2.error(new StringBuffer("template ").append(stringTemplate.getName()).append(" must have exactly one formal arg in template context ").append(this.self.getEnclosingInstanceStackString()).toString());
                } else {
                    stringTemplate2.rawSetArgumentAttribute(stringTemplate, map, str, expr);
                }
            }
        } catch (RecognitionException e2) {
            e = e2;
            ast = firstChild;
            reportError(e);
            if (ast != null) {
                ast = ast.getNextSibling();
            }
            this._retTree = ast;
        }
        this._retTree = ast;
    }

    private static final long[] mk_tokenSet_0() {
        return new long[]{60180933296L, 0};
    }
}
