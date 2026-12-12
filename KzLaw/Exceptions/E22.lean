import KzLaw.Kernel.Exceptions
import KzLaw.Acts.K2600000000.S0
import KzLaw.Acts.Z930002200_.S0
import KzLaw.Acts.Z930004200_.S0
import KzLaw.Acts.Z950002155_.S0
import KzLaw.Acts.Z950002198_.S0
import KzLaw.Acts.Z950002444_.S0
import KzLaw.Acts.Z950002483_.S0
import KzLaw.Acts.Z950002486_.S0
import KzLaw.Acts.Z950002676_.S0
import KzLaw.Acts.Z950002710_.S0
import KzLaw.Acts.Z950002733_.S0
import KzLaw.Acts.Z960000003_.S0

namespace KzLaw.Exceptions.E22
set_option maxHeartbeats 6000000
noncomputable def entries : List Occurrence := [
  ⟨⟨KzLaw.Acts.Z950002733_.«a36», "", none⟩, 604, 0x2bf312a1e1589c85b66a9c4c287966cc1799b7dbc9224f8d0a157d7d0ed539e6, .excepted, 187, 0, 130, 144, 145, 186, 0, 128⟩,
  ⟨⟨KzLaw.Acts.K2600000000.«a14», "1", some 0⟩, 174, 0x89bf4a95f69daa217e552d7c5ab9bd48d1f42bac14f0939b8d0a528c5347db6d, .fallback, 152, 0, 80, 84, 85, 151, 3, 78⟩,
  ⟨⟨KzLaw.Acts.K2600000000.«a24», "1", some 0⟩, 264, 0x18722e51af1e33f4d8c2a45e80f72492950c2dc3aa163abc72458da6b124165c, .excepted, 213, 0, 176, 181, 182, 212, 3, 174⟩,
  ⟨⟨KzLaw.Acts.K2600000000.«a29», "3", some 2⟩, 302, 0x45738ed37db93e5b4a6cc780b62ffa811e05d7461e2443780467e07c32d389a5, .given, 238, 0, 198, 209, 210, 237, 74, 196⟩,
  ⟨⟨KzLaw.Acts.K2600000000.«a48», "1", some 0⟩, 504, 0xdef3d1f75f5d013f5c105fdc5742311d8a8a6211bf88efa7d0ce95869f06fd15, .excepted, 200, 0, 151, 165, 166, 199, 0, 149⟩,
  ⟨⟨KzLaw.Acts.K2600000000.«a57», "2", some 1⟩, 652, 0x556b80f33212cec7488642e0a851a52b2899a528b345fe26f3ddab27e3fbb4e3, .given, 156, 0, 83, 87, 88, 155, 3, 81⟩,
  ⟨⟨KzLaw.Acts.K2600000000.«a57», "4", some 10⟩, 670, 0x63b18e5df8aa3366ab3c96e6acc1386a3013b9689ea8c43e28658cf449df3b96, .fallback, 92, 0, 52, 56, 57, 91, 3, 50⟩,
  ⟨⟨KzLaw.Acts.K2600000000.«a60», "7", some 22⟩, 744, 0x98e2151465422389d6c0f936ebf346692b03432123f65e132a41d0a0bb1164a7, .given, 500, 0, 271, 275, 276, 372, 374, 422⟩,
  ⟨⟨KzLaw.Acts.K2600000000.«a61», "4", some 3⟩, 754, 0xa53fe75f7724fddcf66a7ac6bd02652ef62b27389a8a8b80d429465b71be4a9d, .fallback, 129, 0, 89, 93, 94, 128, 3, 87⟩,
  ⟨⟨KzLaw.Acts.K2600000000.«a61», "4", some 3⟩, 756, 0x69eb6ddd0f4a72020d20183caa15feeaad00012ab3b803f05df0b147cefa5cf1, .fallback, 132, 0, 92, 96, 97, 131, 0, 90⟩,
  ⟨⟨KzLaw.Acts.K2600000000.«a69», "2", some 1⟩, 844, 0x5038f8ab59368419682988f78a095149439278863fc091fbf92eef1b43767c61, .given, 176, 0, 99, 103, 104, 175, 3, 97⟩,
  ⟨⟨KzLaw.Acts.Z930002200_.«a18», "", none⟩, 164, 0x4280c79eb8a675143f2d465cbfb24bbb9339e3855e97a549be7cad8fb28dcbe2, .given, 256, 0, 174, 178, 179, 255, 0, 172⟩,
  ⟨⟨KzLaw.Acts.Z930004200_.«a4», "2", some 1⟩, 85, 0xbfe79dad993bcbb7f7a52df5ff8982424772b3de6a0c93a2c3109b65760d854e, .differ, 195, 0, 3, 3, 3, 3, 3, 195⟩,
  ⟨⟨KzLaw.Acts.Z950002155_.«a11», "", none⟩, 327, 0xb821adff536bfda9d2ef379a97d5c5ecd63d8b46b50879c5457aed0d80821ccd, .given, 270, 0, 0, 13, 14, 82, 87, 269⟩,
  ⟨⟨KzLaw.Acts.Z950002155_.«a17», "", none⟩, 475, 0x29a7c170559fe7697b7b0f886428c762a23330bd242406e7ab6d356421830789, .given, 331, 0, 176, 180, 181, 265, 267, 330⟩,
  ⟨⟨KzLaw.Acts.Z950002155_.«a22», "", none⟩, 797, 0x38e3eb97092a7689d2bb5c33f33ad42286e029439e27d503aa1a38a330eaf9a2, .given, 226, 0, 126, 130, 131, 225, 0, 124⟩,
  ⟨⟨KzLaw.Acts.Z950002155_.«a58», "", none⟩, 1455, 0x0995bf8d59d890bbfd569a690a4b4961e0c622499be8818e503a630d0585fd07, .excepted, 280, 0, 190, 204, 205, 279, 0, 188⟩,
  ⟨⟨KzLaw.Acts.Z950002198_.«a6-2», "", none⟩, 183, 0x3b66b0cbffc9350f9d3898ee5a8d666fb18435f826e4469f958fb80457f901c2, .given, 123, 0, 0, 14, 15, 79, 81, 122⟩,
  ⟨⟨KzLaw.Acts.Z950002198_.«a7», "", none⟩, 233, 0xac65f0976bfa864d138fff99e13b14a480ccf2a35dba325bc31c12fa306217ea, .either, 148, 108, 63, 67, 68, 147, 0, 61⟩,
  ⟨⟨KzLaw.Acts.Z950002198_.«a7», "", none⟩, 249, 0xd7e155966215edc41c018033c4d9ddfa5a9338d5dd0e7fd5a2c46aef05f969eb, .given, 211, 0, 0, 13, 14, 115, 120, 210⟩,
  ⟨⟨KzLaw.Acts.Z950002198_.«a12», "", none⟩, 345, 0xaa1ceed4c78a79e8c08be7d2ead9ac69551539f08f304c97763d3932f441ae39, .given, 508, 0, 318, 322, 323, 453, 458, 507⟩,
  ⟨⟨KzLaw.Acts.Z950002198_.«a14», "", none⟩, 363, 0x166929194d289b5b18badc211052c8aa952c03f8314db91f5f96f9a80b9874dc, .given, 187, 0, 0, 13, 14, 84, 89, 186⟩,
  ⟨⟨KzLaw.Acts.Z950002198_.«a14-1», "", none⟩, 397, 0xbb77b7276220cc7a7ef182cf9851cc7df9da8cc79899bae93589460ede610ea0, .excepted, 486, 0, 441, 455, 456, 485, 0, 439⟩,
  ⟨⟨KzLaw.Acts.Z950002444_.«a4», "2", some 1⟩, 205, 0xbfe79dad993bcbb7f7a52df5ff8982424772b3de6a0c93a2c3109b65760d854e, .differ, 195, 0, 3, 3, 3, 3, 3, 195⟩,
  ⟨⟨KzLaw.Acts.Z950002444_.«a5-1», "2", some 1⟩, 261, 0x7a71e93a9e9426b33a73e482bc4c9c34ceb22bed794c0e9625e8553cece2bdc1, .given, 342, 0, 0, 13, 14, 261, 266, 341⟩,
  ⟨⟨KzLaw.Acts.Z950002444_.«a8», "8", some 10⟩, 477, 0x324380bbf075e3132a25847efea5354a91bbbde5d5da84edc43b65f7199b856b, .given, 337, 0, 210, 221, 222, 336, 0, 208⟩,
  ⟨⟨KzLaw.Acts.Z950002444_.«a8», "12", some 34⟩, 527, 0x21e94ab9862d323b67c9d5b8ed75524fae822c489d50ae16244073d4d4b612d0, .excepted, 314, 0, 226, 240, 241, 313, 4, 224⟩,
  ⟨⟨KzLaw.Acts.Z950002444_.«a15», "4", some 5⟩, 1071, 0x5f5049f2a0f4315d819ab34cfc23ce6f703ce65a5ed6a4db8166e6ff2e390677, .excepted, 246, 0, 215, 229, 230, 245, 3, 213⟩,
  ⟨⟨KzLaw.Acts.Z950002444_.«a16», "1", some 0⟩, 1081, 0x7318f89bcb61bbaa599132ace47498e7bdaf664650b9c91d6503535c636f31db, .excepted, 172, 0, 107, 121, 122, 171, 3, 105⟩,
  ⟨⟨KzLaw.Acts.Z950002444_.«a16», "5", some 12⟩, 1111, 0xeede058d37e4185ae5db6047393ea1bfb6a65c275f970fbc7417fa99eb7ce3bb, .given, 122, 0, 0, 14, 15, 71, 73, 121⟩,
  ⟨⟨KzLaw.Acts.Z950002444_.«a16-3», "3", some 4⟩, 1159, 0x03ae92f560ca3065f821d539bab83d3450256650a543faa25e506cd3d39dad0a, .given, 431, 0, 273, 281, 282, 430, 3, 271⟩,
  ⟨⟨KzLaw.Acts.Z950002444_.«a17», "2", some 1⟩, 1169, 0x99cd3815c9acdaa2a0f5a3eaeb99c8ae9f1cba4499a79ac726c882bc3bc6171c, .excepted, 588, 0, 107, 121, 122, 164, 3, 105⟩,
  ⟨⟨KzLaw.Acts.Z950002444_.«a17», "5-1", some 7⟩, 1189, 0x5d19ee72fceefe532384fa2ceb1cf29c8893b05deb704b066962442d7916c7ad, .given, 287, 0, 190, 204, 205, 286, 5, 188⟩,
  ⟨⟨KzLaw.Acts.Z950002444_.«a17-1», "16", some 71⟩, 1459, 0x6406cb0f564be1dc74c7e42f278f605754ef0f688b90e9a03ea52a81a4bace3d, .given, 453, 0, 241, 245, 246, 320, 0, 239⟩,
  ⟨⟨KzLaw.Acts.Z950002444_.«a20», "5", some 13⟩, 1661, 0xb998e00e1b7ad5a9c1919dc2fafa939daa23afbda993ae74ac10d999cbdae3ae, .excepted, 250, 0, 160, 174, 175, 249, 0, 158⟩,
  ⟨⟨KzLaw.Acts.Z950002444_.«a20», "6", some 29⟩, 1693, 0x1c51b7898468b72047b4cc509d22ecbb51f9ebfffe186b62e3efbf7ff3c86811, .given, 121, 0, 38, 42, 43, 120, 0, 36⟩,
  ⟨⟨KzLaw.Acts.Z950002444_.«a20», "6", some 29⟩, 1709, 0x24dfeee45f5432128b89bf2e1e1703b7e059aa53e53fcf8f7e589cab6d4d9852, .given, 270, 0, 0, 14, 15, 163, 165, 269⟩,
  ⟨⟨KzLaw.Acts.Z950002444_.«a20», "13", some 55⟩, 1803, 0xeaa5462a3530132226181ce4e8ce8ce20563df5f98ffe4a0b143c5b028172946, .given, 676, 0, 221, 229, 230, 303, 305, 422⟩,
  ⟨⟨KzLaw.Acts.Z950002444_.«a26», "2-1", some 2⟩, 1929, 0xbb75c0099a9d876ca27213c4214c6f9a93e9edd1b83403f3ee4c573eee123e8b, .given, 498, 0, 361, 375, 376, 497, 0, 359⟩,
  ⟨⟨KzLaw.Acts.Z950002444_.«a30», "6", some 22⟩, 2165, 0xa430ec9a14b64204da1651924ad77e6103932aaa114e4a5d9b41e2ac68931f9e, .excepted, 298, 0, 231, 245, 246, 297, 0, 229⟩,
  ⟨⟨KzLaw.Acts.Z950002444_.«a32», "7", some 6⟩, 2323, 0xea33c1cb6d6240dbc1d5013db4d7e3aab6f5157768ce692f94d69e1d621911c4, .excepted, 257, 0, 187, 201, 202, 256, 3, 185⟩,
  ⟨⟨KzLaw.Acts.Z950002444_.«a33», "1", some 0⟩, 2329, 0x36ca66684368fe14dd74de2103e744a92a6896a5fd6600e4c7699b286f394616, .fallback, 170, 0, 104, 108, 109, 169, 3, 102⟩,
  ⟨⟨KzLaw.Acts.Z950002444_.«a33», "2", some 1⟩, 2331, 0x8b0f063c7ffea275342a1aa8bbd0f2dc150d374d43ee185c725a149d9a49383f, .fallback, 165, 0, 99, 103, 104, 164, 3, 97⟩,
  ⟨⟨KzLaw.Acts.Z950002444_.«a34», "3", some 3⟩, 2349, 0xe1c0ead3b1730053174534e21d5a11e40355d60820790aefaed6919005881016, .excepted, 201, 0, 152, 166, 167, 200, 3, 150⟩,
  ⟨⟨KzLaw.Acts.Z950002444_.«a36-1», "5", some 15⟩, 2851, 0x77e3200e0e444ab7c82dc2f9adf8699a43e04d355a464b46b2c82751829ed6a4, .fallback, 253, 0, 164, 168, 169, 252, 3, 162⟩,
  ⟨⟨KzLaw.Acts.Z950002444_.«a40-1», "6", some 22⟩, 3127, 0x28f310393da55109ee76ce9c32285e7b82bd0085373b331e8d5341b2ed279b4a, .given, 226, 0, 91, 95, 96, 225, 3, 89⟩,
  ⟨⟨KzLaw.Acts.Z950002444_.«a40-3», "4", some 14⟩, 3221, 0xc6ae829010174518088f65175faefaa540c148171ef56d76d87507450f689a64, .given, 309, 0, 259, 263, 264, 308, 0, 257⟩,
  ⟨⟨KzLaw.Acts.Z950002444_.«a51», "1-1", some 21⟩, 4211, 0x9cf0347ccb0db8a5aeae715a5b3d2bc0d192bf9056ab1bd09173de41a97db431, .given, 246, 0, 114, 122, 123, 245, 5, 112⟩,
  ⟨⟨KzLaw.Acts.Z950002444_.«a52-6», "1", some 0⟩, 4301, 0xc9c88bc2fafe1e6cb1f311dbaf021a3c5882f5ecdb248e0b938b8fb835c798e5, .excepted, 453, 0, 397, 411, 412, 452, 294, 395⟩,
  ⟨⟨KzLaw.Acts.Z950002444_.«a52-6», "4", some 3⟩, 4309, 0x9f59d9b9c87de327183ce96ee43ce46a1c315b39b575153ebf0e1296f8541043, .given, 457, 0, 144, 160, 161, 269, 3, 142⟩,
  ⟨⟨KzLaw.Acts.Z950002444_.«a52-6», "5", some 5⟩, 4313, 0xba2f0145a32088bdcdd0fabf7c4ffbf74c521f4804daddfc6aa9ce300733633c, .fallback, 174, 0, 110, 114, 115, 173, 3, 108⟩,
  ⟨⟨KzLaw.Acts.Z950002444_.«a52-6», "10", some 10⟩, 4325, 0xbd3f32ca3734c7999ac50ef58ca6118448efd0789fef27ad2f323265ff509431, .given, 233, 0, 0, 13, 14, 154, 159, 232⟩,
  ⟨⟨KzLaw.Acts.Z950002444_.«a52-8», "5", some 4⟩, 4345, 0xd6c1c74e19683bed633b43ef0f2aafee108ae95463b6ebd86fbf42f5751bd458, .fallback, 289, 0, 3, 7, 8, 62, 64, 183⟩,
  ⟨⟨KzLaw.Acts.Z950002444_.«a52-9», "5", some 4⟩, 4371, 0x81566abf946472a53c5cd8d65579dfa11cf35cb109b23e252a10cb691b3b5589, .fallback, 453, 0, 185, 189, 190, 221, 3, 183⟩,
  ⟨⟨KzLaw.Acts.Z950002444_.«a52-9», "7", some 6⟩, 4375, 0xbfb628090e7a2cb9b839ec764e54e1b76d54d887c66f8079ff20c1a934963195, .fallback, 240, 0, 172, 176, 177, 239, 3, 170⟩,
  ⟨⟨KzLaw.Acts.Z950002444_.«a52-11», "7", some 6⟩, 4407, 0xfd4a9e0f1b6993a5cc1b886b1b94ae5b713620c1ead322f4a7af66fd3ba1f006, .excepted, 145, 0, 85, 99, 100, 144, 3, 83⟩,
  ⟨⟨KzLaw.Acts.Z950002444_.«a53», "", none⟩, 4645, 0x1e5f4549b4589014d4c152b4b8b395d37cbd93304bea2cc8d11efda9de98b4ee, .given, 278, 0, 84, 98, 99, 144, 149, 277⟩,
  ⟨⟨KzLaw.Acts.Z950002444_.«a57», "8", some 11⟩, 4753, 0x0477e380c9cdd02c536c6ce172c2d9b83ba1a45b453886e25e39a199e6258f66, .excepted, 215, 0, 147, 161, 162, 214, 0, 145⟩,
  ⟨⟨KzLaw.Acts.Z950002444_.«a59-3», "8", some 9⟩, 4843, 0x13c935c22a8b0a59cbbc2b1f72be2ec3eec7b1d095cbf63387ff84809fa83127, .given, 280, 0, 172, 183, 184, 279, 0, 170⟩,
  ⟨⟨KzLaw.Acts.Z950002444_.«a61-1», "2", some 1⟩, 4981, 0xdd29d194f02b600bad04c95edd6f552cd7da72a6e05d5e0f0e825d820219800a, .excepted, 236, 0, 204, 218, 219, 235, 3, 202⟩,
  ⟨⟨KzLaw.Acts.Z950002444_.«a61-2», "4", some 3⟩, 4993, 0xe677c6bd7d99a06db0a3f2080f578b95311ffa5fe0a1af38fb8a1254beef7fff, .excepted, 216, 0, 141, 155, 156, 215, 3, 139⟩,
  ⟨⟨KzLaw.Acts.Z950002444_.«a61-2», "10", some 9⟩, 5021, 0x19c6fa2ad846365cbd8366d1b3b586114fc2f8cd9c9c6f412460fedfbdee9999, .fallback, 131, 0, 94, 98, 99, 130, 4, 92⟩,
  ⟨⟨KzLaw.Acts.Z950002444_.«a61-2», "12", some 11⟩, 5031, 0x9662dd1c4365c81ac87bd1949ab1fa62b7a6a621871b84fe74fc4ca313e6e751, .excepted, 327, 0, 255, 269, 270, 326, 4, 253⟩,
  ⟨⟨KzLaw.Acts.Z950002444_.«a61-4», "6", some 5⟩, 5063, 0xb7edd4da9e2c36259591f491873b22a59d88dc59df0894e9ae402647e2eb5b94, .excepted, 407, 0, 348, 353, 354, 406, 3, 346⟩,
  ⟨⟨KzLaw.Acts.Z950002444_.«a61-11», "3", some 2⟩, 5331, 0xe289b5be78c95971e62abe902b8c25568f70c34098f5fe56aff9a0a3ff21d3e3, .excepted, 252, 0, 185, 199, 200, 251, 3, 183⟩,
  ⟨⟨KzLaw.Acts.Z950002444_.«a69», "7", some 12⟩, 5693, 0x5c23f412de919a9f846668f1b25335d05e2d12924c0112380d68d961695eda95, .given, 148, 0, 3, 11, 12, 81, 83, 147⟩,
  ⟨⟨KzLaw.Acts.Z950002444_.«a73», "2", some 2⟩, 5743, 0xad9769acb6032983daa04e59b3a72069c891290a15f4154001b94abc8af2fe6b, .excepted, 176, 0, 96, 110, 111, 175, 3, 94⟩,
  ⟨⟨KzLaw.Acts.Z950002444_.«a74-4», "3", some 9⟩, 5923, 0xa0e41f412179d4c9376f78d075e0d35f55d239f1df037510d636f2ebe6e50891, .given, 219, 0, 3, 11, 12, 97, 99, 218⟩,
  ⟨⟨KzLaw.Acts.Z950002483_.«a11», "1", some 0⟩, 272, 0xc382dd1916b892b8f2a9990d485541a580dd3c5594173774df888adf64f15ac7, .given, 558, 0, 422, 426, 427, 557, 3, 420⟩,
  ⟨⟨KzLaw.Acts.Z950002486_.«a11», "5", some 11⟩, 302, 0xd842f24ee300857b914130d89fad17e06a095bdffb64df4f190fb1474bc32090, .fallback, 336, 0, 120, 124, 125, 170, 0, 118⟩,
  ⟨⟨KzLaw.Acts.Z950002486_.«a11», "5", some 11⟩, 302, 0xd842f24ee300857b914130d89fad17e06a095bdffb64df4f190fb1474bc32090, .excepted, 336, 0, 278, 292, 293, 335, 172, 276⟩,
  ⟨⟨KzLaw.Acts.Z950002486_.«a13», "4", some 3⟩, 334, 0x33f00c1912fbcf0535ebe7e9ab7fae977c9edbdee3178691e9865cde4eb5090d, .fallback, 172, 0, 106, 110, 111, 171, 3, 104⟩,
  ⟨⟨KzLaw.Acts.Z950002486_.«a15», "8", some 23⟩, 418, 0xb0b9389f709203565ee421aab16ef67a55bfd49ecf9048c0083372c44b528753, .given, 340, 0, 287, 291, 292, 339, 222, 285⟩,
  ⟨⟨KzLaw.Acts.Z950002486_.«a15», "9", some 24⟩, 420, 0x5eda223ae8e5954b2147d9471dbdc602dab0ae02fd151cdc71d064c7a1ecbd38, .given, 122, 0, 41, 45, 46, 121, 3, 39⟩,
  ⟨⟨KzLaw.Acts.Z950002486_.«a15», "12", some 27⟩, 426, 0x47860a0b6bf405176f7733550882d25a12e67276121ec03711aa283655d4b817, .given, 158, 0, 48, 52, 53, 157, 4, 46⟩,
  ⟨⟨KzLaw.Acts.Z950002486_.«a18», "6", some 5⟩, 506, 0xc7491ecf379d6d8d209a6eb42fa9aa7440f7ff63748324b9c7fbe8e09578fadb, .given, 100, 0, 43, 47, 48, 99, 0, 41⟩,
  ⟨⟨KzLaw.Acts.Z950002486_.«a18», "6", some 5⟩, 508, 0xb5526b129c09c84f2bac0ef07240ad68bba4029ca4a12895098ea82dc2a76a48, .given, 287, 0, 92, 96, 97, 178, 54, 90⟩,
  ⟨⟨KzLaw.Acts.Z950002486_.«a22», "2", some 1⟩, 578, 0xf2649c4bdb94e2f3ee7404b1882fca4f15eb3f77893be42017c293b1659a653b, .given, 191, 0, 137, 141, 142, 190, 3, 135⟩,
  ⟨⟨KzLaw.Acts.Z950002486_.«a23», "3", some 1⟩, 594, 0xc4728022bf914b68393355fc9a3220ed5dbecc0d6c43ee92aa8f08b96b1290a4, .fallback, 198, 0, 140, 144, 145, 197, 0, 138⟩,
  ⟨⟨KzLaw.Acts.Z950002676_.«a39», "", none⟩, 471, 0xa235f77c44d2fd2d20437237b372659515ae2811e520d6fef4a9a13ea56a5ff7, .given, 116, 0, 0, 4, 5, 31, 33, 115⟩,
  ⟨⟨KzLaw.Acts.Z950002710_.«a15-2», "1", some 0⟩, 476, 0x8f41945399ad2823cfe510c71df6eac89703e7f0a1c13401627dd45fe566d53b, .given, 605, 0, 487, 491, 492, 604, 3, 485⟩,
  ⟨⟨KzLaw.Acts.Z960000003_.«a3», "", none⟩, 44, 0xdce5f98daa6801df8f17291b5e0722d38466609b1cd38b5681fe914d2b9c7aaa, .excepted, 278, 0, 251, 265, 266, 277, 0, 249⟩,
  ⟨⟨KzLaw.Acts.Z960000003_.«a3», "", none⟩, 46, 0xcefc755febef78bd185de96d365fe7c5549b8105280741ff04f9c1ee972c3926, .differ, 192, 0, 0, 0, 0, 0, 0, 192⟩,
  ⟨⟨KzLaw.Acts.Z960000003_.«a9», "", none⟩, 126, 0x0f7785e7331e5d19dbdee8f827e09520e865fba37a77134348c0fbc11008dac8, .given, 230, 0, 167, 171, 172, 229, 0, 165⟩,
  ⟨⟨KzLaw.Acts.Z960000003_.«a10», "", none⟩, 134, 0x5c42e068348cb4e9dfe74d66951893b53d40c756b07d0970d82073cdd5a85ed4, .excepted, 209, 0, 174, 188, 189, 208, 0, 172⟩,
  ⟨⟨KzLaw.Acts.Z960000003_.«a11», "", none⟩, 146, 0x066735abc595f096d4e7a51f5f4c46036b4269ba42e3d358139679ddd2f2a3c4, .excepted, 331, 0, 141, 155, 156, 175, 0, 139⟩,
  ⟨⟨KzLaw.Acts.Z960000003_.«a11», "", none⟩, 158, 0xd71e0ae4b8ec27e7254da0443982f1f6eb44bcd90e25ace0d09480298c3a8e56, .given, 202, 0, 0, 8, 9, 149, 151, 201⟩,
  ⟨⟨KzLaw.Acts.Z960000003_.«a21», "", none⟩, 290, 0x9c692e7c5bee63aeb0ad7a39aed23ea4b174440fd98939a021831de6644ab0bf, .fallback, 502, 0, 136, 140, 141, 221, 0, 134⟩,
  ⟨⟨KzLaw.Acts.Z960000003_.«a21», "", none⟩, 290, 0x9c692e7c5bee63aeb0ad7a39aed23ea4b174440fd98939a021831de6644ab0bf, .fallback, 502, 0, 416, 420, 421, 501, 223, 414⟩,
  ⟨⟨KzLaw.Acts.Z960000003_.«a23», "", none⟩, 312, 0xf858a5819d5cc22df6b6ca974e37538064decf2a98beac4a8e00ed7233e4b88d, .given, 583, 0, 0, 4, 5, 166, 171, 259⟩]
theorem checked : entries.all Occurrence.valid = true := by decide +kernel
theorem size : entries.length = 90 := by decide +kernel
theorem count : (entries.filter (·.kind.treaty)).length = 3 := by decide +kernel
end KzLaw.Exceptions.E22
