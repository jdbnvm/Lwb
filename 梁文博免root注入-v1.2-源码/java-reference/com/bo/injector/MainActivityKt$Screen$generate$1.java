package com.bo.injector;

import android.content.Context;
import androidx.compose.runtime.MutableState;
import com.bo.injector.core.Injector;
import com.bo.injector.core.Signer;
import java.io.File;
import java.util.Map;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SpillingKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Ref;
import kotlin.text.Charsets;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Dispatchers;
import org.json.JSONObject;

/* compiled from: MainActivity.kt */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 4, 0}, xi = 1328)
@DebugMetadata(c = "com.bo.injector.MainActivityKt$Screen$generate$1", f = "MainActivity.kt", i = {0, 0, 0, 0, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 2, 3, 3, 3, 3, 3, 3, 3, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4}, l = {197, 198, 199, 200, 230}, m = "invokeSuspend", n = {"outDir", "unsigned", "baseName", "signed", "outDir", "unsigned", "baseName", "signed", "payload", "outDir", "unsigned", "baseName", "signed", "payload", "nativeLib", "outDir", "unsigned", "baseName", "signed", "payload", "nativeLib", "nativeLib32", "outDir", "unsigned", "baseName", "signed", "payload", "nativeLib", "nativeLib32", "icons", "cfg", "saved"}, nl = {198, 199, 200, 220, 238}, s = {"L$0", "L$1", "L$2", "L$3", "L$0", "L$1", "L$2", "L$3", "L$4", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "L$8", "L$9"}, v = 2)
/* loaded from: classes2.dex */
final class MainActivityKt$Screen$generate$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
    final /* synthetic */ MutableState<Integer> $ballIdx$delegate;
    final /* synthetic */ MutableState<Integer> $bgIdx$delegate;
    final /* synthetic */ MutableState<Boolean> $busy$delegate;
    final /* synthetic */ MutableState<Integer> $colorIdx$delegate;
    final /* synthetic */ Context $ctx;
    final /* synthetic */ MutableState<byte[]> $customBall$delegate;
    final /* synthetic */ MutableState<byte[]> $customBg$delegate;
    final /* synthetic */ MutableState<String> $error$delegate;
    final /* synthetic */ MutableState<Boolean> $hookNet$delegate;
    final /* synthetic */ Injector.Info $i;
    final /* synthetic */ MutableState<Integer> $mode$delegate;
    final /* synthetic */ MutableState<File> $outApk$delegate;
    final /* synthetic */ MutableState<String> $savedName$delegate;
    final /* synthetic */ File $src;
    final /* synthetic */ MutableState<String> $status$delegate;
    Object L$0;
    Object L$1;
    Object L$2;
    Object L$3;
    Object L$4;
    Object L$5;
    Object L$6;
    Object L$7;
    Object L$8;
    Object L$9;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    MainActivityKt$Screen$generate$1(Context context, Injector.Info info, MutableState<Boolean> mutableState, MutableState<String> mutableState2, MutableState<File> mutableState3, MutableState<String> mutableState4, MutableState<Integer> mutableState5, MutableState<byte[]> mutableState6, MutableState<Integer> mutableState7, MutableState<byte[]> mutableState8, MutableState<Integer> mutableState9, MutableState<Integer> mutableState10, MutableState<Boolean> mutableState11, File file, MutableState<String> mutableState12, Continuation<? super MainActivityKt$Screen$generate$1> continuation) {
        super(2, continuation);
        this.$ctx = context;
        this.$i = info;
        this.$busy$delegate = mutableState;
        this.$error$delegate = mutableState2;
        this.$outApk$delegate = mutableState3;
        this.$status$delegate = mutableState4;
        this.$ballIdx$delegate = mutableState5;
        this.$customBall$delegate = mutableState6;
        this.$bgIdx$delegate = mutableState7;
        this.$customBg$delegate = mutableState8;
        this.$colorIdx$delegate = mutableState9;
        this.$mode$delegate = mutableState10;
        this.$hookNet$delegate = mutableState11;
        this.$src = file;
        this.$savedName$delegate = mutableState12;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new MainActivityKt$Screen$generate$1(this.$ctx, this.$i, this.$busy$delegate, this.$error$delegate, this.$outApk$delegate, this.$status$delegate, this.$ballIdx$delegate, this.$customBall$delegate, this.$bgIdx$delegate, this.$customBg$delegate, this.$colorIdx$delegate, this.$mode$delegate, this.$hookNet$delegate, this.$src, this.$savedName$delegate, continuation);
    }

    @Override // kotlin.jvm.functions.Function2
    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
        return ((MainActivityKt$Screen$generate$1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Removed duplicated region for block: B:36:0x01a1  */
    /* JADX WARN: Removed duplicated region for block: B:39:0x01ea  */
    /* JADX WARN: Removed duplicated region for block: B:42:0x0222  */
    /* JADX WARN: Removed duplicated region for block: B:43:0x0225  */
    /* JADX WARN: Removed duplicated region for block: B:46:0x0232  */
    /* JADX WARN: Removed duplicated region for block: B:47:0x0235  */
    /* JADX WARN: Removed duplicated region for block: B:51:0x02d0  */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public final Object invokeSuspend(Object obj) {
        File file;
        Object objWithContext;
        String str;
        File file2;
        File file3;
        Object objWithContext2;
        File file4;
        byte[] bArr;
        Object objWithContext3;
        byte[] bArr2;
        byte[] bArr3;
        File file5;
        File file6;
        Object objWithContext4;
        byte[] bArr4;
        byte[] bArr5;
        byte[] bArr6;
        File file7;
        CoroutineDispatcher io;
        AnonymousClass1 anonymousClass1;
        Ref.ObjectRef objectRef;
        File file8;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = this.label;
        try {
        } finally {
            try {
                MainActivityKt.Screen$lambda$2(this.$busy$delegate, false);
                return Unit.INSTANCE;
            } catch (Throwable th) {
            }
        }
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            MainActivityKt.Screen$lambda$2(this.$busy$delegate, true);
            this.$error$delegate.setValue(null);
            this.$outApk$delegate.setValue(null);
            this.$status$delegate.setValue("注入清单与 payload…");
            File file9 = new File(this.$ctx.getCacheDir(), "build");
            file9.mkdirs();
            file = new File(file9, "unsigned.apk");
            String str2 = this.$i.pkg + "-injected.apk";
            File file10 = new File(file9, str2);
            this.L$0 = SpillingKt.nullOutSpilledVariable(file9);
            this.L$1 = file;
            this.L$2 = str2;
            this.L$3 = file10;
            this.label = 1;
            objWithContext = BuildersKt.withContext(Dispatchers.getIO(), new MainActivityKt$Screen$generate$1$payload$1(this.$ctx, null), this);
            if (objWithContext != coroutine_suspended) {
                str = str2;
                file2 = file9;
                file3 = file10;
            }
            return coroutine_suspended;
        }
        if (i != 1) {
            if (i == 2) {
                bArr = (byte[]) this.L$4;
                File file11 = (File) this.L$3;
                str = (String) this.L$2;
                file = (File) this.L$1;
                file2 = (File) this.L$0;
                ResultKt.throwOnFailure(obj);
                file4 = file11;
                objWithContext2 = obj;
                byte[] bArr7 = (byte[]) objWithContext2;
                this.L$0 = SpillingKt.nullOutSpilledVariable(file2);
                this.L$1 = file;
                this.L$2 = str;
                this.L$3 = file4;
                this.L$4 = bArr;
                this.L$5 = bArr7;
                this.label = 3;
                objWithContext3 = BuildersKt.withContext(Dispatchers.getIO(), new MainActivityKt$Screen$generate$1$nativeLib32$1(this.$ctx, null), this);
                if (objWithContext3 != coroutine_suspended) {
                    bArr2 = bArr;
                    bArr3 = bArr7;
                    file5 = file;
                    file6 = file2;
                    byte[] bArr8 = (byte[]) objWithContext3;
                    this.L$0 = SpillingKt.nullOutSpilledVariable(file6);
                    this.L$1 = file5;
                    this.L$2 = str;
                    this.L$3 = file4;
                    this.L$4 = bArr2;
                    this.L$5 = bArr3;
                    this.L$6 = bArr8;
                    this.label = 4;
                    objWithContext4 = BuildersKt.withContext(Dispatchers.getIO(), new MainActivityKt$Screen$generate$1$icons$1(this.$ctx, this.$ballIdx$delegate, this.$customBall$delegate, this.$bgIdx$delegate, this.$customBg$delegate, null), this);
                    if (objWithContext4 != coroutine_suspended) {
                    }
                }
                return coroutine_suspended;
            }
            if (i == 3) {
                bArr3 = (byte[]) this.L$5;
                byte[] bArr9 = (byte[]) this.L$4;
                File file12 = (File) this.L$3;
                str = (String) this.L$2;
                file5 = (File) this.L$1;
                file6 = (File) this.L$0;
                ResultKt.throwOnFailure(obj);
                file4 = file12;
                bArr2 = bArr9;
                objWithContext3 = obj;
                byte[] bArr82 = (byte[]) objWithContext3;
                this.L$0 = SpillingKt.nullOutSpilledVariable(file6);
                this.L$1 = file5;
                this.L$2 = str;
                this.L$3 = file4;
                this.L$4 = bArr2;
                this.L$5 = bArr3;
                this.L$6 = bArr82;
                this.label = 4;
                objWithContext4 = BuildersKt.withContext(Dispatchers.getIO(), new MainActivityKt$Screen$generate$1$icons$1(this.$ctx, this.$ballIdx$delegate, this.$customBall$delegate, this.$bgIdx$delegate, this.$customBg$delegate, null), this);
                if (objWithContext4 != coroutine_suspended) {
                    bArr4 = bArr3;
                    bArr5 = bArr82;
                    bArr6 = bArr2;
                    file7 = file4;
                    String str3 = str;
                    File file13 = file5;
                    Map map = (Map) objWithContext4;
                    JSONObject jSONObject = new JSONObject();
                    MutableState<Integer> mutableState = this.$colorIdx$delegate;
                    MutableState<Integer> mutableState2 = this.$mode$delegate;
                    MutableState<Boolean> mutableState3 = this.$hookNet$delegate;
                    jSONObject.put("color", ((Pair) MainActivityKt.presets.get(MainActivityKt.Screen$lambda$25(mutableState))).getFirst());
                    jSONObject.put("mode", MainActivityKt.Screen$lambda$28(mutableState2) != 0 ? "system" : "app");
                    jSONObject.put("net", !MainActivityKt.Screen$lambda$31(mutableState3) ? "1" : "0");
                    jSONObject.put("size", 56);
                    jSONObject.put("x", 16);
                    jSONObject.put("y", 220);
                    String string = jSONObject.toString();
                    Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
                    byte[] bytes = string.getBytes(Charsets.UTF_8);
                    Intrinsics.checkNotNullExpressionValue(bytes, "getBytes(...)");
                    Ref.ObjectRef objectRef2 = new Ref.ObjectRef();
                    io = Dispatchers.getIO();
                    anonymousClass1 = new AnonymousClass1(this.$src, file13, this.$i, bArr6, bytes, bArr4, bArr5, map, this.$ctx, file7, objectRef2, str3, this.$hookNet$delegate, null);
                    File file14 = file7;
                    this.L$0 = SpillingKt.nullOutSpilledVariable(file6);
                    this.L$1 = SpillingKt.nullOutSpilledVariable(file13);
                    this.L$2 = SpillingKt.nullOutSpilledVariable(str3);
                    this.L$3 = file14;
                    this.L$4 = SpillingKt.nullOutSpilledVariable(bArr6);
                    this.L$5 = SpillingKt.nullOutSpilledVariable(bArr4);
                    this.L$6 = SpillingKt.nullOutSpilledVariable(bArr5);
                    this.L$7 = SpillingKt.nullOutSpilledVariable(map);
                    this.L$8 = SpillingKt.nullOutSpilledVariable(bytes);
                    this.L$9 = objectRef2;
                    this.label = 5;
                    if (BuildersKt.withContext(io, anonymousClass1, this) != coroutine_suspended) {
                    }
                }
                return coroutine_suspended;
            }
            if (i != 4) {
                if (i != 5) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                objectRef = (Ref.ObjectRef) this.L$9;
                file8 = (File) this.L$3;
                ResultKt.throwOnFailure(obj);
                this.$savedName$delegate.setValue((String) objectRef.element);
                this.$outApk$delegate.setValue(file8);
                this.$status$delegate.setValue("已生成并签名（v1/v2/v3）");
                MainActivityKt.Screen$lambda$2(this.$busy$delegate, false);
                return Unit.INSTANCE;
            }
            byte[] bArr10 = (byte[]) this.L$6;
            byte[] bArr11 = (byte[]) this.L$5;
            byte[] bArr12 = (byte[]) this.L$4;
            File file15 = (File) this.L$3;
            str = (String) this.L$2;
            file5 = (File) this.L$1;
            file6 = (File) this.L$0;
            ResultKt.throwOnFailure(obj);
            objWithContext4 = obj;
            bArr5 = bArr10;
            bArr4 = bArr11;
            bArr6 = bArr12;
            file7 = file15;
            String str32 = str;
            File file132 = file5;
            Map map2 = (Map) objWithContext4;
            JSONObject jSONObject2 = new JSONObject();
            MutableState<Integer> mutableState4 = this.$colorIdx$delegate;
            MutableState<Integer> mutableState22 = this.$mode$delegate;
            MutableState<Boolean> mutableState32 = this.$hookNet$delegate;
            jSONObject2.put("color", ((Pair) MainActivityKt.presets.get(MainActivityKt.Screen$lambda$25(mutableState4))).getFirst());
            jSONObject2.put("mode", MainActivityKt.Screen$lambda$28(mutableState22) != 0 ? "system" : "app");
            jSONObject2.put("net", !MainActivityKt.Screen$lambda$31(mutableState32) ? "1" : "0");
            jSONObject2.put("size", 56);
            jSONObject2.put("x", 16);
            jSONObject2.put("y", 220);
            String string2 = jSONObject2.toString();
            Intrinsics.checkNotNullExpressionValue(string2, "toString(...)");
            byte[] bytes2 = string2.getBytes(Charsets.UTF_8);
            Intrinsics.checkNotNullExpressionValue(bytes2, "getBytes(...)");
            Ref.ObjectRef objectRef22 = new Ref.ObjectRef();
            io = Dispatchers.getIO();
            anonymousClass1 = new AnonymousClass1(this.$src, file132, this.$i, bArr6, bytes2, bArr4, bArr5, map2, this.$ctx, file7, objectRef22, str32, this.$hookNet$delegate, null);
            File file142 = file7;
            this.L$0 = SpillingKt.nullOutSpilledVariable(file6);
            this.L$1 = SpillingKt.nullOutSpilledVariable(file132);
            this.L$2 = SpillingKt.nullOutSpilledVariable(str32);
            this.L$3 = file142;
            this.L$4 = SpillingKt.nullOutSpilledVariable(bArr6);
            this.L$5 = SpillingKt.nullOutSpilledVariable(bArr4);
            this.L$6 = SpillingKt.nullOutSpilledVariable(bArr5);
            this.L$7 = SpillingKt.nullOutSpilledVariable(map2);
            this.L$8 = SpillingKt.nullOutSpilledVariable(bytes2);
            this.L$9 = objectRef22;
            this.label = 5;
            if (BuildersKt.withContext(io, anonymousClass1, this) != coroutine_suspended) {
                objectRef = objectRef22;
                file8 = file142;
                this.$savedName$delegate.setValue((String) objectRef.element);
                this.$outApk$delegate.setValue(file8);
                this.$status$delegate.setValue("已生成并签名（v1/v2/v3）");
                MainActivityKt.Screen$lambda$2(this.$busy$delegate, false);
                return Unit.INSTANCE;
            }
            return coroutine_suspended;
        }
        file3 = (File) this.L$3;
        str = (String) this.L$2;
        file = (File) this.L$1;
        file2 = (File) this.L$0;
        ResultKt.throwOnFailure(obj);
        objWithContext = obj;
        byte[] bArr13 = (byte[]) objWithContext;
        this.L$0 = SpillingKt.nullOutSpilledVariable(file2);
        this.L$1 = file;
        this.L$2 = str;
        this.L$3 = file3;
        this.L$4 = bArr13;
        this.label = 2;
        objWithContext2 = BuildersKt.withContext(Dispatchers.getIO(), new MainActivityKt$Screen$generate$1$nativeLib$1(this.$ctx, null), this);
        if (objWithContext2 != coroutine_suspended) {
            file4 = file3;
            bArr = bArr13;
            byte[] bArr72 = (byte[]) objWithContext2;
            this.L$0 = SpillingKt.nullOutSpilledVariable(file2);
            this.L$1 = file;
            this.L$2 = str;
            this.L$3 = file4;
            this.L$4 = bArr;
            this.L$5 = bArr72;
            this.label = 3;
            objWithContext3 = BuildersKt.withContext(Dispatchers.getIO(), new MainActivityKt$Screen$generate$1$nativeLib32$1(this.$ctx, null), this);
            if (objWithContext3 != coroutine_suspended) {
            }
        }
        return coroutine_suspended;
    }

    /* compiled from: MainActivity.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 4, 0}, xi = 1328)
    @DebugMetadata(c = "com.bo.injector.MainActivityKt$Screen$generate$1$1", f = "MainActivity.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, nl = {}, s = {}, v = 2)
    /* renamed from: com.bo.injector.MainActivityKt$Screen$generate$1$1, reason: invalid class name */
    static final class AnonymousClass1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ String $baseName;
        final /* synthetic */ byte[] $cfg;
        final /* synthetic */ Context $ctx;
        final /* synthetic */ MutableState<Boolean> $hookNet$delegate;
        final /* synthetic */ Injector.Info $i;
        final /* synthetic */ Map<String, byte[]> $icons;
        final /* synthetic */ byte[] $nativeLib;
        final /* synthetic */ byte[] $nativeLib32;
        final /* synthetic */ byte[] $payload;
        final /* synthetic */ Ref.ObjectRef<String> $saved;
        final /* synthetic */ File $signed;
        final /* synthetic */ File $src;
        final /* synthetic */ File $unsigned;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass1(File file, File file2, Injector.Info info, byte[] bArr, byte[] bArr2, byte[] bArr3, byte[] bArr4, Map<String, byte[]> map, Context context, File file3, Ref.ObjectRef<String> objectRef, String str, MutableState<Boolean> mutableState, Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
            this.$src = file;
            this.$unsigned = file2;
            this.$i = info;
            this.$payload = bArr;
            this.$cfg = bArr2;
            this.$nativeLib = bArr3;
            this.$nativeLib32 = bArr4;
            this.$icons = map;
            this.$ctx = context;
            this.$signed = file3;
            this.$saved = objectRef;
            this.$baseName = str;
            this.$hookNet$delegate = mutableState;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass1(this.$src, this.$unsigned, this.$i, this.$payload, this.$cfg, this.$nativeLib, this.$nativeLib32, this.$icons, this.$ctx, this.$signed, this.$saved, this.$baseName, this.$hookNet$delegate, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Type inference failed for: r10v3, types: [T, java.lang.String] */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) throws Exception {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            File file = this.$src;
            File file2 = this.$unsigned;
            String str = this.$i.pkg;
            if (str == null) {
                str = "app";
            }
            Injector.inject(file, file2, Injector.newAuthority(str), this.$payload, this.$cfg, this.$nativeLib, this.$nativeLib32, this.$icons, MainActivityKt.Screen$lambda$31(this.$hookNet$delegate));
            Signer.sign(this.$unsigned, this.$signed, MainActivityKt.loadKey(this.$ctx), MainActivityKt.loadCert(this.$ctx), this.$i.minSdk);
            this.$unsigned.delete();
            this.$saved.element = MainActivityKt.exportToDownloads(this.$ctx, this.$signed, this.$baseName);
            return Unit.INSTANCE;
        }
    }
}
