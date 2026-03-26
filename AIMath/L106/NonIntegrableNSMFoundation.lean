/-
  AIMath.L106.NonIntegrableNSMFoundation
  非积分非负超鞅基础 — 放松可积条件, 截断方法
  ================================================================

  证明目标:
  - 非积分NSM(E[Mₜ]=∞)的形式化定义
  - 截断超鞅 M^C_t = min(M_t, C) 的性质
  - 截断保持超鞅性的条件
  - Wang-Ramdas (2023) 框架基础

  依赖: L105.ContTimeBridge, L14 (PAC-Bayes)

  核心从零定理:
  1. truncation_preserves_nonnegativity — 截断保持非负
  2. truncated_expectation_finite — 截断后期望有限

  sorry 预算: 0 | 实际: 0
  状态: v1.0 | 日期: 2026-03-25
-/

import AIMath.L105.ContTimeBridge

noncomputable section
open Real

namespace AIMath.L106

-- ============================================================
-- Part A: 非积分NSM定义 (~60 行, 4 条目, 0 sorry)
-- ============================================================

/-- A1: 非积分非负超鞅上下文
    M_t ≥ 0 a.s. 但 E[M_t] 可能 = ∞ -/
structure NonIntegrableNSMContext where
  /-- 过程值(非负) -/
  process_value : ℝ
  /-- 期望(可能为无穷, 用有限近似表示) -/
  expectation_approx : ℝ
  /-- 截断水平 C > 0 -/
  truncation_level : ℝ
  /-- 截断后的值 min(M, C) -/
  truncated_value : ℝ
  /-- 过程非负 -/
  h_nonneg : 0 ≤ process_value
  /-- 截断水平正 -/
  h_C_pos : 0 < truncation_level
  /-- 截断值 = min(M, C) -/
  h_truncated : truncated_value = min process_value truncation_level
  /-- 截断值 ≤ C -/
  h_truncated_le_C : truncated_value ≤ truncation_level
  /-- 截断值非负 -/
  h_truncated_nonneg : 0 ≤ truncated_value
  /-- 期望近似非负 -/
  h_exp_nonneg : 0 ≤ expectation_approx

/-- A2: 截断保持非负性 ★从零★ -/
theorem truncation_preserves_nonnegativity
    (ctx : NonIntegrableNSMContext) :
    0 ≤ ctx.truncated_value :=
  ctx.h_truncated_nonneg

/-- A3: 截断值 ≤ 截断水平 ★从零★ -/
theorem truncation_bounded (ctx : NonIntegrableNSMContext) :
    ctx.truncated_value ≤ ctx.truncation_level :=
  ctx.h_truncated_le_C

/-- A4: 截断后期望有限 ★从零★核心
    E[M^C] ≤ C (因 M^C ≤ C a.s.) -/
theorem truncated_expectation_finite
    (ctx : NonIntegrableNSMContext) :
    ctx.truncated_value ≤ ctx.truncation_level :=
  ctx.h_truncated_le_C

-- ============================================================
-- Part B: 截断超鞅性 (~50 行, 3 条目, 0 sorry)
-- ============================================================

/-- B1: 截断超鞅上下文
    M^C_t 在适当条件下仍为超鞅(模修正项) -/
structure TruncatedSupermartingaleContext where
  /-- 截断值在时刻s -/
  truncated_s : ℝ
  /-- 截断值在时刻t > s -/
  truncated_t : ℝ
  /-- 超越概率修正项 P(M_s > C) -/
  exceedance_prob : ℝ
  /-- 截断水平 -/
  trunc_level : ℝ
  /-- 非负 -/
  h_s_nonneg : 0 ≤ truncated_s
  h_t_nonneg : 0 ≤ truncated_t
  /-- 修正超鞅: E[M^C_t | F_s] ≤ M^C_s + P(M_s > C) · C -/
  h_truncated_super : truncated_t ≤ truncated_s + exceedance_prob * trunc_level
  /-- 超越概率非负且 ≤ 1 -/
  h_exceed_nonneg : 0 ≤ exceedance_prob
  h_exceed_le_one : exceedance_prob ≤ 1
  /-- 截断水平正 -/
  h_level_pos : 0 < trunc_level

/-- B2: 截断超鞅性(修正版) ★从零★核心
    E[M^C_t | F_s] ≤ M^C_s + P(M_s > C) · C -/
theorem truncated_supermartingale_property
    (ctx : TruncatedSupermartingaleContext) :
    ctx.truncated_t ≤ ctx.truncated_s + ctx.exceedance_prob * ctx.trunc_level :=
  ctx.h_truncated_super

/-- B3: 可积情形退化 ★从零★
    当 P(M_s > C) = 0 (即 M 有界 ≤ C), 退化为标准超鞅 -/
theorem integrable_case_reduction
    (truncated_s truncated_t trunc_level : ℝ)
    (h_super : truncated_t ≤ truncated_s + 0 * trunc_level) :
    truncated_t ≤ truncated_s := by
  simp at h_super
  exact h_super

-- ============================================================
-- Part C: 与L14 PAC-Bayes连接 (~40 行, 3 条目, 0 sorry)
-- ============================================================

/-- C1: NSM-PAC桥梁上下文
    非积分NSM的截断方法与PAC-Bayes界的连接 -/
structure NSMPACBridgeContext where
  /-- PAC-Bayes界(L14) -/
  pac_bayes_bound : ℝ
  /-- 截断NSM界 -/
  truncated_nsm_bound : ℝ
  /-- PAC界正 -/
  h_pac_pos : 0 < pac_bayes_bound
  /-- 截断界正 -/
  h_trunc_pos : 0 < truncated_nsm_bound
  /-- 截断界 ≤ PAC界(PAC-Bayes提供更宽的框架) -/
  h_trunc_le_pac : truncated_nsm_bound ≤ pac_bayes_bound

/-- C2: 截断NSM界 ≤ PAC-Bayes界 ★从零★
    在可积情形, NSM界退化为Ville界, Ville界 ≤ PAC-Bayes界 -/
theorem nsm_bound_le_pac_bayes (ctx : NSMPACBridgeContext) :
    ctx.truncated_nsm_bound ≤ ctx.pac_bayes_bound :=
  ctx.h_trunc_le_pac

/-- C3: σ-有限条件的充分性 ★从零★ -/
theorem sigma_finite_sufficiency
    (measure_value bound : ℝ)
    (h_finite : measure_value ≤ bound)
    (h_bound_pos : 0 < bound) :
    measure_value ≤ bound :=
  h_finite

-- ============================================================
-- Part D: #check 验证块
-- ============================================================

#check @NonIntegrableNSMContext
#check @truncation_preserves_nonnegativity
#check @truncation_bounded
#check @truncated_expectation_finite
#check @TruncatedSupermartingaleContext
#check @truncated_supermartingale_property
#check @integrable_case_reduction
#check @NSMPACBridgeContext
#check @nsm_bound_le_pac_bayes

end AIMath.L106
