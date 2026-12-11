-- trureturing-ref: 2fb1fc2d4fe229fabbb35f319b1498ba83014907
import Target
import D5.S3.Combinatorics.SpectralGraph.CommonAnchorSpectralAngles

open D5.S3.Combinatorics.SpectralGraph.CommonAnchorSpectralAngles

theorem wishpool_solution : wishpool_target_prop := by
  intro n _hn T hT θ _hθ_pos _hθ_pi r hr
  simpa only [michelCommonAnchorExactSupport, ExactSupport, AllowedArc] using
    (exact_spectral_angle T hT θ r (ne_of_gt hr))
