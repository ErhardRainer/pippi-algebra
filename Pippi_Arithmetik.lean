import Mathlib

/-! Pippi arithmetic: exact constant and signed power transport. -/
namespace Pippi
noncomputable section

noncomputable def rootFun (x : ℝ) : ℝ := (4 / 9 : ℝ) ^ x + (1 / 3 : ℝ) ^ x

theorem rootFun_continuous : Continuous rootFun := by
  unfold rootFun
  exact (Real.continuous_const_rpow (by norm_num : (4 / 9 : ℝ) ≠ 0)).add
    (Real.continuous_const_rpow (by norm_num : (1 / 3 : ℝ) ≠ 0))

theorem rootFun_strictAnti : StrictAnti rootFun := by
  intro x y h
  unfold rootFun
  have h₁ := Real.rpow_lt_rpow_of_exponent_gt (by norm_num : (0 : ℝ) < 4 / 9)
    (by norm_num : (4 / 9 : ℝ) < 1) h
  have h₂ := Real.rpow_lt_rpow_of_exponent_gt (by norm_num : (0 : ℝ) < 1 / 3)
    (by norm_num : (1 / 3 : ℝ) < 1) h
  linarith

theorem root_exists : ∃ x : ℝ, 0 < x ∧ x < 1 ∧ rootFun x = 1 := by
  have hm : (1 : ℝ) ∈ Set.Icc (rootFun 1) (rootFun 0) := by
    constructor <;> norm_num [rootFun, Real.rpow_one, Real.rpow_zero]
  obtain ⟨x, hx, heq⟩ := intermediate_value_Icc' (a := (0 : ℝ)) (b := 1)
    (by norm_num) rootFun_continuous.continuousOn hm
  refine ⟨x, ?_, ?_, heq⟩
  · by_contra! hn
    have h := rootFun_strictAnti.antitone hn
    rw [heq] at h
    norm_num [rootFun, Real.rpow_zero] at h
  · by_contra! hn
    have h := rootFun_strictAnti.antitone hn
    rw [heq] at h
    norm_num [rootFun, Real.rpow_one] at h

noncomputable def p : ℝ := Classical.choose root_exists

theorem p_spec : 0 < p ∧ p < 1 ∧ rootFun p = 1 := Classical.choose_spec root_exists

theorem p_pos : 0 < p := p_spec.1

theorem p_lt_one : p < 1 := p_spec.2.1

theorem p_unique (x : ℝ) (h : rootFun x = 1) : x = p :=
  rootFun_strictAnti.injective (h.trans p_spec.2.2.symm)

theorem p_equation : (4 : ℝ) ^ p + (3 : ℝ) ^ p = (9 : ℝ) ^ p := by
  have h := p_spec.2.2
  unfold rootFun at h
  rw [Real.div_rpow (by norm_num : (0 : ℝ) ≤ 4) (by norm_num : (0 : ℝ) ≤ 9)] at h
  rw [show (1 / 3 : ℝ) = 3 / 9 by norm_num,
    Real.div_rpow (by norm_num : (0 : ℝ) ≤ 3) (by norm_num : (0 : ℝ) ≤ 9)] at h
  rw [← add_div] at h
  simpa using (div_eq_iff (ne_of_gt (Real.rpow_pos_of_pos (by norm_num : (0 : ℝ) < 9) p))).mp h

noncomputable def spow (q x : ℝ) : ℝ := if 0 ≤ x then x ^ q else -((-x) ^ q)

theorem spow_nonneg (q : ℝ) {x : ℝ} (hx : 0 ≤ x) : spow q x = x ^ q := by
  simp [spow, hx]

theorem spow_neg_branch (q : ℝ) {x : ℝ} (hx : x < 0) : spow q x = -((-x) ^ q) := by
  simp [spow, not_le.mpr hx]

theorem spow_zero {q : ℝ} (hq : 0 < q) : spow q 0 = 0 := by
  simp [spow, Real.zero_rpow (ne_of_gt hq)]

theorem spow_one (x : ℝ) : spow 1 x = x := by
  by_cases hx : 0 ≤ x
  · rw [spow_nonneg 1 hx, Real.rpow_one]
  · rw [spow_neg_branch 1 (lt_of_not_ge hx), Real.rpow_one, neg_neg]

theorem spow_neg {q : ℝ} (hq : 0 < q) (x : ℝ) : spow q (-x) = -spow q x := by
  rcases lt_trichotomy x 0 with h | h | h
  · rw [spow_neg_branch q h, spow_nonneg q (by linarith : 0 ≤ -x), neg_neg]
  · subst x
    simp [spow_zero hq]
  · rw [spow_neg_branch q (by linarith : -x < 0), spow_nonneg q h.le, neg_neg]

theorem spow_comp (r q x : ℝ) : spow q (spow r x) = spow (r * q) x := by
  by_cases hx : 0 ≤ x
  · rw [spow_nonneg r hx, spow_nonneg q (Real.rpow_nonneg hx r),
      spow_nonneg (r * q) hx, Real.rpow_mul hx]
  · have hn := lt_of_not_ge hx
    have hp : (0 : ℝ) < -x := by linarith
    rw [spow_neg_branch r hn, spow_neg_branch q (neg_neg_of_pos (Real.rpow_pos_of_pos hp r)),
      neg_neg, spow_neg_branch (r * q) hn, Real.rpow_mul hp.le]

theorem spow_mul_nonneg (q : ℝ) {a b : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) :
    spow q (a * b) = spow q a * spow q b := by
  rw [spow_nonneg q (mul_nonneg ha hb), spow_nonneg q ha, spow_nonneg q hb,
    Real.mul_rpow ha hb]

theorem spow_mul {q : ℝ} (hq : 0 < q) (a b : ℝ) : spow q (a * b) = spow q a * spow q b := by
  by_cases ha : 0 ≤ a
  · by_cases hb : 0 ≤ b
    · exact spow_mul_nonneg q ha hb
    · have hb' : 0 ≤ -b := by linarith
      calc
        spow q (a * b) = spow q (-(a * -b)) := by congr 1; ring
        _ = -spow q (a * -b) := spow_neg hq _
        _ = -(spow q a * spow q (-b)) := by rw [spow_mul_nonneg q ha hb']
        _ = spow q a * spow q b := by rw [spow_neg hq]; ring
  · have ha' : 0 ≤ -a := by linarith
    by_cases hb : 0 ≤ b
    · calc
        spow q (a * b) = spow q (-(-a * b)) := by congr 1; ring
        _ = -spow q (-a * b) := spow_neg hq _
        _ = -(spow q (-a) * spow q b) := by rw [spow_mul_nonneg q ha' hb]
        _ = spow q a * spow q b := by rw [spow_neg hq]; ring
    · have hb' : 0 ≤ -b := by linarith
      calc
        spow q (a * b) = spow q (-a * -b) := by congr 1; ring
        _ = spow q (-a) * spow q (-b) := spow_mul_nonneg q ha' hb'
        _ = spow q a * spow q b := by rw [spow_neg hq, spow_neg hq]; ring

theorem spow_strictMono {q : ℝ} (hq : 0 < q) : StrictMono (spow q) := by
  intro a b hab
  by_cases ha : 0 ≤ a
  · have hb := ha.trans hab.le
    rw [spow_nonneg q ha, spow_nonneg q hb]
    exact Real.rpow_lt_rpow ha hab hq
  · have ha' := lt_of_not_ge ha
    by_cases hb : 0 ≤ b
    · rw [spow_neg_branch q ha', spow_nonneg q hb]
      have h := Real.rpow_pos_of_pos (show 0 < -a by linarith) q
      have h' := Real.rpow_nonneg hb q
      linarith
    · have hb' := lt_of_not_ge hb
      rw [spow_neg_branch q ha', spow_neg_branch q hb']
      have h := Real.rpow_lt_rpow (show 0 ≤ -b by linarith) (show -b < -a by linarith) hq
      linarith

noncomputable def T (x : ℝ) : ℝ := spow p ((2 / 3) * x)
noncomputable def U (y : ℝ) : ℝ := (3 / 2) * spow (1 / p) y

theorem U_T (x : ℝ) : U (T x) = x := by
  unfold U T
  rw [spow_comp, show p * (1 / p) = 1 by field_simp [ne_of_gt p_pos], spow_one]
  ring

theorem T_U (y : ℝ) : T (U y) = y := by
  unfold T U
  rw [show (2 / 3 : ℝ) * (3 / 2 * spow (1 / p) y) = spow (1 / p) y by ring,
    spow_comp, show (1 / p) * p = 1 by field_simp [ne_of_gt p_pos], spow_one]

theorem T_injective : Function.Injective T := fun a b h => by
  have h' := congrArg U h
  simpa only [U_T] using h'

theorem T_surjective : Function.Surjective T := fun y => ⟨U y, T_U y⟩

theorem T_strictMono : StrictMono T := by
  intro a b hab
  exact spow_strictMono p_pos (by change (2 / 3 : ℝ) * a < (2 / 3 : ℝ) * b; linarith)

theorem T_zero : T 0 = 0 := by
  unfold T
  rw [mul_zero, spow_zero p_pos]

theorem T_one : T (3 / 2) = 1 := by
  unfold T
  rw [show (2 / 3 : ℝ) * (3 / 2) = 1 by norm_num]
  simp [spow, Real.one_rpow]

theorem T_neg (a : ℝ) : T (-a) = -T a := by
  unfold T
  rw [mul_neg, spow_neg p_pos]

noncomputable def add (a b : ℝ) : ℝ := U (T a + T b)
noncomputable def sub (a b : ℝ) : ℝ := U (T a - T b)
noncomputable def mul (a b : ℝ) : ℝ := (2 / 3) * a * b
noncomputable def div (a b : ℝ) : ℝ := U (T a / T b)

scoped infixl:65 " ⊕ₚ " => add
scoped infixl:65 " ⊖ₚ " => sub
scoped infixl:70 " ⊛ₚ " => mul
scoped infixl:70 " ⊘ₚ " => div

theorem T_add (a b : ℝ) : T (a ⊕ₚ b) = T a + T b := T_U _
theorem T_sub (a b : ℝ) : T (a ⊖ₚ b) = T a - T b := T_U _
theorem T_div (a b : ℝ) : T (a ⊘ₚ b) = T a / T b := T_U _

theorem T_mul (a b : ℝ) : T (a ⊛ₚ b) = T a * T b := by
  unfold T mul
  rw [show (2 / 3 : ℝ) * ((2 / 3) * a * b) = ((2 / 3) * a) * ((2 / 3) * b) by ring]
  exact spow_mul p_pos _ _

theorem T_nonnegative {x : ℝ} (hx : 0 ≤ x) : T x = (2 / 3 : ℝ) ^ p * x ^ p := by
  unfold T
  rw [spow_nonneg p (mul_nonneg (by norm_num) hx), Real.mul_rpow (by norm_num) hx]

theorem two_mul_three : (2 : ℝ) ⊛ₚ 3 = 4 := by norm_num [mul]
theorem three_mul_three : (3 : ℝ) ⊛ₚ 3 = 6 := by norm_num [mul]

theorem four_add_three : (4 : ℝ) ⊕ₚ 3 = 9 := by
  apply T_injective
  rw [T_add, T_nonnegative (by norm_num : (0 : ℝ) ≤ 4),
    T_nonnegative (by norm_num : (0 : ℝ) ≤ 3), T_nonnegative (by norm_num : (0 : ℝ) ≤ 9),
    ← mul_add, p_equation]

/-! The field laws and its compatibility with the usual real order. -/
theorem add_comm (a b : ℝ) : a ⊕ₚ b = b ⊕ₚ a := by
  apply T_injective
  simp only [T_add]
  ring

theorem add_assoc (a b c : ℝ) : (a ⊕ₚ b) ⊕ₚ c = a ⊕ₚ (b ⊕ₚ c) := by
  apply T_injective
  simp only [T_add]
  ring

theorem add_zero (a : ℝ) : a ⊕ₚ 0 = a := by
  apply T_injective
  simp [T_add, T_zero]

theorem zero_add (a : ℝ) : 0 ⊕ₚ a = a := by rw [add_comm, add_zero]

theorem add_neg (a : ℝ) : a ⊕ₚ (-a) = 0 := by
  apply T_injective
  simp [T_add, T_neg, T_zero]

theorem mul_comm (a b : ℝ) : a ⊛ₚ b = b ⊛ₚ a := by
  apply T_injective
  simp only [T_mul]
  ring

theorem mul_assoc (a b c : ℝ) : (a ⊛ₚ b) ⊛ₚ c = a ⊛ₚ (b ⊛ₚ c) := by
  apply T_injective
  simp only [T_mul]
  ring

theorem mul_one (a : ℝ) : a ⊛ₚ (3 / 2) = a := by
  apply T_injective
  simp [T_mul, T_one]

theorem one_mul (a : ℝ) : (3 / 2) ⊛ₚ a = a := by rw [mul_comm, mul_one]

theorem mul_zero (a : ℝ) : a ⊛ₚ 0 = 0 := by norm_num [mul]

theorem zero_mul (a : ℝ) : 0 ⊛ₚ a = 0 := by rw [mul_comm, mul_zero]

theorem left_distrib (a b c : ℝ) : a ⊛ₚ (b ⊕ₚ c) = (a ⊛ₚ b) ⊕ₚ (a ⊛ₚ c) := by
  apply T_injective
  simp only [T_mul, T_add]
  ring

theorem right_distrib (a b c : ℝ) : (a ⊕ₚ b) ⊛ₚ c = (a ⊛ₚ c) ⊕ₚ (b ⊛ₚ c) := by
  apply T_injective
  simp only [T_mul, T_add]
  ring

theorem T_ne_zero {a : ℝ} (ha : a ≠ 0) : T a ≠ 0 := by
  intro h
  apply ha
  exact T_injective (h.trans T_zero.symm)

theorem mul_inv (a : ℝ) (ha : a ≠ 0) : a ⊛ₚ U ((T a)⁻¹) = 3 / 2 := by
  apply T_injective
  rw [T_mul, T_U, T_one]
  exact mul_inv_cancel₀ (T_ne_zero ha)

theorem div_eq_scaled (a b : ℝ) : a ⊘ₚ b = (3 / 2) * (a / b) := by
  by_cases hb : b = 0
  · subst b
    have hz : a ⊘ₚ 0 = 0 := by
      apply T_injective
      rw [T_div, T_zero, div_zero]
    rw [hz]
    norm_num
  · have h : ((3 / 2 : ℝ) * (a / b)) ⊛ₚ b = a := by
      unfold mul
      field_simp
    have h' := congrArg T h
    rw [T_mul] at h'
    apply T_injective
    rw [T_div]
    exact ((eq_div_iff (T_ne_zero hb)).mpr h').symm

theorem sub_eq_add_neg (a b : ℝ) : a ⊖ₚ b = a ⊕ₚ (-b) := by
  apply T_injective
  rw [T_sub, T_add, T_neg]
  ring

theorem zero_ne_one : (0 : ℝ) ≠ 3 / 2 := by norm_num

theorem add_lt_add_left (a b c : ℝ) (h : a < b) : c ⊕ₚ a < c ⊕ₚ b := by
  apply T_strictMono.lt_iff_lt.mp
  rw [T_add, T_add]
  linarith [T_strictMono h]

theorem mul_pos (a b : ℝ) (ha : 0 < a) (hb : 0 < b) : 0 < a ⊛ₚ b := by
  unfold mul
  positivity

noncomputable def coordinateEquiv : ℝ ≃ ℝ where
  toFun := T
  invFun := U
  left_inv := U_T
  right_inv := T_U

/-! Function transport: composition is preserved, independently of the function. -/
noncomputable def lift (f : ℝ → ℝ) (a : ℝ) : ℝ := U (f (T a))

theorem T_lift (f : ℝ → ℝ) (a : ℝ) : T (lift f a) = f (T a) := T_U _

theorem lift_comp (f g : ℝ → ℝ) (a : ℝ) : lift f (lift g a) = lift (f ∘ g) a := by
  apply T_injective
  simp [T_lift]

theorem lift_id (a : ℝ) : lift id a = a := by
  simp [lift, U_T]

noncomputable def pow (a : ℝ) (n : ℕ) : ℝ := U ((T a) ^ n)

theorem pow_zero (a : ℝ) : pow a 0 = 3 / 2 := by
  apply T_injective
  simp [pow, T_U, T_one]

theorem pow_succ (a : ℝ) (n : ℕ) : pow a (n+1) = pow a n ⊛ₚ a := by
  apply T_injective
  simp [pow, T_U, T_mul, _root_.pow_succ]

theorem pow_two (a : ℝ) : pow a 2 = a ⊛ₚ a := by
  apply T_injective
  simp [pow, T_U, T_mul, _root_.pow_two]

theorem three_squared : pow 3 2 = 6 := by rw [pow_two, three_mul_three]


/-! A bundled field on a fresh type, without altering the usual real field. -/
structure Number where
  val : ℝ

noncomputable def numberEquiv : Number ≃ ℝ where
  toFun x := T x.val
  invFun y := ⟨U y⟩
  left_inv x := by cases x; simp [U_T]
  right_inv y := T_U y

noncomputable instance : Field Number := numberEquiv.field

theorem field_add_val (a b : Number) : (a + b).val = a.val ⊕ₚ b.val := rfl

theorem field_mul_val (a b : Number) : (a * b).val = a.val ⊛ₚ b.val := by
  change U (T a.val * T b.val) = a.val ⊛ₚ b.val
  apply T_injective
  rw [T_U, T_mul]

noncomputable def sqrt (a : ℝ) : ℝ := lift Real.sqrt a

theorem sqrt_of_square (a : ℝ) (ha : 0 ≤ a) : sqrt (a ⊛ₚ a) = a := by
  apply T_injective
  rw [sqrt, T_lift, T_mul]
  have hT : 0 ≤ T a := by rw [← T_zero]; exact T_strictMono.monotone ha
  rw [← _root_.pow_two, Real.sqrt_sq hT]

theorem sqrt_six : sqrt 6 = 3 := by
  rw [← three_mul_three]
  exact sqrt_of_square 3 (by norm_num)

/-! Irrationality: a rational exponent makes a nonintegral rational integral. -/
theorem p_not_nat_ratio (m n : ℕ) (hm : 0 < m) (hn : 0 < n) :
    p ≠ (m : ℝ) / n := by
  intro hp
  have hnR : (n : ℝ) ≠ 0 := by exact_mod_cast (ne_of_gt hn)
  have raise (x : ℝ) (hx : 0 ≤ x) : (x ^ p) ^ n = x ^ m := by
    rw [← Real.rpow_natCast, ← Real.rpow_mul hx, hp, div_mul_cancel₀ _ hnR, Real.rpow_natCast]
  have int3 : IsIntegral ℤ ((3 : ℝ) ^ p) := by
    apply IsIntegral.of_pow hn
    rw [raise 3 (by norm_num)]
    simpa using (isIntegral_algebraMap (R := ℤ) (A := ℝ) (x := 3)).pow m
  have h3pos : 0 < (3 : ℝ) ^ p := Real.rpow_pos_of_pos (by norm_num) _
  have h9 : (9 : ℝ) ^ p = (3 : ℝ) ^ p * (3 : ℝ) ^ p := by
    rw [show (9 : ℝ) = 3 * 3 by norm_num, Real.mul_rpow (by norm_num) (by norm_num)]
  have heq : (4 / 3 : ℝ) ^ p = (3 : ℝ) ^ p - 1 := by
    rw [Real.div_rpow (by norm_num) (by norm_num)]
    apply (div_eq_iff (ne_of_gt h3pos)).2
    have h := p_equation
    rw [h9] at h
    nlinarith
  have hint : IsIntegral ℤ (((4 / 3 : ℝ) ^ p) ^ n) := by
    rw [heq]
    exact (int3.sub isIntegral_one).pow n
  rw [raise (4 / 3) (by norm_num)] at hint
  have hrat : IsIntegral ℤ ((4 / 3 : ℚ) ^ m) := by
    apply (isIntegral_algebraMap_iff (R := ℤ) (A := ℚ) (B := ℝ)).mp
    push_cast
    exact hint
  obtain ⟨z, hz⟩ := (IsIntegrallyClosed.isIntegral_iff (R := ℤ) (K := ℚ)).mp hrat
  change (z : ℚ) = (4 / 3 : ℚ) ^ m at hz
  have hd := congrArg Rat.den hz
  rw [Rat.den_pow] at hd
  have hzden : (z : ℚ).den = 1 := by simp
  have h43den : (4 / 3 : ℚ).den = 3 := by norm_num [Rat.div_def]
  rw [hzden, h43den] at hd
  have hlt : 1 < (3 : ℕ) ^ m := one_lt_pow₀ (by norm_num) (ne_of_gt hm)
  omega

theorem p_irrational : Irrational p := by
  intro ⟨q, hq⟩
  have hqpos : (0 : ℝ) < (q : ℝ) := hq ▸ p_pos
  have hn : 0 < q.num := Rat.num_pos.mpr (Rat.cast_pos.mp hqpos)
  have hm : 0 < q.num.toNat := by omega
  have hcast : ((q.num.toNat : ℕ) : ℝ) = (q.num : ℝ) := by
    exact_mod_cast Int.toNat_of_nonneg hn.le
  apply p_not_nat_ratio q.num.toNat q.den hm q.den_pos
  rw [hcast, ← Rat.cast_def, hq]

end
end Pippi


#print axioms Pippi.p_equation
#print axioms Pippi.four_add_three
#print axioms Pippi.left_distrib
#print axioms Pippi.field_mul_val
#print axioms Pippi.sqrt_six
#print axioms Pippi.p_irrational
