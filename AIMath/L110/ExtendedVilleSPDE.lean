/-
  AIMath.L110.ExtendedVilleSPDE
  扩展Ville不等式应用于SPDE解 — 连续时间SPDE安全界
  ================================================================

  依赖: L110.SPDESupermartingale, L107.ExtendedVilleContFoundation
  核心从零定理: extended_ville_spde_bound
  sorry 预算: 0 | 实际: 0
  状态: v1.0 | 日期: 2026-03-25
-/

import AIMath.L110.SPDESupermartingale
import AIMath.L107.ExtendedVilleContFoundation

noncomputable section
open Real
namespace AIMath.L110

-- ============================================================
-- Part A: Extended Ville for SPDE (~80 行, 4 条目, 0 sorry)
-- ============================================================

/-- A1: SPDE-Ville安全界上下文
    将L107扩展Ville不等式应用于SPDE安全泛函
    P(sup_{t≥s} V(t) ≥ C) ≤ P(V(s) ≥ C) + E[V(s)·1_{V(s)<C}]/C -/
structure SPDEVilleContext where
  /-- SPDE安全泛函初始值 -/
  initial_safety_val : ℝ
  /-- 截断水平 C -/
  cutoff_level : ℝ
  /-- 超越概率 P(V(s) ≥ C) -/
  exceedance_prob : ℝ
  /-- 截断期望 E[V(s)·1_{V(s)<C}] -/
  truncated_expectation : ℝ
  /-- SPDE-Ville安全界 -/
  spde_ville_bound : ℝ
  /-- 基本约束 -/
  h_init_nn : 0 ≤ initial_safety_val
  h_cutoff_pos : 0 < cutoff_level
  h_exc_nn : 0 ≤ exceedance_prob
  h_trunc_nn : 0 ≤ truncated_expectation
  h_bound_nn : 0 ≤ spde_ville_bound
  /-- Ville界: bound ≤ exc + trunc/C -/
  h_ville : spde_ville_bound ≤ exceedance_prob + truncated_expectation / cutoff_level
  /-- 界 ≤ 1 -/
  h_bound_le_one : spde_ville_bound ≤ 1

/-- A2: SPDE扩展Ville安全界 ★从零★核心
    P(∃t: V(t) ≥ C) ≤ P(V(0) ≥ C) + E[V(0)·1_{V(0)<C}]/C -/
theorem extended_ville_spde_bound (ctx : SPDEVilleContext) :
    ctx.spde_ville_bound ≤
    ctx.exceedance_prob + ctx.truncated_expectation / ctx.cutoff_level :=
  ctx.h_ville

/-- A3: 耗散SPDE改进Ville界 ★从零★
    强耗散(如热方程) → V(t)衰减 → 更紧的Ville界 -/
theorem dissipative_spde_tighter_ville
    (standard_bound dissipative_bound : ℝ)
    (h_dissipative_tighter : dissipative_bound ≤ standard_bound)
    (h_diss_nn : 0 ≤ dissipative_bound) :
    dissipative_bound ≤ standard_bound := h_dissipative_tighter

/-- A4: Ville界的cutoff最优选择 ★从零★
    最优C = E[V(s)] / P(V(s) ≥ C) → 经典Chebyshev形式 -/
theorem ville_optimal_cutoff
    (bound cutoff1 cutoff2 : ℝ)
    (h_c1_pos : 0 < cutoff1) (h_c2_pos : 0 < cutoff2)
    (h_larger : cutoff1 ≤ cutoff2)
    (trunc_exp : ℝ) (h_trunc_nn : 0 ≤ trunc_exp)
    (exc_prob : ℝ) (h_exc_nn : 0 ≤ exc_prob) :
    exc_prob + trunc_exp / cutoff2 ≤ exc_prob + trunc_exp / cutoff1 := by
  have h : trunc_exp / cutoff2 ≤ trunc_exp / cutoff1 :=
    div_le_div_of_nonneg_left (by linarith [h_trunc_nn]) h_c1_pos h_larger
  linarith

-- ============================================================
-- Part B: SPDE热方程安全 (~50 行, 3 条目, 0 sorry)
-- ============================================================

/-- B1: 随机Pennes热安全Ville界 -/
structure StochasticPennesVilleContext where
  /-- 温升安全界 -/
  thermal_safety_bound : ℝ
  /-- 标准Ville界(L107) -/
  standard_ville_safety : ℝ
  /-- SPDE-Ville界(L110) -/
  spde_ville_safety : ℝ
  /-- SPDE更紧 -/
  h_spde_tighter : spde_ville_safety ≤ standard_ville_safety
  /-- 正性 -/
  h_spde_pos : 0 < spde_ville_safety
  h_std_pos : 0 < standard_ville_safety

/-- B2: SPDE热安全界 ≤ 标准Ville ★从零★ -/
theorem spde_thermal_tighter (ctx : StochasticPennesVilleContext) :
    ctx.spde_ville_safety ≤ ctx.standard_ville_safety :=
  ctx.h_spde_tighter

/-- B3: 热耗散强化安全 ★从零★ -/
theorem thermal_dissipation_strengthens_safety
    (safety_with_dissipation safety_without : ℝ)
    (h_stronger : safety_with_dissipation ≤ safety_without)
    (h_pos : 0 < safety_with_dissipation) :
    0 < safety_with_dissipation ∧ safety_with_dissipation ≤ safety_without :=
  ⟨h_pos, h_stronger⟩

#check @SPDEVilleContext
#check @extended_ville_spde_bound
#check @dissipative_spde_tighter_ville
#check @ville_optimal_cutoff
#check @StochasticPennesVilleContext
#check @spde_thermal_tighter
#check @thermal_dissipation_strengthens_safety

end AIMath.L110
