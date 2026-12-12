import KzLaw.Kernel.Exceptions
import KzLaw.Acts.Z2600000258.S0
import KzLaw.Acts.Z910004800_.S0
import KzLaw.Acts.Z920003600_.S0
import KzLaw.Acts.Z940004000_.S0
import KzLaw.Acts.Z940007000_.S0

namespace KzLaw.Exceptions.E41
set_option maxHeartbeats 6000000
noncomputable def entries : List Occurrence := [
  ⟨⟨KzLaw.Acts.Z2600000258.«a28», "2", some 4⟩, 1419, 0x5e31e380801ce45c496e02ff971bb8511f92bb551a6b184a300a88740a561c44, .given, 391, 0, 0, 8, 9, 106, 108, 390⟩,
  ⟨⟨KzLaw.Acts.Z2600000258.«a36», "4", some 3⟩, 1693, 0x4b527d6b4342e9b73706e714ef8fc8985a24feee0a89a970a1c92fded1778239, .present, 496, 0, 323, 334, 335, 495, 3, 321⟩,
  ⟨⟨KzLaw.Acts.Z2600000258.«a38», "1", some 0⟩, 1713, 0xf1b2c2debfe033bd95e3a5c9ca809485cf3617e83ac227ebb6473f8e42017d1b, .excepted, 134, 0, 86, 100, 101, 133, 0, 84⟩,
  ⟨⟨KzLaw.Acts.Z2600000258.«a38», "4", some 3⟩, 1737, 0x00a75951b923da2f3d9db8161ce1458a31cf241f7c6bbdf13487b599996f9eed, .given, 385, 0, 259, 275, 276, 384, 3, 257⟩,
  ⟨⟨KzLaw.Acts.Z2600000258.«a38», "6", some 5⟩, 1743, 0xec30a2e262828a5ec1c9d7a941cfda92fe2375c61e4b04a4dbcdc755e9a201f2, .fallback, 174, 0, 110, 114, 115, 173, 3, 108⟩,
  ⟨⟨KzLaw.Acts.Z2600000258.«a38», "11", some 10⟩, 1769, 0x2e3d9ac5e994b9ec5766435a21bfd480308bf99f161c86ad820843bf262ba665, .given, 448, 0, 0, 13, 14, 239, 244, 447⟩,
  ⟨⟨KzLaw.Acts.Z2600000258.«a42», "6", some 5⟩, 1883, 0x21b650d25dd4331c6b3de987c142b6ed2ad0d1ed87906e1b954d9887d1f24479, .fallback, 383, 0, 336, 340, 341, 382, 3, 334⟩,
  ⟨⟨KzLaw.Acts.Z2600000258.«a42», "7", some 6⟩, 1891, 0x7e3043a33ce3542f1e06e51593899e6e0bf99ebf4f2fa03d35a3489cdafd2bd1, .fallback, 268, 0, 182, 186, 187, 267, 3, 180⟩,
  ⟨⟨KzLaw.Acts.Z2600000258.«a44», "5", some 4⟩, 1929, 0xfd5325f5e586079bdcd9e4a0cf81363621cb72479cd1887df30a575ae72fab17, .excepted, 190, 0, 130, 144, 145, 189, 0, 128⟩,
  ⟨⟨KzLaw.Acts.Z2600000258.«a52», "6", some 22⟩, 2339, 0xa2293457e0941ecff6f58d33743e689bade4eab354483ef9583377c3a6468f76, .given, 340, 0, 0, 13, 14, 145, 150, 339⟩,
  ⟨⟨KzLaw.Acts.Z2600000258.«a56», "1", some 0⟩, 2495, 0x24b7c4d1679574aefe8fe0b456b33ab6fc03e1ad1cd5d6c6784b7548bfe20613, .excepted, 347, 0, 251, 265, 266, 346, 0, 249⟩,
  ⟨⟨KzLaw.Acts.Z2600000258.«a57», "4", some 8⟩, 2525, 0x3c215ab28753007fc5fc71197984f7ce85ceb5c54bed384d034a6dfef347815f, .excepted, 188, 0, 87, 101, 102, 187, 3, 85⟩,
  ⟨⟨KzLaw.Acts.Z2600000258.«a58», "7", some 12⟩, 2615, 0x00f72964f11029a177be6eb8048a117d936830701b45c908918717162db19841, .given, 372, 0, 244, 255, 256, 371, 0, 242⟩,
  ⟨⟨KzLaw.Acts.Z2600000258.«a58», "17", some 24⟩, 2653, 0x0b1721c496ccbbae96ee9564022bf1fae58ef2a90718d88afdf047915e323046, .given, 262, 0, 108, 116, 117, 261, 0, 106⟩,
  ⟨⟨KzLaw.Acts.Z2600000258.«a63», "6", some 22⟩, 3051, 0xca70b4186ac04d3774dea53e18a15f891616878cca214681947dd728aa4e1d5b, .fallback, 188, 0, 99, 103, 104, 187, 3, 97⟩,
  ⟨⟨KzLaw.Acts.Z2600000258.«a68», "9", some 8⟩, 3239, 0x00466059f9ed67d9dfcd56d0f62181bce7c42710c1abd4436b1fdd5d76d5aa41, .fallback, 130, 0, 93, 97, 98, 129, 3, 91⟩,
  ⟨⟨KzLaw.Acts.Z2600000258.«a69», "18", some 97⟩, 3543, 0xe92ecd00cefd042d690a2de923d9d3775a2221631309400acdaa5f7b018a7789, .given, 223, 0, 139, 147, 148, 222, 0, 137⟩,
  ⟨⟨KzLaw.Acts.Z2600000258.«a70», "2", some 23⟩, 3643, 0x43d765cc211a54d9f6b5dea559b8c1fe9c211afb61a113754e7eeba709cf40d8, .given, 244, 0, 112, 120, 121, 243, 3, 110⟩,
  ⟨⟨KzLaw.Acts.Z2600000258.«a82», "9", some 8⟩, 3967, 0x1a845537704df261923cfdd3c361896b8ee720003fba58d032a54a4ec6be7cf4, .excepted, 215, 0, 147, 161, 162, 214, 0, 145⟩,
  ⟨⟨KzLaw.Acts.Z2600000258.«a83», "8", some 35⟩, 4075, 0x9c6d1a500932db196bb59ae181ca0a1d4510f9ea4e2ef8777957c4515b309aba, .excepted, 321, 0, 245, 259, 260, 320, 0, 243⟩,
  ⟨⟨KzLaw.Acts.Z2600000258.«a88», "3", some 6⟩, 4305, 0x2bc84af9a6f9441b1410f9d308907b0de091ca361be94908be5f5d13ea71b556, .present, 182, 0, 0, 11, 12, 69, 71, 181⟩,
  ⟨⟨KzLaw.Acts.Z2600000258.«a100», "1", some 0⟩, 4891, 0x59c170c5058bbc66c49873d2d94a0786ab5422f61ea85a2356006877b72dd5e9, .given, 590, 0, 0, 13, 14, 465, 470, 589⟩,
  ⟨⟨KzLaw.Acts.Z2600000258.«a100», "2", some 1⟩, 4899, 0xc714578c98ab22223d0ec2a6c1ff959350349c56270e4d9e2f914f6207ec7461, .given, 210, 0, 110, 114, 115, 209, 0, 108⟩,
  ⟨⟨KzLaw.Acts.Z2600000258.«a120», "2", some 1⟩, 5411, 0x77f76dbce76dc452957f5d91ac6607a0924f798fa10558c519ce5032c2815ef2, .excepted, 190, 0, 111, 125, 126, 189, 3, 109⟩,
  ⟨⟨KzLaw.Acts.Z2600000258.«a123», "5", some 16⟩, 5583, 0x606661cd1e27bb19fd713857f433aed39507ffeeb5c422f5f722c15b5ee474bb, .excepted, 277, 0, 230, 244, 245, 276, 3, 228⟩,
  ⟨⟨KzLaw.Acts.Z2600000258.«a132», "1", some 0⟩, 5773, 0x541eb9a9421514f25265fc19816ff97ee4589aa5c6db8013b5bfbebfcadc8b26, .given, 340, 0, 0, 13, 14, 259, 264, 339⟩,
  ⟨⟨KzLaw.Acts.Z910004800_.«a2», "2", some 1⟩, 43, 0x319050cef449e4fdc53e7e15d393381e58b847a7e61f2f0f49b4eef239ab24fc, .priority, 297, 0, 3, 3, 3, 3, 3, 297⟩,
  ⟨⟨KzLaw.Acts.Z910004800_.«a8», "", none⟩, 123, 0xe64bc5b0712972621a3d9ac3144b7193abc5a68829335f0b294e3700603ac082, .fallback, 139, 0, 77, 81, 82, 138, 0, 75⟩,
  ⟨⟨KzLaw.Acts.Z910004800_.«a12», "", none⟩, 177, 0x940b07e758c680b9a30a7cc567c35456b062710352c475a3227f6444931429ec, .given, 121, 0, 0, 14, 15, 75, 77, 120⟩,
  ⟨⟨KzLaw.Acts.Z910004800_.«a22», "", none⟩, 351, 0x0b70b904b1543082cb27af0ea3b49ed7a31a7109c26436a464035eceae4aa68b, .given, 252, 0, 0, 4, 5, 39, 44, 251⟩,
  ⟨⟨KzLaw.Acts.Z910004800_.«a35», "", none⟩, 507, 0x5d1d9ac24b4170794183448f07b49d0b3a79c25fcd664945776c5e1774e25379, .given, 155, 0, 42, 46, 47, 95, 0, 40⟩,
  ⟨⟨KzLaw.Acts.Z920003600_.«a21», "", none⟩, 279, 0x760460824e37ce56fa85587b63b55113baca8f9885d5a110aada5182d041534c, .given, 176, 0, 0, 4, 5, 127, 132, 175⟩,
  ⟨⟨KzLaw.Acts.Z940004000_.«a4», "1-1", some 1⟩, 124, 0xef21f03181fff33a1f78b4171c212bc2131ed39051ba285863beaa9bd6d2eac2, .differ, 486, 0, 5, 5, 5, 5, 5, 195⟩,
  ⟨⟨KzLaw.Acts.Z940004000_.«a5», "4", some 3⟩, 138, 0xb87c44b95ead2f55ff4e4e9087855314c9e027441b7a65ec88398970fc130d8c, .excepted, 239, 0, 144, 158, 159, 238, 3, 142⟩,
  ⟨⟨KzLaw.Acts.Z940004000_.«a12», "1", some 0⟩, 342, 0x8f0b9931a8f658c6dbeceda1a347589abbb03401cfaba73b85e02163864accc2, .fallback, 359, 0, 328, 332, 333, 358, 3, 326⟩,
  ⟨⟨KzLaw.Acts.Z940004000_.«a15», "", none⟩, 434, 0x0986a5ddf84b2b2dc45c2384a7ae3c1c0dd259a7b497f154e4c73eb1810995f4, .excepted, 295, 0, 247, 261, 262, 294, 0, 245⟩,
  ⟨⟨KzLaw.Acts.Z940007000_.«a2», "", none⟩, 105, 0xc7ba74860b4e59f841765380eb704f7d7ed0d81c1ea773eeafe2099943d20797, .differ, 190, 0, 0, 0, 0, 0, 0, 190⟩,
  ⟨⟨KzLaw.Acts.Z940007000_.«a5», "", none⟩, 203, 0xfb0e5bd56216a86dcb50239848a795e0863a92ebb548c2acd3a3f34188236751, .excepted, 257, 0, 187, 192, 193, 256, 0, 185⟩,
  ⟨⟨KzLaw.Acts.Z940007000_.«a8», "", none⟩, 255, 0x74886434395a3e2149756ec2c965b082bab68f6006001945e1dc3b0fda20a60a, .fallback, 347, 0, 292, 296, 297, 346, 0, 290⟩,
  ⟨⟨KzLaw.Acts.Z940007000_.«a11», "", none⟩, 329, 0xf3b18c098e0ea04a0f12d25631ed72cbc1c09b633430add9e715a424f4308c4e, .excepted, 165, 0, 76, 81, 82, 164, 0, 74⟩,
  ⟨⟨KzLaw.Acts.Z940007000_.«a18», "", none⟩, 657, 0x593b016666ad51faeb5d98a7c32a78021aecfa951e6ddd3c4be80e1b7514b029, .given, 276, 0, 175, 179, 180, 227, 229, 275⟩,
  ⟨⟨KzLaw.Acts.Z940007000_.«a18», "", none⟩, 663, 0x3701ce4561e229dd112a5d81dcfb5cc9f0cefd598e70e9256801364f77326dae, .fallback, 146, 0, 88, 92, 93, 145, 0, 86⟩,
  ⟨⟨KzLaw.Acts.Z940007000_.«a18», "", none⟩, 675, 0xebb0a1d1fe2ab73465d6c56b1812496e384fbd6c2b7930b628e0aa46266d5c58, .given, 232, 0, 193, 197, 198, 231, 0, 191⟩,
  ⟨⟨KzLaw.Acts.Z940007000_.«a18», "", none⟩, 677, 0x412dd156ec182c0b06874e89f8fb57407014e4d2c0bc1b2ffa13e71985d03d6b, .given, 215, 0, 188, 192, 193, 214, 0, 186⟩,
  ⟨⟨KzLaw.Acts.Z940007000_.«a18», "", none⟩, 679, 0x87e50edc2be1767e7f48f30c49d15bb3319c0b8e0ddcb5a707ec8c3e32309eec, .fallback, 278, 0, 183, 187, 188, 277, 0, 181⟩,
  ⟨⟨KzLaw.Acts.Z940007000_.«a22-1», "", none⟩, 737, 0x8cc16c06ed3ca67ae4e177437574519e76fb90b7448c39800573636f172c9e98, .excepted, 476, 0, 395, 409, 410, 475, 0, 393⟩]
theorem checked : entries.all Occurrence.valid = true := by decide +kernel
theorem size : entries.length = 46 := by decide +kernel
theorem count : (entries.filter (·.kind.treaty)).length = 3 := by decide +kernel
end KzLaw.Exceptions.E41
