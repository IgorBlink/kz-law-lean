import KzLaw.Kernel.Exceptions
import KzLaw.Acts.Z070000310_.S0
import KzLaw.Acts.Z070000319_.S0
import KzLaw.Acts.Z080000061_.S0
import KzLaw.Acts.Z080000067_.S0
import KzLaw.Acts.Z080000070_.S0
import KzLaw.Acts.Z090000155_.S0
import KzLaw.Acts.Z090000165_.S0
import KzLaw.Acts.Z090000191_.S0
import KzLaw.Acts.Z090000216_.S0
import KzLaw.Acts.Z090000223_.S0
import KzLaw.Acts.Z1000000351.S0
import KzLaw.Acts.Z100000257_.S0
import KzLaw.Acts.Z100000261_.S0

namespace KzLaw.Exceptions.E32
set_option maxHeartbeats 6000000
noncomputable def entries : List Occurrence := [
  ⟨⟨KzLaw.Acts.Z070000310_.«a22», "6-1", some 8⟩, 637, 0xc57d1dc65eb227c358e638ad07ed8669010f4c6c28b3aa859c317ae59ab58895, .given, 259, 0, 5, 18, 19, 189, 194, 258⟩,
  ⟨⟨KzLaw.Acts.Z070000310_.«a22», "8", some 10⟩, 643, 0xcecf002861aee9bb190cb6d8da4f1b5e703890429eafca86e10e6183af039a61, .fallback, 423, 0, 156, 160, 161, 223, 3, 154⟩,
  ⟨⟨KzLaw.Acts.Z070000310_.«a23», "1-2", some 2⟩, 659, 0x601ae8078063610d6b7379c0a7c1f7c0c2fd1fc86760631268dd041a44251ae6, .excepted, 283, 0, 209, 223, 224, 282, 5, 207⟩,
  ⟨⟨KzLaw.Acts.Z070000310_.«a27», "4", some 12⟩, 767, 0x00d2aaca867ceab2f50a19f37c2a11ce430fa4eae1fd9f47d66c324465c1cfae, .given, 333, 0, 292, 296, 297, 332, 3, 290⟩,
  ⟨⟨KzLaw.Acts.Z070000310_.«a29», "2", some 3⟩, 797, 0xa311a76770b6e1b660bad6c2ec15285a531c885dd09c120933f0491b8ce46f23, .excepted, 244, 0, 185, 190, 191, 243, 0, 183⟩,
  ⟨⟨KzLaw.Acts.Z070000310_.«a34», "1", some 0⟩, 903, 0x9a8506c53a735b0781c91eb69b5e4d7ca57682d8f174cd0da26ae0a103a93760, .excepted, 200, 0, 161, 175, 176, 199, 3, 159⟩,
  ⟨⟨KzLaw.Acts.Z070000310_.«a36», "1", some 0⟩, 921, 0x41e2e7afd3e2e612b232698f6cf4ce781a163faa23984dff17653a1103f87d0b, .given, 143, 0, 0, 4, 5, 80, 82, 142⟩,
  ⟨⟨KzLaw.Acts.Z070000310_.«a38», "1", some 0⟩, 943, 0x9c599d5b85b0818e93743ab3ad7d36eef325b5c21aef8e062ce1edf2efd6a055, .given, 493, 0, 193, 197, 198, 367, 3, 191⟩,
  ⟨⟨KzLaw.Acts.Z070000310_.«a41», "4", some 3⟩, 989, 0x3bf8899218637bbe82a55f58f80faa892f611d1a433818df6644039d52071ac2, .given, 190, 0, 0, 4, 5, 134, 136, 189⟩,
  ⟨⟨KzLaw.Acts.Z070000310_.«a49», "3", some 6⟩, 1121, 0x0bb49ee5711d4d05b27b83da0f665dcdf576fe37693955cf568655a4aa8e4e0b, .given, 400, 0, 351, 355, 356, 399, 312, 349⟩,
  ⟨⟨KzLaw.Acts.Z070000319_.«a2», "2", some 1⟩, 373, 0x319050cef449e4fdc53e7e15d393381e58b847a7e61f2f0f49b4eef239ab24fc, .priority, 297, 0, 3, 3, 3, 3, 3, 297⟩,
  ⟨⟨KzLaw.Acts.Z070000319_.«a14», "1", some 0⟩, 1519, 0xc123b916a6feb949bdc72b3611b68d1778cd1528cf2e5b9d614de8af0e8b15bd, .excepted, 274, 0, 198, 212, 213, 273, 0, 196⟩,
  ⟨⟨KzLaw.Acts.Z070000319_.«a37-2», "3", some 2⟩, 2099, 0x0c693c1e78cb855f09bbc8c147d117a3217d5a066604144948314ee896c81aa7, .excepted, 332, 0, 265, 279, 280, 331, 3, 263⟩,
  ⟨⟨KzLaw.Acts.Z070000319_.«a40», "3", some 6⟩, 2197, 0x8a2eedcd3fd374179dbcf1dedaf610d16d2c9ed9430ab5264dfb073ba5db8710, .fallback, 347, 0, 290, 294, 295, 346, 3, 288⟩,
  ⟨⟨KzLaw.Acts.Z070000319_.«a47», "10-1", some 28⟩, 2723, 0xafb1d1b34b0a9777c8b663d1ac648c343306c17d2ed62c52bd10e0c86a8d11cb, .excepted, 255, 0, 167, 181, 182, 254, 6, 165⟩,
  ⟨⟨KzLaw.Acts.Z070000319_.«a51», "4", some 32⟩, 3019, 0x604cca94389ea359aff27fd438a7f59fd621502a7f8e5f5102b09236d384250f, .excepted, 299, 0, 229, 243, 244, 298, 3, 227⟩,
  ⟨⟨KzLaw.Acts.Z080000061_.«a2», "2", some 1⟩, 116, 0x1d1e657e8d2a42a5aa18a4787ad9245b80cd24d122ad0f03fad856f4ced0cd67, .differ, 193, 0, 3, 3, 3, 3, 3, 193⟩,
  ⟨⟨KzLaw.Acts.Z080000061_.«a10», "3", some 2⟩, 356, 0xebf2c4f6803b00d8939b1a478f490e6d43bfb972830f99e1f1e1e39e9d855934, .given, 364, 0, 286, 294, 295, 363, 3, 284⟩,
  ⟨⟨KzLaw.Acts.Z080000061_.«a15», "1", some 0⟩, 436, 0x449a32b4d46713bfab4c32d9cca5d413c2dc04ac6c93f0f4d14b58dceae6f9fa, .excepted, 108, 0, 70, 84, 85, 107, 0, 68⟩,
  ⟨⟨KzLaw.Acts.Z080000061_.«a22», "5", some 10⟩, 650, 0xde5c304ee5c81ff1a74c255efa14690b33720b93129101f2c4c5b87d4106de4d, .given, 214, 0, 167, 171, 172, 213, 0, 165⟩,
  ⟨⟨KzLaw.Acts.Z080000061_.«a25», "1", some 0⟩, 724, 0x8b73a570cb109099304a6f3697c3af4426b2620b9480dca2546d33e028642be4, .given, 359, 0, 0, 8, 9, 64, 66, 358⟩,
  ⟨⟨KzLaw.Acts.Z080000061_.«a26», "4", some 11⟩, 794, 0x15a6636d51660b6a6d84caeb900fca03402b21e5d820363482d95a23cf1a0c07, .given, 242, 0, 0, 4, 5, 102, 107, 241⟩,
  ⟨⟨KzLaw.Acts.Z080000067_.«a1», "2", some 1⟩, 30, 0xde0c0fae3544fb40c471046ff3c8f01ff84ed9761fce707c7fb65822129fe76a, .differ, 190, 0, 3, 3, 3, 3, 3, 190⟩,
  ⟨⟨KzLaw.Acts.Z080000067_.«a5-1», "3", some 2⟩, 314, 0xf0a0f1b670b0ff6d4e34b7d789f97426cae83a45d5e7a86bd735e8a3c5073690, .given, 267, 0, 3, 11, 12, 74, 76, 266⟩,
  ⟨⟨KzLaw.Acts.Z080000067_.«a7», "3", some 5⟩, 352, 0x3ff78cb0f9e37d6888f0b61dfec741f60a10401d14853b741b448fd966118466, .given, 260, 0, 3, 11, 12, 100, 102, 259⟩,
  ⟨⟨KzLaw.Acts.Z080000067_.«a7-2», "1", some 0⟩, 376, 0x5100ae47415bde1b7ef02caf938b0ed9d284006f4a30ec673ea25008621d6ec5, .given, 940, 0, 662, 676, 677, 868, 870, 939⟩,
  ⟨⟨KzLaw.Acts.Z080000067_.«a7-3», "1", some 0⟩, 408, 0xd01da8f325236bba43c37b90d5e07303c1e5f0b8547e1ded5a1901a785c1bc84, .given, 960, 0, 678, 692, 693, 888, 890, 959⟩,
  ⟨⟨KzLaw.Acts.Z080000067_.«a7-3», "6", some 9⟩, 440, 0x7b0e57d219985a4c31477acee341da84a42f9f49672702f332a55a7a680e0ab0, .given, 948, 0, 846, 857, 858, 947, 3, 844⟩,
  ⟨⟨KzLaw.Acts.Z080000067_.«a10», "2", some 1⟩, 496, 0x9275c54c17476bab9703132498c29a6b6d0b4fe1bb0981cf4dbcd8abc7421b4c, .fallback, 319, 0, 198, 202, 203, 242, 3, 196⟩,
  ⟨⟨KzLaw.Acts.Z080000067_.«a10», "3", some 2⟩, 498, 0x9bcd4f66ab135b8d9405e4ac236f6f3f924bf84ac3ea9a68df42bf5528b23a81, .fallback, 278, 0, 223, 227, 228, 277, 3, 221⟩,
  ⟨⟨KzLaw.Acts.Z080000067_.«a10», "9", some 14⟩, 528, 0x06933bf5d1c9aa0dfff51a430981c6c70dd1711a2f000be9cf99cc9e1cfc4b04, .given, 236, 0, 104, 108, 109, 235, 3, 102⟩,
  ⟨⟨KzLaw.Acts.Z080000067_.«a10-2», "7", some 16⟩, 606, 0x7d214808e392d902b9fb96532ada490c5a7d0e72a9c2aeb5158c9469117275f6, .given, 430, 0, 3, 7, 8, 224, 226, 429⟩,
  ⟨⟨KzLaw.Acts.Z080000067_.«a13», "1", some 0⟩, 710, 0xd1350d572f7bc48f980cf4e457b42f9bc3decea9be7841ad7123994d4f4f36f6, .fallback, 311, 0, 266, 270, 271, 310, 3, 264⟩,
  ⟨⟨KzLaw.Acts.Z080000067_.«a13», "1", some 0⟩, 714, 0xe46af32e6060b95da6c9ecd2e63fe14908485ed3347f4c0b6e85499ef60d38d6, .given, 431, 0, 0, 14, 15, 119, 124, 430⟩,
  ⟨⟨KzLaw.Acts.Z080000067_.«a13», "2", some 1⟩, 752, 0xf95fb093fc6d674f34c656d9ef431af1beb34338984e69cc4a05d88e60b0c7b9, .fallback, 127, 0, 82, 86, 87, 126, 0, 80⟩,
  ⟨⟨KzLaw.Acts.Z080000070_.«a2», "2", some 1⟩, 45, 0xfa6eb5cde92f581c9ede88259fcba28d7b575fab280f1cada5256db572bdbfc1, .differ, 197, 0, 3, 3, 3, 3, 3, 197⟩,
  ⟨⟨KzLaw.Acts.Z080000070_.«a9», "5", some 9⟩, 175, 0x14b338232b3f41410cc57d2ed50498398de65bd408e87f93133476313d193963, .given, 122, 0, 33, 37, 38, 121, 3, 31⟩,
  ⟨⟨KzLaw.Acts.Z080000070_.«a9», "6", some 10⟩, 177, 0x0557e1906b0423818c764b346d2ebac77074c228817754be6d9944ab9a5390cb, .given, 112, 0, 38, 42, 43, 111, 3, 36⟩,
  ⟨⟨KzLaw.Acts.Z080000070_.«a10», "5", some 10⟩, 211, 0xd436fbbd004604ca2e28e69fe2adee8b2f02477db69295b8c57e9ed356c3fa2d, .given, 116, 0, 32, 36, 37, 115, 3, 30⟩,
  ⟨⟨KzLaw.Acts.Z090000155_.«a2», "2", some 1⟩, 121, 0x1d1e657e8d2a42a5aa18a4787ad9245b80cd24d122ad0f03fad856f4ced0cd67, .differ, 193, 0, 3, 3, 3, 3, 3, 193⟩,
  ⟨⟨KzLaw.Acts.Z090000155_.«a20», "2", some 1⟩, 763, 0x527c8e7b7856c3fd6101ca7f9d391f272d454312d191b235aef671fd544b3468, .given, 251, 0, 123, 127, 128, 198, 200, 250⟩,
  ⟨⟨KzLaw.Acts.Z090000155_.«a24», "1", some 0⟩, 817, 0xdf34ebfdf14aeafe5c83f8f316af6ed1e2519acf1804fcbfe31d2ba40a4bd84c, .excepted, 159, 0, 89, 103, 104, 158, 3, 87⟩,
  ⟨⟨KzLaw.Acts.Z090000165_.«a2», "4", some 7⟩, 135, 0x5fb8c54d21025f833558329a8facadabb066c51bfdb4a404e80b54088c02141c, .differ, 193, 0, 3, 3, 3, 3, 3, 193⟩,
  ⟨⟨KzLaw.Acts.Z090000165_.«a9», "2", some 4⟩, 443, 0xaef563b1ed21ece618ea18a160e2bf18a8ac0ed6b042078ac8a685dbda5a6205, .excepted, 247, 0, 171, 185, 186, 246, 0, 169⟩,
  ⟨⟨KzLaw.Acts.Z090000191_.«a2», "2", some 1⟩, 137, 0x319050cef449e4fdc53e7e15d393381e58b847a7e61f2f0f49b4eef239ab24fc, .priority, 297, 0, 3, 3, 3, 3, 3, 297⟩,
  ⟨⟨KzLaw.Acts.Z090000191_.«a11», "3-1", some 3⟩, 749, 0x551dcac4a4a403654ff466c6259801cd2688d1a6a647b35fb9b4b0b7e38723c7, .given, 307, 0, 233, 237, 238, 306, 5, 231⟩,
  ⟨⟨KzLaw.Acts.Z090000191_.«a12-3», "", none⟩, 1077, 0x32af266a0ce0ca85fe1a706487327476031cfabe0a45e39127ffbfa02b2edd56, .excepted, 155, 0, 71, 85, 86, 154, 0, 69⟩,
  ⟨⟨KzLaw.Acts.Z090000191_.«a13», "3", some 5⟩, 1123, 0xc637cbc28a9bce9860ff3b353f22d9d4817e01a50004e05c88309ee9a656933e, .given, 161, 0, 0, 4, 5, 71, 73, 160⟩,
  ⟨⟨KzLaw.Acts.Z090000191_.«a19-4», "13", some 22⟩, 1509, 0x060b240875a71629613dae559e599411cc8d9c0aa49d32e798f189f2ea63eb36, .given, 401, 0, 286, 290, 291, 400, 4, 284⟩,
  ⟨⟨KzLaw.Acts.Z090000216_.«a3», "2", some 1⟩, 67, 0xbfe79dad993bcbb7f7a52df5ff8982424772b3de6a0c93a2c3109b65760d854e, .differ, 195, 0, 3, 3, 3, 3, 3, 195⟩,
  ⟨⟨KzLaw.Acts.Z090000216_.«a11», "1", some 0⟩, 325, 0x230ffbe74ca4c110f6afd9b96f2cdcfaf83424068d165b3e7b195f1e2e9ae1c7, .given, 149, 0, 0, 16, 17, 71, 73, 148⟩,
  ⟨⟨KzLaw.Acts.Z090000216_.«a20», "", none⟩, 447, 0x4ea8f651f16c9ef6e5fb668306454ecf36c708678d41015dc752b378292acab6, .excepted, 306, 0, 203, 217, 218, 305, 0, 201⟩,
  ⟨⟨KzLaw.Acts.Z090000223_.«a2», "2", some 1⟩, 45, 0x20b98df1685a437e9cf9e8e3bef2576b776c78b097b4962d7d5e56a8f9505fd2, .differ, 196, 0, 3, 3, 3, 3, 3, 196⟩,
  ⟨⟨KzLaw.Acts.Z1000000351.«a2», "2", some 1⟩, 73, 0xbfe79dad993bcbb7f7a52df5ff8982424772b3de6a0c93a2c3109b65760d854e, .differ, 195, 0, 3, 3, 3, 3, 3, 195⟩,
  ⟨⟨KzLaw.Acts.Z100000257_.«a2», "2", some 1⟩, 135, 0x67157a72804537c172b98f22a9d97f1d900a467286213ba36bb503064c79f34e, .differ, 196, 0, 3, 3, 3, 3, 3, 196⟩,
  ⟨⟨KzLaw.Acts.Z100000257_.«a8», "1", some 0⟩, 203, 0x153616bfb81ad6231089df1720dcaacca938e21c4a7f5c22a94ffecdbee6e23b, .excepted, 376, 0, 175, 189, 190, 237, 3, 173⟩,
  ⟨⟨KzLaw.Acts.Z100000261_.«a4», "2", some 1⟩, 111, 0x319050cef449e4fdc53e7e15d393381e58b847a7e61f2f0f49b4eef239ab24fc, .priority, 297, 0, 3, 3, 3, 3, 3, 297⟩,
  ⟨⟨KzLaw.Acts.Z100000261_.«a6», "5", some 5⟩, 137, 0xf445b3f3a55579459229b31dc8081a972475e38c8d8014b9f3727af734dd29bf, .fallback, 273, 0, 185, 189, 190, 272, 3, 183⟩,
  ⟨⟨KzLaw.Acts.Z100000261_.«a10», "1", some 0⟩, 215, 0x8f362047bd52fe8be936c91c3156450b0c6028592e987906ec555244390baf7a, .excepted, 254, 0, 176, 190, 191, 253, 3, 174⟩,
  ⟨⟨KzLaw.Acts.Z100000261_.«a13», "2", some 1⟩, 415, 0x943188ad555bab204ce8ca3ab0d7f4e74e6cf52c85f804a906566f44d0996044, .given, 164, 0, 3, 11, 12, 101, 103, 163⟩,
  ⟨⟨KzLaw.Acts.Z100000261_.«a18», "1", some 0⟩, 465, 0x39f354599c5a26d51b21568d2eb2dc57e293d87b3279d237a19f29dcc9b2d12e, .given, 392, 0, 211, 215, 216, 319, 324, 391⟩,
  ⟨⟨KzLaw.Acts.Z100000261_.«a20», "2", some 1⟩, 495, 0x26a9cd4d37df5f9af3cd304687b3d84df9bdbf1aa27cc4a27fa6734f57373db9, .excepted, 766, 0, 336, 341, 342, 472, 3, 334⟩,
  ⟨⟨KzLaw.Acts.Z100000261_.«a28», "1", some 0⟩, 667, 0x8b049f6ab6d63d2c83923dde67504f520b7dd33db911a4679469f48d39b4983a, .given, 901, 0, 330, 334, 335, 452, 457, 528⟩,
  ⟨⟨KzLaw.Acts.Z100000261_.«a38», "3", some 15⟩, 919, 0x83c09233f413c5ff1d5ea9a9d450810e8078ad0855003e7709a1051862e1ab60, .given, 345, 0, 165, 178, 179, 250, 255, 344⟩,
  ⟨⟨KzLaw.Acts.Z100000261_.«a48», "5", some 19⟩, 1161, 0xa1daa7db6dae959516650d2a371c4ed75bc79f1ad713b34ac397559ed8de2006, .given, 227, 0, 157, 161, 162, 226, 3, 155⟩,
  ⟨⟨KzLaw.Acts.Z100000261_.«a52», "1", some 0⟩, 1201, 0xb35d967868e1afdc187a1fb49fd603248ac012071938b140f6636691b0f4a552, .given, 280, 0, 0, 4, 5, 40, 45, 279⟩,
  ⟨⟨KzLaw.Acts.Z100000261_.«a54», "2", some 1⟩, 1239, 0xd85a29c542f1d8767bdf49273aa2d772651076e691435775a75fcff06bce3a5d, .given, 362, 0, 258, 262, 263, 361, 217, 256⟩,
  ⟨⟨KzLaw.Acts.Z100000261_.«a55», "2", some 1⟩, 1259, 0x32c78fcf3d94b1afbeefb255bc5af89be0cde54298c92d3d361508357fe8a9a5, .given, 260, 0, 202, 206, 207, 259, 3, 200⟩,
  ⟨⟨KzLaw.Acts.Z100000261_.«a55», "3", some 2⟩, 1263, 0x37f7658d05b1e57cb9af784870550bdaa1d65a779ba85be03ac68b0241893097, .given, 269, 0, 214, 218, 219, 268, 0, 212⟩,
  ⟨⟨KzLaw.Acts.Z100000261_.«a62», "4", some 25⟩, 1493, 0x4d5ec33919564458bf4ba72422ae88fc753d1a08974c29e2bc8968e84fc00cbe, .given, 255, 0, 3, 17, 18, 105, 107, 254⟩,
  ⟨⟨KzLaw.Acts.Z100000261_.«a63», "1", some 0⟩, 1507, 0x51cc965e54df57a2b146e2c28418bc825d91bb612c258ca589fe28b166966770, .given, 171, 0, 0, 4, 5, 38, 43, 170⟩,
  ⟨⟨KzLaw.Acts.Z100000261_.«a65», "6-1", some 10⟩, 1557, 0x80d35a03297c5e6ca95a9ca507a9dc1cc46f21abb1f89a0cdb7327d232e78777, .given, 504, 0, 456, 460, 461, 503, 0, 454⟩,
  ⟨⟨KzLaw.Acts.Z100000261_.«a65», "7", some 11⟩, 1561, 0xa296072c55c7c8b4531e93efeb97c65ca044eb92119b8d52477b48ad9c5a0233, .given, 551, 0, 3, 7, 8, 218, 223, 550⟩,
  ⟨⟨KzLaw.Acts.Z100000261_.«a65», "9", some 13⟩, 1567, 0x2ea569933a1e25f3f0cc5d06714bf87e30773cfa14ec5b590ded0eec5764aa96, .given, 576, 0, 0, 8, 9, 448, 450, 575⟩,
  ⟨⟨KzLaw.Acts.Z100000261_.«a69», "3", some 2⟩, 1665, 0x8bc4d368634b8636a8e9a615855112bf75fa10355496861faf423d350c6bd9b4, .given, 188, 0, 84, 88, 89, 187, 3, 82⟩,
  ⟨⟨KzLaw.Acts.Z100000261_.«a70», "", none⟩, 1675, 0xfe5ce399865ccca2c62f8a1efacd0dd6637704a8494f2e2c2501159ff87ca533, .given, 170, 0, 0, 8, 9, 17, 19, 169⟩,
  ⟨⟨KzLaw.Acts.Z100000261_.«a74», "3", some 2⟩, 1739, 0x54a0a6a7357e1e71765784541f736f3e2d63be1b35690aacf72a0d185093bc72, .given, 224, 0, 3, 7, 8, 132, 137, 223⟩,
  ⟨⟨KzLaw.Acts.Z100000261_.«a80», "4", some 3⟩, 1827, 0x8191bee35c5276cf836669ba294ec427499ec6c73b8a192732069b5371d6e93f, .given, 122, 0, 0, 4, 5, 82, 84, 121⟩,
  ⟨⟨KzLaw.Acts.Z100000261_.«a80», "4", some 3⟩, 1829, 0x87ce74c3b15e794f1d07ef8a9caa019e4c49e2a07c36f1066758b3a0a35dac0a, .given, 122, 0, 59, 63, 64, 121, 0, 57⟩,
  ⟨⟨KzLaw.Acts.Z100000261_.«a85», "4", some 3⟩, 1885, 0x997e71c0efb7efa702b60258080b842eb6d75d2f844ab2fa4a8428e448b22688, .given, 583, 0, 162, 176, 177, 296, 298, 423⟩,
  ⟨⟨KzLaw.Acts.Z100000261_.«a89», "1", some 0⟩, 1949, 0x0d089f8708761139988816dfa6e2a0b84effd233252fa980077ba0f0831155fc, .fallback, 326, 0, 283, 287, 288, 325, 3, 281⟩,
  ⟨⟨KzLaw.Acts.Z100000261_.«a89», "2", some 1⟩, 1953, 0xcee1e6307ae0e29c21e29014f9a27f11cee2dde998c8d6c1e5fdd8bc69802903, .given, 132, 0, 3, 7, 8, 68, 73, 131⟩,
  ⟨⟨KzLaw.Acts.Z100000261_.«a92», "1", some 0⟩, 1975, 0xbe67c74897b828343af3098c6f6d574f009d821e25bb6b89e784621374ec9016, .given, 228, 0, 3, 7, 8, 111, 116, 227⟩,
  ⟨⟨KzLaw.Acts.Z100000261_.«a100», "", none⟩, 2145, 0x584e3cfdaf00f1a92e0b9f94044362acd820c65b2a00194ed637bb864ba7c795, .given, 471, 0, 446, 450, 451, 470, 0, 444⟩,
  ⟨⟨KzLaw.Acts.Z100000261_.«a118», "2", some 1⟩, 2409, 0x952efccde2155730ed0b57ac96b5e914607334d43b05f641d364c0d27ac336a1, .given, 360, 0, 144, 148, 149, 215, 220, 359⟩,
  ⟨⟨KzLaw.Acts.Z100000261_.«a119», "1", some 0⟩, 2429, 0x6ab7e5af6a5738be5450c38d8eb3da44d9d681c982fa0b49f18120baeb1ef19c, .given, 334, 0, 0, 4, 5, 214, 219, 333⟩,
  ⟨⟨KzLaw.Acts.Z100000261_.«a119», "3", some 6⟩, 2441, 0x950e0fb9f6685dd9a9df76fddd93561303ff9c41c86293f09e0343e172829c15, .given, 154, 0, 120, 124, 125, 153, 3, 118⟩,
  ⟨⟨KzLaw.Acts.Z100000261_.«a120», "1", some 0⟩, 2453, 0x4bf675f72db1fa205b0eceb5c7e81f75e6b5eba12ac7442c2e670674c6518320, .excepted, 290, 0, 238, 252, 253, 289, 0, 236⟩,
  ⟨⟨KzLaw.Acts.Z100000261_.«a120», "2", some 1⟩, 2455, 0xaf90d7121ec7868b21289b9910225f8a727dac6daba65323211b401d654ccc4e, .given, 242, 0, 173, 177, 178, 241, 3, 171⟩,
  ⟨⟨KzLaw.Acts.Z100000261_.«a138», "3", some 8⟩, 2753, 0xea01962099e10c52b3ded2561a41a3d6106b2fc23f03e0d8d4cc65720fac0214, .excepted, 245, 0, 160, 174, 175, 244, 3, 158⟩]
theorem checked : entries.all Occurrence.valid = true := by decide +kernel
theorem size : entries.length = 90 := by decide +kernel
theorem count : (entries.filter (·.kind.treaty)).length = 12 := by decide +kernel
end KzLaw.Exceptions.E32
