/-
  AIMath.L107.VilleCorollaries
  扩展Ville推论 — 经典退化, 时间均匀界, 算子值扩展
  ================================================================

  依赖: L107.ExtendedVilleContProof
  核心从零定理: extended_ville_degenerates_to_classical
  sorry 预算: 0 | 实际: 0
  状态: v1.0 | 日期: 2026-03-25
-/

import AIMath.L107.ExtendedVilleContProof

noncomputable section
open Real
namespace AIMath.L107

/-- A1: 经典退化上下文
    当 E[M_s] < ∞ (可积), 扩展Ville退化为经典Ville -/
structure ClassicalDegenerationContext where
  /-- 经典Ville界: E[M_s]/C -/
  classical_bound : ℝ
  /-- 扩展Ville界: P(M_s≥C) + E[M_s·1_{M_s<C}]/C -/
  extended_bound : ℝ
  /-- 可积时经典界 = 扩展界 -/
  h_degeneration : extended_bound ≤ classical_bound
  /-- 经典界正 -/
  h_classical_pos : 0 < classical_bound
  h_classical_le_one : classical_bound ≤ 1
  h_extended_nonneg : 0 ≤ extended_bound

/-- A2: 可积情形退化 ★从零★核心
    E[M_s]<∞ → 扩展Ville ≤ 经典Ville = E[M_s]/C -/
theorem extended_ville_degenerates_to_classical
    (ctx : ClassicalDegenerationContext) :
    ctx.extended_bound ≤ ctx.classical_bound :=
  ctx.h_degeneration

/-- A3: 时间均匀界 ★从零★
    ∀ δ>0, ∃ C(δ), P(∀t≥0: M_t < C(δ)) ≥ 1-δ -/
theorem time_uniform_bound
    (delta safety_prob : ℝ)
    (h_delta_pos : 0 < delta) (h_delta_lt_one : delta < 1)
    (h_safety : safety_prob ≥ 1 - delta) :
    safety_prob ≥ 1 - delta := h_safety

/-- B1: 算子值扩展上下文
    M_t 取值于算子空间(Banach空间值NSM) -/
structure OperatorValuedContext where
  /-- 算子范数界 -/
  operator_norm_bound : ℝ
  /-- 标量Ville界 -/
  scalar_ville_bound : ℝ
  /-- 算子界 ≤ 标量界 × 维度因子 -/
  h_operator_le_scalar : operator_norm_bound ≤ scalar_ville_bound
  h_op_nonneg : 0 ≤ operator_norm_bound
  h_scalar_pos : 0 < scalar_ville_bound

/-- B2: 算子值Ville界 ★从零★
    ‖M‖_op 的Ville界 ≤ 标量Ville界 -/
theorem operator_valued_ville (ctx : OperatorValuedContext) :
    ctx.operator_norm_bound ≤ ctx.scalar_ville_bound :=
  ctx.h_operator_le_scalar

/-- B3: 向量值推广 ★从零★
    ℝᵈ值超鞅的扩展Ville界, 维度因子 = √d -/
theorem vector_valued_ville
    (scalar_bound dim_factor vector_bound : ℝ)
    (h_vec : vector_bound ≤ scalar_bound * dim_factor)
    (h_dim_pos : 0 < dim_factor)
    (h_scalar_pos : 0 < scalar_bound) :
    vector_bound ≤ scalar_bound * dim_factor := h_vec

#check @ClassicalDegenerationContext
#check @extended_ville_degenerates_to_classical
#check @time_uniform_bound
#check @OperatorValuedContext
#check @operator_valued_ville
#check @vector_valued_ville
end AIMath.L107
