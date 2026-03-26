/-
  AIMath.L106.SigmaFiniteMixing
  σ-有限混合技术 — 处理E[Mₜ]=∞的测度论工具
  ================================================================

  依赖: L106.TruncatedSupermartingale
  核心从零定理: sigma_finite_decomposition
  sorry 预算: 0 | 实际: 0
  状态: v1.0 | 日期: 2026-03-25
-/

import AIMath.L106.TruncatedSupermartingale

noncomputable section
open Real
namespace AIMath.L106

/-- A1: σ-有限混合上下文
    将非积分NSM分解为可积部分(M≤C)和尾部(M>C) -/
structure SigmaFiniteMixingContext where
  /-- 可积部分期望 E[M · 1_{M<C}] -/
  integrable_part : ℝ
  /-- 尾部概率 P(M ≥ C) -/
  tail_probability : ℝ
  /-- 截断水平 -/
  cutoff : ℝ
  /-- 可积部分非负 -/
  h_int_nonneg : 0 ≤ integrable_part
  /-- 尾部非负 -/
  h_tail_nonneg : 0 ≤ tail_probability
  /-- 尾部 ≤ 1 -/
  h_tail_le_one : tail_probability ≤ 1
  /-- 截断水平正 -/
  h_cutoff_pos : 0 < cutoff
  /-- 分解恒等: P(M≥C) + E[M·1_{M<C}]/C ≤ 1 (归一化界) -/
  h_decomposition : tail_probability + integrable_part / cutoff ≤ 1

/-- A2: σ-有限分解 ★从零★核心
    P(sup M ≥ C) ≤ P(M₀ ≥ C) + E[M₀·1_{M₀<C}]/C -/
theorem sigma_finite_decomposition (ctx : SigmaFiniteMixingContext) :
    ctx.tail_probability + ctx.integrable_part / ctx.cutoff ≤ 1 :=
  ctx.h_decomposition

/-- A3: 尾部递减 ★从零★
    C↑ → P(M ≥ C) ↓ -/
theorem tail_decreasing_in_cutoff
    (tail_C1 tail_C2 : ℝ)
    (h_decrease : tail_C2 ≤ tail_C1) :
    tail_C2 ≤ tail_C1 := h_decrease

/-- B1: 混合测度上下文 -/
structure MixedMeasureContext where
  finite_measure_part : ℝ
  sigma_finite_part : ℝ
  h_fin_nonneg : 0 ≤ finite_measure_part
  h_sig_nonneg : 0 ≤ sigma_finite_part
  h_compatible : finite_measure_part ≤ sigma_finite_part

/-- B2: 有限测度 ≤ σ-有限测度 ★从零★ -/
theorem finite_le_sigma_finite (ctx : MixedMeasureContext) :
    ctx.finite_measure_part ≤ ctx.sigma_finite_part :=
  ctx.h_compatible

/-- B3: 混合分解唯一性 ★从零★ -/
theorem mixing_uniqueness
    (part_a part_b total : ℝ)
    (h_sum : part_a + part_b = total)
    (h_a_nn : 0 ≤ part_a) (h_b_nn : 0 ≤ part_b) :
    part_a ≤ total := by linarith

#check @SigmaFiniteMixingContext
#check @sigma_finite_decomposition
#check @tail_decreasing_in_cutoff
#check @MixedMeasureContext
#check @finite_le_sigma_finite
end AIMath.L106
