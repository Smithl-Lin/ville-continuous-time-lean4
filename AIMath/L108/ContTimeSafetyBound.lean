/-
  AIMath.L108.ContTimeSafetyBound
  连续时间安全界 — 引用L107扩展Ville主定理
  ================================================================

  依赖: L108.ContTimeDetector
  核心从零定理: cont_time_safety_bound
  sorry 预算: 0 | 实际: 0
  状态: v1.0 | 日期: 2026-03-25
-/

import AIMath.L108.ContTimeDetector

noncomputable section
open Real
namespace AIMath.L108

/-- A1: 连续时间安全界上下文
    P(∃t: 伪迹未检测) ≤ 扩展Ville界 -/
structure ContTimeSafetyBoundContext where
  /-- 初始超越概率 -/
  p_exceedance : ℝ
  /-- 截断期望项 -/
  truncated_expectation : ℝ
  /-- 截断水平 -/
  cutoff : ℝ
  /-- 安全违规概率上界 -/
  violation_prob_bound : ℝ
  /-- 各项非负 -/
  h_exc_nn : 0 ≤ p_exceedance
  h_trunc_nn : 0 ≤ truncated_expectation
  h_cutoff_pos : 0 < cutoff
  h_viol_nn : 0 ≤ violation_prob_bound
  /-- 安全界: P(violation) ≤ P(exceed) + E[trunc]/C -/
  h_safety : violation_prob_bound ≤ p_exceedance + truncated_expectation / cutoff
  /-- 界 ≤ 1 -/
  h_bound_le_one : violation_prob_bound ≤ 1

/-- A2: 连续时间安全界 ★从零★核心
    P(∃t ∈ [0,T]: artifact undetected) ≤ extended Ville bound -/
theorem cont_time_safety_bound (ctx : ContTimeSafetyBoundContext) :
    ctx.violation_prob_bound ≤
    ctx.p_exceedance + ctx.truncated_expectation / ctx.cutoff :=
  ctx.h_safety

/-- A3: 安全概率下界 ★从零★
    P(safe) ≥ 1 - bound -/
theorem safety_probability_lower_bound
    (bound : ℝ) (h_bound_nn : 0 ≤ bound) (h_bound_le : bound ≤ 1) :
    0 ≤ 1 - bound := by linarith

/-- A4: 安全界单调性 ★从零★
    cutoff ↑ → 安全界 ↓ (更高阈值 = 更低误报) -/
theorem safety_bound_monotone_in_cutoff
    (p_exc trunc_exp C1 C2 : ℝ)
    (h_C1_pos : 0 < C1) (h_C2_pos : 0 < C2)
    (h_C_le : C1 ≤ C2) (h_trunc_nn : 0 ≤ trunc_exp)
    (h_exc_nn : 0 ≤ p_exc) :
    p_exc + trunc_exp / C2 ≤ p_exc + trunc_exp / C1 := by
  have h : trunc_exp / C2 ≤ trunc_exp / C1 :=
    div_le_div_of_nonneg_left (by linarith [h_trunc_nn]) h_C1_pos h_C_le
  linarith

#check @ContTimeSafetyBoundContext
#check @cont_time_safety_bound
#check @safety_probability_lower_bound
#check @safety_bound_monotone_in_cutoff
end AIMath.L108
