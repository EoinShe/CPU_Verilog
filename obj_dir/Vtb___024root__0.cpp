// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Vtb.h for the primary calling header

#include "Vtb__pch.h"

VlCoroutine Vtb___024root___eval_initial__TOP__Vtiming__0(Vtb___024root* vlSelf);

void Vtb___024root___eval_initial(Vtb___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vtb___024root___eval_initial\n"); );
    Vtb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    Vtb___024root___eval_initial__TOP__Vtiming__0(vlSelf);
}

void Vtb___024root___eval_sample(Vtb___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vtb___024root___eval_sample\n"); );
    Vtb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
}

#ifdef VL_DEBUG
VL_ATTR_COLD void Vtb___024root___dump_triggers__ico(const ::VlUnpacked<::QData/*63:0*/, 1> &triggers, const ::std::string &tag);
#endif  // VL_DEBUG

bool Vtb___024root___eval_ico(Vtb___024root* vlSelf, ::CData/*0:0*/ firstIteration) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vtb___024root___eval_ico\n"); );
    Vtb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.__VicoTriggered[0U] = ((0xfffffffffffffffeULL 
                                      & vlSelfRef.__VicoTriggered[0U]) 
                                     | (::IData)((::IData)(firstIteration)));
#ifdef VL_DEBUG
    if (VL_UNLIKELY(vlSymsp->_vm_contextp__->debug())) {
        Vtb___024root___dump_triggers__ico(vlSelfRef.__VicoTriggered, "ico"s);
    }
#endif
    return (0U);
}

void Vtb___024root___trigger_orInto__act_vec_vec(::VlUnpacked<::QData/*63:0*/, 1> &out, const ::VlUnpacked<::QData/*63:0*/, 1> &in);
#ifdef VL_DEBUG
VL_ATTR_COLD void Vtb___024root___dump_triggers__act(const ::VlUnpacked<::QData/*63:0*/, 1> &triggers, const ::std::string &tag);
#endif  // VL_DEBUG
bool Vtb___024root___trigger_anySet__act(const ::VlUnpacked<::QData/*63:0*/, 1> &in);

bool Vtb___024root___eval_act(Vtb___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vtb___024root___eval_act\n"); );
    Vtb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Locals
    ::CData/*0:0*/ __VactExecute;
    // Body
    {
        // Inlined CFunc: _eval_triggers_vec__act
        vlSelfRef.__VactTriggered[0U] = (::QData)((::IData)(
                                                            ((vlSelfRef.__Vnontrivs.__VdlySched.awaitingCurrentTime() 
                                                              << 1U) 
                                                             | ((::IData)(vlSelfRef.tb__DOT__clk) 
                                                                & (~ (::IData)(vlSelfRef.__Vtrigprevexpr___TOP__tb__DOT__clk__0))))));
        vlSelfRef.__Vtrigprevexpr___TOP__tb__DOT__clk__0 
            = vlSelfRef.tb__DOT__clk;
    }
    Vtb___024root___trigger_orInto__act_vec_vec(vlSelfRef.__VactTriggered, vlSelfRef.__VactTriggeredAcc);
#ifdef VL_DEBUG
    if (VL_UNLIKELY(vlSymsp->_vm_contextp__->debug())) {
        Vtb___024root___dump_triggers__act(vlSelfRef.__VactTriggered, "act"s);
    }
#endif
    Vtb___024root___trigger_orInto__act_vec_vec(vlSelfRef.__VnbaTriggered, vlSelfRef.__VactTriggered);
    __VactExecute = Vtb___024root___trigger_anySet__act(vlSelfRef.__VactTriggered);
    if (__VactExecute) {
        vlSelfRef.__VactTriggeredAcc.fill(0ULL);
        {
            // Inlined CFunc: _timing_resume
            if ((((2ULL & vlSelfRef.__VactTriggered[0U])) != 0ULL)) {
                vlSelfRef.__Vnontrivs.__VdlySched.resume();
            }
        }
        {
            // Inlined CFunc: _eval_body__act
            if ((((2ULL & vlSelfRef.__VactTriggered[0U])) != 0ULL)) {
                {
                    // Inlined CFunc: _act_comb__TOP__0
                    vlSelfRef.tb__DOT__uut__DOT__rd1 
                        = ((0U == (::IData)(vlSelfRef.tb__DOT__rs1))
                            ? 0U : vlSelfRef.tb__DOT__uut__DOT__regs
                           [vlSelfRef.tb__DOT__rs1]);
                    vlSelfRef.tb__DOT__uut__DOT__rd2 
                        = ((0U == (::IData)(vlSelfRef.tb__DOT__rs2))
                            ? 0U : vlSelfRef.tb__DOT__uut__DOT__regs
                           [vlSelfRef.tb__DOT__rs2]);
                }
            }
        }
    }
    return (__VactExecute);
}

bool Vtb___024root___eval_inact(Vtb___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vtb___024root___eval_inact\n"); );
    Vtb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Locals
    ::CData/*0:0*/ __VinactExecute;
    // Body
    __VinactExecute = vlSelfRef.__Vnontrivs.__VdlySched.awaitingZeroDelay();
    if (__VinactExecute) {
        VL_FATAL_MT("tb.v", 1, "", "ZERODLY: Design Verilated with '--no-sched-zero-delay', but #0 delay executed at runtime");
    }
    return (__VinactExecute);
}

void Vtb___024root___trigger_clear__act(::VlUnpacked<::QData/*63:0*/, 1> &out);

bool Vtb___024root___eval_nba(Vtb___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vtb___024root___eval_nba\n"); );
    Vtb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Locals
    ::CData/*0:0*/ __VnbaExecute;
    // Body
    __VnbaExecute = Vtb___024root___trigger_anySet__act(vlSelfRef.__VnbaTriggered);
    if (__VnbaExecute) {
        {
            // Inlined CFunc: _eval_body__nba
            if ((((1ULL & vlSelfRef.__VnbaTriggered[0U])) != 0ULL)) {
                {
                    // Inlined CFunc: _nba_sequent__TOP__0
                    ::IData/*31:0*/ __Vinline_0__eval_body__nba___Vinline_0__nba_sequent__TOP__0___Vdly_Val__tb__DOT__uut__DOT__regs_0;
                    __Vinline_0__eval_body__nba___Vinline_0__nba_sequent__TOP__0___Vdly_Val__tb__DOT__uut__DOT__regs_0 = 0;
                    ::CData/*4:0*/ __Vinline_0__eval_body__nba___Vinline_0__nba_sequent__TOP__0___Vdly_Dim0__tb__DOT__uut__DOT__regs_1;
                    __Vinline_0__eval_body__nba___Vinline_0__nba_sequent__TOP__0___Vdly_Dim0__tb__DOT__uut__DOT__regs_1 = 0;
                    ::CData/*0:0*/ __Vinline_0__eval_body__nba___Vinline_0__nba_sequent__TOP__0___Vdly_Set__tb__DOT__uut__DOT__regs_2;
                    __Vinline_0__eval_body__nba___Vinline_0__nba_sequent__TOP__0___Vdly_Set__tb__DOT__uut__DOT__regs_2 = 0;
                    __Vinline_0__eval_body__nba___Vinline_0__nba_sequent__TOP__0___Vdly_Set__tb__DOT__uut__DOT__regs_2 = 0U;
                    if (((::IData)(vlSelfRef.tb__DOT__we) 
                         & (0U != (::IData)(vlSelfRef.tb__DOT__rd)))) {
                        __Vinline_0__eval_body__nba___Vinline_0__nba_sequent__TOP__0___Vdly_Val__tb__DOT__uut__DOT__regs_0 
                            = vlSelfRef.tb__DOT__wd;
                        __Vinline_0__eval_body__nba___Vinline_0__nba_sequent__TOP__0___Vdly_Dim0__tb__DOT__uut__DOT__regs_1 
                            = vlSelfRef.tb__DOT__rd;
                        __Vinline_0__eval_body__nba___Vinline_0__nba_sequent__TOP__0___Vdly_Set__tb__DOT__uut__DOT__regs_2 = 1U;
                    }
                    if (__Vinline_0__eval_body__nba___Vinline_0__nba_sequent__TOP__0___Vdly_Set__tb__DOT__uut__DOT__regs_2) {
                        vlSelfRef.tb__DOT__uut__DOT__regs[__Vinline_0__eval_body__nba___Vinline_0__nba_sequent__TOP__0___Vdly_Dim0__tb__DOT__uut__DOT__regs_1] 
                            = __Vinline_0__eval_body__nba___Vinline_0__nba_sequent__TOP__0___Vdly_Val__tb__DOT__uut__DOT__regs_0;
                    }
                }
            }
            if ((((3ULL & vlSelfRef.__VnbaTriggered[0U])) != 0ULL)) {
                {
                    // Inlined CFunc: _act_comb__TOP__0
                    vlSelfRef.tb__DOT__uut__DOT__rd1 
                        = ((0U == (::IData)(vlSelfRef.tb__DOT__rs1))
                            ? 0U : vlSelfRef.tb__DOT__uut__DOT__regs
                           [vlSelfRef.tb__DOT__rs1]);
                    vlSelfRef.tb__DOT__uut__DOT__rd2 
                        = ((0U == (::IData)(vlSelfRef.tb__DOT__rs2))
                            ? 0U : vlSelfRef.tb__DOT__uut__DOT__regs
                           [vlSelfRef.tb__DOT__rs2]);
                }
            }
        }
        Vtb___024root___trigger_clear__act(vlSelfRef.__VnbaTriggered);
    }
    return (__VnbaExecute);
}

bool Vtb___024root___eval_obs(Vtb___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vtb___024root___eval_obs\n"); );
    Vtb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    return (0U);
}

bool Vtb___024root___eval_react(Vtb___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vtb___024root___eval_react\n"); );
    Vtb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    return (0U);
}

void Vtb___024root___eval_postponed(Vtb___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vtb___024root___eval_postponed\n"); );
    Vtb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
}

VlCoroutine Vtb___024root___eval_initial__TOP__Vtiming__0(Vtb___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vtb___024root___eval_initial__TOP__Vtiming__0\n"); );
    Vtb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.tb__DOT__clk = 0U;
    vlSelfRef.tb__DOT__we = 0U;
    vlSelfRef.tb__DOT__rs1 = 0U;
    vlSelfRef.tb__DOT__rs2 = 0U;
    vlSelfRef.tb__DOT__rd = 0U;
    vlSelfRef.tb__DOT__wd = 0U;
    co_await vlSelfRef.__Vnontrivs.__VdlySched.delay(5ULL, 
                                                     nullptr, 
                                                     "tb.v", 
                                                     30);
    vlSelfRef.tb__DOT__we = 1U;
    vlSelfRef.tb__DOT__rd = 1U;
    vlSelfRef.tb__DOT__wd = 0x00000064U;
    vlSelfRef.tb__DOT__clk = 1U;
    co_await vlSelfRef.__Vnontrivs.__VdlySched.delay(5ULL, 
                                                     nullptr, 
                                                     "tb.v", 
                                                     36);
    vlSelfRef.tb__DOT__clk = 0U;
    vlSelfRef.tb__DOT__we = 0U;
    vlSelfRef.tb__DOT__rs1 = 1U;
    vlSelfRef.tb__DOT__rs2 = 0U;
    co_await vlSelfRef.__Vnontrivs.__VdlySched.delay(5ULL, 
                                                     nullptr, 
                                                     "tb.v", 
                                                     44);
    VL_WRITEF_NX("Register 1 = %d\nRegister 0 = %d\n",2
                 , '#',32,vlSelfRef.tb__DOT__uut__DOT__rd1
                 , '#',32,vlSelfRef.tb__DOT__uut__DOT__rd2);
    vlSelfRef.tb__DOT__we = 1U;
    vlSelfRef.tb__DOT__rd = 2U;
    vlSelfRef.tb__DOT__wd = 0x000000c8U;
    co_await vlSelfRef.__Vnontrivs.__VdlySched.delay(5ULL, 
                                                     nullptr, 
                                                     "tb.v", 
                                                     53);
    vlSelfRef.tb__DOT__clk = 1U;
    co_await vlSelfRef.__Vnontrivs.__VdlySched.delay(5ULL, 
                                                     nullptr, 
                                                     "tb.v", 
                                                     56);
    vlSelfRef.tb__DOT__clk = 0U;
    vlSelfRef.tb__DOT__we = 0U;
    vlSelfRef.tb__DOT__rs1 = 1U;
    vlSelfRef.tb__DOT__rs2 = 2U;
    co_await vlSelfRef.__Vnontrivs.__VdlySched.delay(5ULL, 
                                                     nullptr, 
                                                     "tb.v", 
                                                     64);
    VL_WRITEF_NX("Register 1 = %d\nRegister 2 = %d\n",2
                 , '#',32,vlSelfRef.tb__DOT__uut__DOT__rd1
                 , '#',32,vlSelfRef.tb__DOT__uut__DOT__rd2);
    VL_FINISH_MT("tb.v", 68, "");
    co_return;
}

bool Vtb___024root___trigger_anySet__ico(const ::VlUnpacked<::QData/*63:0*/, 1> &in) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vtb___024root___trigger_anySet__ico\n"); );
    // Locals
    ::IData/*31:0*/ n;
    // Body
    n = 0U;
    do {
        if (in[n]) {
            return (1U);
        }
        n = ((::IData)(1U) + n);
    } while ((1U > n));
    return (0U);
}

bool Vtb___024root___trigger_anySet__act(const ::VlUnpacked<::QData/*63:0*/, 1> &in) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vtb___024root___trigger_anySet__act\n"); );
    // Locals
    ::IData/*31:0*/ n;
    // Body
    n = 0U;
    do {
        if (in[n]) {
            return (1U);
        }
        n = ((::IData)(1U) + n);
    } while ((1U > n));
    return (0U);
}

void Vtb___024root___trigger_orInto__act_vec_vec(::VlUnpacked<::QData/*63:0*/, 1> &out, const ::VlUnpacked<::QData/*63:0*/, 1> &in) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vtb___024root___trigger_orInto__act_vec_vec\n"); );
    // Locals
    ::IData/*31:0*/ n;
    // Body
    n = 0U;
    do {
        out[n] = (out[n] | in[n]);
        n = ((::IData)(1U) + n);
    } while ((0U >= n));
}

void Vtb___024root___trigger_clear__act(::VlUnpacked<::QData/*63:0*/, 1> &out) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vtb___024root___trigger_clear__act\n"); );
    // Locals
    ::IData/*31:0*/ n;
    // Body
    n = 0U;
    do {
        out[n] = 0ULL;
        n = ((::IData)(1U) + n);
    } while ((1U > n));
}

#ifdef VL_DEBUG
void Vtb___024root___eval_debug_assertions(Vtb___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vtb___024root___eval_debug_assertions\n"); );
    Vtb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
}
#endif  // VL_DEBUG
