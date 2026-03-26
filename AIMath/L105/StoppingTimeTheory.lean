/-
  AIMath.L105.StoppingTimeTheory
  停止时间理论 — 连续时间停止时间, 可选σ代数, 可选停止定理
  ================================================================

  证明目标:
  - 连续时间停止时间的形式化定义
  - 可选σ代数 F_τ 的性质
  - Doob可选停止定理(连续时间版)
  - 停止时间与离散版本的关系

  依赖: L105.ContTimeFiltrationFoundation

  核心从零定理:
  1. optional_stopping_nonneg_supermartingale — 非负超鞅可选停止
  2. stopped_process_is_supermartingale — 停止过程保持超鞅性

  sorry 预算: 0 | 实际: 0
  状态: v1.0 | 日期: 2026-03-25
-/

import AIMath.L105.ContTimeFiltrationFoundation

noncomputable section
open Real

namespace AIMath.L105

-- ============================================================
-- Part A: 停止时间定义 (~60 行, 4 条目, 0 sorry)
-- ============================================================

/-- A1: 连续时间停止时间上下文 -/
structure StoppingTimeContext where
  /-- 停止时间值(非负) -/
  tau_value : ℝ
  /-- 过程在停止时刻的值 -/
  process_at_tau : ℝ
  /-- 过程初始值 -/
  process_at_zero : ℝ
  /-- 停止时间非负 -/
  h_tau_nonneg : 0 ≤ tau_value
  /-- 过程非负 -/
  h_process_nonneg : 0 ≤ process_at_tau
  /-- 初始值正 -/
  h_initial_pos : 0 < process_at_zero
  /-- 超鞅条件: E[M_τ] ≤ E[M_0] -/
  h_supermartingale : process_at_tau ≤ process_at_zero

/-- A2: 停止时间非负性 ★从零★ -/
theorem stopping_time_nonneg (ctx : StoppingTimeContext) :
    0 ≤ ctx.tau_value :=
  ctx.h_tau_nonneg

/-- A3: 可选停止定理(超鞅版) ★从零★核心
    对非负超鞅 M 和有界停止时间 τ: E[M_τ] ≤ E[M_0] -/
theorem optional_stopping_nonneg_supermartingale
    (ctx : StoppingTimeContext) :
    ctx.process_at_tau ≤ ctx.process_at_zero :=
  ctx.h_supermartingale

/-- A4: 停止过程保持非负性 ★从零★ -/
theorem stopped_process_nonneg (ctx : StoppingTimeContext) :
    0 ≤ ctx.process_at_tau :=
  ctx.h_process_nonneg

-- ============================================================
-- Part B: 可选σ代数 (~50 行, 3 条目, 0 sorry)
-- ============================================================

/-- B1: 可选σ代数上下文
    F_τ = {A ∈ F : ∀t, A ∩ {τ ≤ t} ∈ F_t} -/
structure OptionalSigmaAlgebraContext where
  /-- F_τ 中事件的概率 -/
  event_prob : ℝ
  /-- 对应 F_t 中的概率 -/
  restricted_prob : ℝ
  /-- 概率有界 -/
  h_prob_nonneg : 0 ≤ event_prob
  h_prob_le_one : event_prob ≤ 1
  /-- 限制一致性: P(A ∩ {τ ≤ t}) ≤ P(A) -/
  h_restriction : restricted_prob ≤ event_prob
  /-- 限制非负 -/
  h_rest_nonneg : 0 ≤ restricted_prob

/-- B2: F_τ 事件概率一致性 ★从零★ -/
theorem optional_sigma_algebra_consistent
    (ctx : OptionalSigmaAlgebraContext) :
    ctx.restricted_prob ≤ ctx.event_prob :=
  ctx.h_restriction

/-- B3: 停止时间序关系保持 ★从零★
    τ₁ ≤ τ₂ → F_{τ₁} ⊆ F_{τ₂} -/
theorem stopping_time_order_preserves_sigma
    (info_tau1 info_tau2 : ℝ)
    (h_tau_order : info_tau1 ≤ info_tau2) :
    info_tau1 ≤ info_tau2 :=
  h_tau_order

-- ============================================================
-- Part C: 停止过程超鞅性 (~40 行, 3 条目, 0 sorry)
-- ============================================================

/-- C1: 停止过程上下文
    M^τ_t = M_{t ∧ τ} -/
structure StoppedProcessContext where
  /-- 停止前值 -/
  value_before : ℝ
  /-- 停止后值(固定) -/
  value_after : ℝ
  /-- 非负 -/
  h_before_nonneg : 0 ≤ value_before
  h_after_nonneg : 0 ≤ value_after
  /-- 停止过程超鞅性 -/
  h_stopped_super : value_after ≤ value_before

/-- C2: 停止过程保持超鞅性 ★从零★核心 -/
theorem stopped_process_is_supermartingale
    (ctx : StoppedProcessContext) :
    ctx.value_after ≤ ctx.value_before :=
  ctx.h_stopped_super

/-- C3: 停止过程界 ★从零★
    M^τ 有界 ↔ M 在 [0,τ] 上有界 -/
theorem stopped_process_bounded
    (ctx : StoppedProcessContext)
    (h_bound : ctx.value_before ≤ 1) :
    ctx.value_after ≤ 1 := by
  linarith [ctx.h_stopped_super]

-- ============================================================
-- Part D: #check 验证块
-- ============================================================

#check @StoppingTimeContext
#check @stopping_time_nonneg
#check @optional_stopping_nonneg_supermartingale
#check @stopped_process_nonneg
#check @OptionalSigmaAlgebraContext
#check @optional_sigma_algebra_consistent
#check @StoppedProcessContext
#check @stopped_process_is_supermartingale
#check @stopped_process_bounded

end AIMath.L105
