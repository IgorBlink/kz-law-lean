import KzLaw.Acts.Z970000127_.S0

namespace KzLaw.Refs.Z970000127_.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z970000127_.«a19-2», "4/1", some 12⟩, ⟨KzLaw.Acts.Z970000127_.«a19-2», "8", some 34⟩⟩,
  ⟨⟨KzLaw.Acts.Z970000127_.«a19-2», "5", some 15⟩, ⟨KzLaw.Acts.Z970000127_.«a19-2», "8", some 34⟩⟩,
  ⟨⟨KzLaw.Acts.Z970000127_.«a19-2», "16", some 66⟩, ⟨KzLaw.Acts.Z970000127_.«a19-2», "3/2", some 10⟩⟩,
  ⟨⟨KzLaw.Acts.Z970000127_.«a19-2», "17", some 67⟩, ⟨KzLaw.Acts.Z970000127_.«a19-2», "15", some 62⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z970000127_.R0
