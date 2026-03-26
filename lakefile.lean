import Lake
open Lake DSL

package «ville-continuous-time» where
  name := "ville-continuous-time"

require mathlib from git
  "https://github.com/leanprover-community/mathlib4" @
  "77a266ed388467be4dc31006eeffdc5107200b00"

@[default_target]
lean_lib «AIMath» where
  roots := #[`AIMath.L105, `AIMath.L106, `AIMath.L107, `AIMath.L108,
             `AIMath.L109, `AIMath.L110, `AIMath.L111, `AIMath.L112]
