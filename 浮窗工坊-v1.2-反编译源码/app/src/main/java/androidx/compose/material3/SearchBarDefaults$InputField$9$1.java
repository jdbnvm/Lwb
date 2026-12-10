package androidx.compose.material3;

import androidx.compose.foundation.text.input.TextFieldState;
import androidx.compose.runtime.SnapshotStateKt;
import androidx.compose.runtime.State;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Ref;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.FlowCollector;
import kotlinx.coroutines.flow.FlowKt;
import org.antlr.stringtemplate.language.ASTExpr;

/* compiled from: SearchBar.kt */
@Metadata(m216d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, m217d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, m218k = 3, m219mv = {2, 0, 0}, m221xi = 48)
@DebugMetadata(m227c = "androidx.compose.material3.SearchBarDefaults$InputField$9$1", m228f = "SearchBar.kt", m229i = {}, m230l = {1442}, m231m = "invokeSuspend", m232n = {}, m234s = {})
/* loaded from: classes.dex */
final class SearchBarDefaults$InputField$9$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
    final /* synthetic */ CoroutineScope $coroutineScope;
    final /* synthetic */ State<Boolean> $focused$delegate;
    final /* synthetic */ SearchBarState $searchBarState;
    final /* synthetic */ TextFieldState $textFieldState;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    SearchBarDefaults$InputField$9$1(SearchBarState searchBarState, TextFieldState textFieldState, CoroutineScope coroutineScope, State<Boolean> state, Continuation<? super SearchBarDefaults$InputField$9$1> continuation) {
        super(2, continuation);
        this.$searchBarState = searchBarState;
        this.$textFieldState = textFieldState;
        this.$coroutineScope = coroutineScope;
        this.$focused$delegate = state;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new SearchBarDefaults$InputField$9$1(this.$searchBarState, this.$textFieldState, this.$coroutineScope, this.$focused$delegate, continuation);
    }

    @Override // kotlin.jvm.functions.Function2
    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
        return ((SearchBarDefaults$InputField$9$1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        boolean isExpanded;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = this.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            isExpanded = SearchBarKt.isExpanded(this.$searchBarState);
            if (!isExpanded) {
                Ref.IntRef intRef = new Ref.IntRef();
                intRef.element = this.$textFieldState.getText().length();
                final TextFieldState textFieldState = this.$textFieldState;
                this.label = 1;
                if (FlowKt.onEach(SnapshotStateKt.snapshotFlow(new Function0() { // from class: androidx.compose.material3.SearchBarDefaults$InputField$9$1$$ExternalSyntheticLambda0
                    @Override // kotlin.jvm.functions.Function0
                    public final Object invoke() {
                        CharSequence text;
                        text = TextFieldState.this.getText();
                        return text;
                    }
                }), new C05252(intRef, this.$searchBarState, this.$coroutineScope, this.$focused$delegate, null)).collect(new FlowCollector() { // from class: androidx.compose.material3.SearchBarDefaults$InputField$9$1.3
                    public final Object emit(CharSequence charSequence, Continuation<? super Unit> continuation) {
                        return Unit.INSTANCE;
                    }

                    @Override // kotlinx.coroutines.flow.FlowCollector
                    public /* bridge */ /* synthetic */ Object emit(Object obj2, Continuation continuation) {
                        return emit((CharSequence) obj2, (Continuation<? super Unit>) continuation);
                    }
                }, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            }
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
        }
        return Unit.INSTANCE;
    }

    /* compiled from: SearchBar.kt */
    @Metadata(m216d1 = {"\u0000\f\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\r\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003H\n"}, m217d2 = {"<anonymous>", "", ASTExpr.DEFAULT_ATTRIBUTE_NAME, ""}, m218k = 3, m219mv = {2, 0, 0}, m221xi = 48)
    @DebugMetadata(m227c = "androidx.compose.material3.SearchBarDefaults$InputField$9$1$2", m228f = "SearchBar.kt", m229i = {}, m230l = {}, m231m = "invokeSuspend", m232n = {}, m234s = {})
    /* renamed from: androidx.compose.material3.SearchBarDefaults$InputField$9$1$2 */
    static final class C05252 extends SuspendLambda implements Function2<CharSequence, Continuation<? super Unit>, Object> {
        final /* synthetic */ CoroutineScope $coroutineScope;
        final /* synthetic */ State<Boolean> $focused$delegate;
        final /* synthetic */ Ref.IntRef $prevLength;
        final /* synthetic */ SearchBarState $searchBarState;
        /* synthetic */ Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C05252(Ref.IntRef intRef, SearchBarState searchBarState, CoroutineScope coroutineScope, State<Boolean> state, Continuation<? super C05252> continuation) {
            super(2, continuation);
            this.$prevLength = intRef;
            this.$searchBarState = searchBarState;
            this.$coroutineScope = coroutineScope;
            this.$focused$delegate = state;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            C05252 c05252 = new C05252(this.$prevLength, this.$searchBarState, this.$coroutineScope, this.$focused$delegate, continuation);
            c05252.L$0 = obj;
            return c05252;
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CharSequence charSequence, Continuation<? super Unit> continuation) {
            return ((C05252) create(charSequence, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            boolean InputField$lambda$5;
            boolean isExpanded;
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            int length = ((CharSequence) this.L$0).length();
            if (length > this.$prevLength.element) {
                InputField$lambda$5 = SearchBarDefaults.InputField$lambda$5(this.$focused$delegate);
                if (InputField$lambda$5) {
                    isExpanded = SearchBarKt.isExpanded(this.$searchBarState);
                    if (!isExpanded) {
                        BuildersKt__Builders_commonKt.launch$default(this.$coroutineScope, null, null, new AnonymousClass1(this.$searchBarState, null), 3, null);
                    }
                }
            }
            this.$prevLength.element = length;
            return Unit.INSTANCE;
        }

        /* compiled from: SearchBar.kt */
        @Metadata(m216d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, m217d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, m218k = 3, m219mv = {2, 0, 0}, m221xi = 48)
        @DebugMetadata(m227c = "androidx.compose.material3.SearchBarDefaults$InputField$9$1$2$1", m228f = "SearchBar.kt", m229i = {}, m230l = {1438}, m231m = "invokeSuspend", m232n = {}, m234s = {})
        /* renamed from: androidx.compose.material3.SearchBarDefaults$InputField$9$1$2$1, reason: invalid class name */
        static final class AnonymousClass1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ SearchBarState $searchBarState;
            int label;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            AnonymousClass1(SearchBarState searchBarState, Continuation<? super AnonymousClass1> continuation) {
                super(2, continuation);
                this.$searchBarState = searchBarState;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new AnonymousClass1(this.$searchBarState, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
                int i = this.label;
                if (i == 0) {
                    ResultKt.throwOnFailure(obj);
                    this.label = 1;
                    if (this.$searchBarState.animateToExpanded(this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                } else {
                    if (i != 1) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    ResultKt.throwOnFailure(obj);
                }
                return Unit.INSTANCE;
            }
        }
    }
}
