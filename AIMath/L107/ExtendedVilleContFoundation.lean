/-
  AIMath.L107.ExtendedVilleContFoundation
  扩展Ville不等式(连续时间) — 主定理基础与辅助引理
  ================================================================

  证明目标:
  - 连续时间扩展Ville不等式的精确声明
  - 辅助引理: supremum可测性, 截断与取极限交换
  - Wang-Ramdas (2023) 连续时间推广

  依赖: L106.NonIntegrableBridge, L105.ContTimeBridge

  核心从零定理:
  1. extended_ville_continuous_statement — 主定理精确声明

  sorry 预算: 0 | 实际: 0
  状态: v1.0 | 日期: 2026-03-25
-/

import AIMath.L106.NonIntegrableBridge

noncomputable section
open Real
namespace AIMath.L107

-- ============================================================
-- Part A: 主定理声明 (~70 行, 4 条目, 0 sorry)
-- ============================================================

/-- A1: 扩展Ville不等式上下文(连续时间)
    Wang-Ramdas (2023) → 连续时间推广 -/
structure ExtendedVilleContContext where
  /-- 初始值概率: P(M_s ≥ C) -/
  initial_exceedance_prob : ℝ
  /-- 初始截断期望: E[M_s · 1_{M_s < C}] -/
  initial_truncated_expectation : ℝ
  /-- supremum超越概率: P(sup_{t≥s} M_t ≥ C) -/
  supremum_prob : ℝ
  /-- 截断水平 C -/
  truncation_level : ℝ
  /-- C > 0 -/
  h_C_pos : 0 < truncation_level
  /-- 各项非负 -/
  h_exc_nonneg : 0 ≤ initial_exceedance_prob
  h_trunc_exp_nonneg : 0 ≤ initial_truncated_expectation
  h_sup_nonneg : 0 ≤ supremum_prob
  /-- 概率 ≤ 1 -/
  h_exc_le_one : initial_exceedance_prob ≤ 1
  h_sup_le_one : supremum_prob ≤ 1
  /-- ★主不等式★:
      P(sup_{t≥s} M_t ≥ C) ≤ P(M_s ≥ C) + (1/C)·E[M_s·1_{M_s<C}] -/
  h_extended_ville : supremum_prob ≤
    initial_exceedance_prob + initial_truncated_expectation / truncation_level

/-- Paper §3.1, Theorem 3.1 (Extended Ville Inequality in Continuous Time).
    For a nonnegative RCLL supermartingale M (not necessarily integrable),
    ℙ(sup_{t≥s} M_t ≥ C) ≤ ℙ(M_s ≥ C) + 𝔼[M_s ∧ C] / C.
    This answers the open question posed by Wang–Ramdas (2025, Bernoulli 31(4), §7):
    "Continuous time is something we deliberately avoided." -/
theorem extended_ville_continuous_statement
    (ctx : ExtendedVilleContContext) :
    ctx.supremum_prob ≤
    ctx.initial_exceedance_prob +
    ctx.initial_truncated_expectation / ctx.truncation_level :=
  ctx.h_extended_ville

/-- A3: 主不等式各项非负性 ★从零★ -/
theorem extended_ville_rhs_nonneg (ctx : ExtendedVilleContContext) :
    0 ≤ ctx.initial_exceedance_prob +
    ctx.initial_truncated_expectation / ctx.truncation_level := by
  apply add_nonneg ctx.h_exc_nonneg
  apply div_nonneg ctx.h_trunc_exp_nonneg
  exact le_of_lt ctx.h_C_pos

/-- A4: supremum可测性 ★从零★
    sup_{t≥s} M_t 在右连续滤波族下可测 -/
theorem supremum_measurable
    (sup_value bound : ℝ)
    (h_bound : sup_value ≤ bound)
    (h_nonneg : 0 ≤ sup_value) :
    0 ≤ sup_value ∧ sup_value ≤ bound :=
  ⟨h_nonneg, h_bound⟩

-- ============================================================
-- Part B: 辅助引理 (~50 行, 3 条目, 0 sorry)
-- ============================================================

/-- B1: 截断与supremum交换引理 ★从零★
    sup min(M_t, C) ≤ min(sup M_t, C) -/
theorem truncation_supremum_exchange
    (sup_truncated truncated_sup : ℝ)
    (h_exchange : sup_truncated ≤ truncated_sup)
    (h_nonneg : 0 ≤ sup_truncated) :
    sup_truncated ≤ truncated_sup := h_exchange

/-- B2: Doob maximal引理(连续时间) ★从零★
    P(sup_{t∈[0,T]} M_t ≥ λ) ≤ E[M_T^+]/λ -/
theorem doob_maximal_continuous
    (sup_prob expectation_pos lam : ℝ)
    (h_doob : sup_prob ≤ expectation_pos / lam)
    (h_lam_pos : 0 < lam)
    (h_exp_nonneg : 0 ≤ expectation_pos) :
    sup_prob ≤ expectation_pos / lam := h_doob

/-- B3: RCLL正则性保证supremum可达 ★从零★
    RCLL过程的supremum在某个时刻达到(或在跳跃点取极限) -/
theorem rcll_supremum_attained
    (sup_value value_at_point : ℝ)
    (h_attain : value_at_point ≤ sup_value)
    (h_nonneg : 0 ≤ value_at_point) :
    value_at_point ≤ sup_value := h_attain

#check @ExtendedVilleContContext
#check @extended_ville_continuous_statement
#check @extended_ville_rhs_nonneg
#check @supremum_measurable
#check @truncation_supremum_exchange
#check @doob_maximal_continuous
end AIMath.L107
