import KzLaw.Kernel.Exceptions
import KzLaw.Acts.Z1800000133.S0
import KzLaw.Acts.Z1800000167.S0
import KzLaw.Acts.Z1800000169.S0
import KzLaw.Acts.Z1800000176.S0
import KzLaw.Acts.Z1800000183.S0
import KzLaw.Acts.Z1800000204.S0
import KzLaw.Acts.Z1900000212.S0
import KzLaw.Acts.Z1900000236.S0
import KzLaw.Acts.Z1900000242.S0
import KzLaw.Acts.Z1900000288.S0
import KzLaw.Acts.Z1900000293.S0
import KzLaw.Acts.Z2000000322.S0
import KzLaw.Acts.Z2000000333.S0
import KzLaw.Acts.Z2000000396.S0
import KzLaw.Acts.Z2100000047.S0
import KzLaw.Acts.Z2100000057.S0
import KzLaw.Acts.Z2100000086.S0
import KzLaw.Acts.Z2100000097.S0
import KzLaw.Acts.Z2200000122.S0
import KzLaw.Acts.Z2200000166.S0
import KzLaw.Acts.Z2200000172.S0
import KzLaw.Acts.Z2200000178.S0

namespace KzLaw.Exceptions.E39
set_option maxHeartbeats 6000000
noncomputable def entries : List Occurrence := [
  ⟨⟨KzLaw.Acts.Z1800000133.«a29», "4", some 3⟩, 861, 0xa363adb10f77c103dd724e1a1831b791d469e8da15a8ea4fc79b2d8bb4e7906f, .given, 262, 0, 3, 11, 12, 69, 71, 261⟩,
  ⟨⟨KzLaw.Acts.Z1800000167.«a3», "2", some 1⟩, 213, 0xcefc755febef78bd185de96d365fe7c5549b8105280741ff04f9c1ee972c3926, .differ, 192, 0, 0, 0, 0, 0, 0, 192⟩,
  ⟨⟨KzLaw.Acts.Z1800000167.«a14», "2", some 1⟩, 577, 0x1417fc41644b5d39e404ebd04802bd3cabc452e586190f3e8e947cae2bf9ecbd, .given, 427, 0, 0, 4, 5, 168, 173, 426⟩,
  ⟨⟨KzLaw.Acts.Z1800000167.«a19», "4", some 7⟩, 699, 0x93967060cbe0ffb4395ce57d005e46970b40f4812a3d27c6e605a9d123232a8c, .excepted, 424, 0, 345, 359, 360, 423, 3, 343⟩,
  ⟨⟨KzLaw.Acts.Z1800000169.«a3», "2", some 1⟩, 75, 0x1d1e657e8d2a42a5aa18a4787ad9245b80cd24d122ad0f03fad856f4ced0cd67, .differ, 193, 0, 3, 3, 3, 3, 3, 193⟩,
  ⟨⟨KzLaw.Acts.Z1800000176.«a2», "3", some 2⟩, 69, 0xea0dab93ebde4161664d83efc376d198dee21c171e42e26b4397e8444c79558d, .differ, 193, 0, 3, 3, 3, 3, 3, 193⟩,
  ⟨⟨KzLaw.Acts.Z1800000176.«a9», "", none⟩, 137, 0xedab7094585270b9499981bd52f7399eaef8e48b60607aa5a1d41bbceca5face, .fallback, 234, 0, 105, 109, 110, 161, 0, 103⟩,
  ⟨⟨KzLaw.Acts.Z1800000176.«a11», "", none⟩, 145, 0xc45d578f67794dee3fcec960f1321b4c0437dc18d388a16a3cd5150ec5a271af, .given, 216, 0, 163, 167, 168, 215, 0, 161⟩,
  ⟨⟨KzLaw.Acts.Z1800000176.«a17», "", none⟩, 201, 0x7c4d75c464016a2ae1871dd916c6de4aa7943eaa0f62d0d9a2cdca48bf6f0c7b, .fallback, 299, 0, 224, 228, 229, 298, 0, 222⟩,
  ⟨⟨KzLaw.Acts.Z1800000176.«a29», "1", some 0⟩, 469, 0x2087c8157fa53a13cf30257dbed5c8530385df5b4e199a263263f8325a85c4af, .given, 180, 0, 126, 130, 131, 179, 3, 124⟩,
  ⟨⟨KzLaw.Acts.Z1800000176.«a33», "2", some 1⟩, 523, 0xf7731774a6de00a914bc22a10c11e7d02baddef3621568cfc8fb259c3ca97856, .excepted, 212, 0, 134, 148, 149, 211, 3, 132⟩,
  ⟨⟨KzLaw.Acts.Z1800000176.«a33», "4", some 15⟩, 555, 0x18940785cf04ca7e53bdc23513ac72758f320cbcb57d7866e7bb45cdf547b524, .excepted, 245, 0, 175, 189, 190, 244, 3, 173⟩,
  ⟨⟨KzLaw.Acts.Z1800000176.«a35», "5", some 4⟩, 649, 0x680143048efcc0bbf8400b11a39f4d33531a7550f697a382bcddb29fd2af5444, .excepted, 302, 0, 241, 246, 247, 301, 3, 239⟩,
  ⟨⟨KzLaw.Acts.Z1800000176.«a36», "1", some 0⟩, 667, 0x272a0e3387d4a95c73df882f6c9905b801394c60acbefcc7b1b3137a93ba9096, .given, 179, 0, 0, 13, 14, 60, 65, 178⟩,
  ⟨⟨KzLaw.Acts.Z1800000176.«a47», "3", some 7⟩, 975, 0x0525d76e9ebb1160e9011540b4566d90193c4e45311214510e3fe32d0d749de5, .excepted, 322, 0, 209, 223, 224, 321, 3, 207⟩,
  ⟨⟨KzLaw.Acts.Z1800000176.«a63», "7", some 6⟩, 1383, 0x6102b0857b6f327834a408b745d2a33d3edf37ff7a66e49a6ec82b7a486ef284, .fallback, 307, 0, 79, 83, 84, 125, 3, 77⟩,
  ⟨⟨KzLaw.Acts.Z1800000176.«a67», "1", some 0⟩, 1463, 0xfd6455ae6708f134e6782d0b3f6f44c32af4896fa8d6dab1f879527bc6cfda89, .given, 309, 0, 196, 200, 201, 308, 161, 194⟩,
  ⟨⟨KzLaw.Acts.Z1800000176.«a72», "7", some 10⟩, 1723, 0xd9d084f4f2baefe3d7c160dfc154df95d0c08daa38f75f0967ba7e12b8719457, .given, 117, 0, 67, 71, 72, 116, 0, 65⟩,
  ⟨⟨KzLaw.Acts.Z1800000176.«a73», "5", some 7⟩, 1773, 0xdf90509e624e01371bea533fc0743e773367070de866953aa085b6a7b875b859, .given, 118, 0, 68, 72, 73, 117, 0, 66⟩,
  ⟨⟨KzLaw.Acts.Z1800000176.«a77», "1", some 0⟩, 1893, 0x7c3ac61f3db27e56e4c493fdd381fa0bc7ba77667c242b7ff0edc439dd3712f4, .given, 232, 0, 0, 14, 15, 88, 90, 231⟩,
  ⟨⟨KzLaw.Acts.Z1800000176.«a96», "4", some 3⟩, 2289, 0xb4be4337037569953239908df37e8409cd830bac070fdf3b5114a31732f321a0, .given, 161, 0, 3, 17, 18, 60, 62, 160⟩,
  ⟨⟨KzLaw.Acts.Z1800000176.«a96», "5", some 4⟩, 2295, 0xae7adc1a3c952b119e4caea9efddc68d704d3168c290e7341b768bdde2dd0855, .given, 281, 0, 3, 11, 12, 88, 90, 280⟩,
  ⟨⟨KzLaw.Acts.Z1800000183.«a2», "2", some 1⟩, 131, 0x1d1e657e8d2a42a5aa18a4787ad9245b80cd24d122ad0f03fad856f4ced0cd67, .differ, 193, 0, 3, 3, 3, 3, 3, 193⟩,
  ⟨⟨KzLaw.Acts.Z1800000183.«a26», "1", some 0⟩, 639, 0x3caf09d112d626ba311a0d8680d7dad44846ce1bfbf8ec8e90c72022f0ad668c, .given, 218, 0, 148, 152, 153, 217, 3, 146⟩,
  ⟨⟨KzLaw.Acts.Z1800000183.«a26», "2", some 1⟩, 649, 0xbebaa889d63de677a6c4ac28101bb0ef0a2055550547916471eea21ab3a66974, .fallback, 226, 0, 139, 143, 144, 225, 3, 137⟩,
  ⟨⟨KzLaw.Acts.Z1800000204.«a2», "2", some 1⟩, 61, 0x1d1e657e8d2a42a5aa18a4787ad9245b80cd24d122ad0f03fad856f4ced0cd67, .differ, 193, 0, 3, 3, 3, 3, 3, 193⟩,
  ⟨⟨KzLaw.Acts.Z1800000204.«a15», "2", some 1⟩, 513, 0xfbb68e8110b641d5a4411520f2c6e0c06d8cca176d19de8ccb7a177a00a4c661, .excepted, 111, 0, 53, 67, 68, 110, 3, 51⟩,
  ⟨⟨KzLaw.Acts.Z1800000204.«a15», "2-2", some 3⟩, 523, 0xa3544fd40e921d790e02c2ec382bb1628d705e6f45710185e348ee2b3abe0a6f, .excepted, 178, 0, 122, 136, 137, 177, 0, 120⟩,
  ⟨⟨KzLaw.Acts.Z1800000204.«a15», "18", some 46⟩, 627, 0xf475b1539f820bfcbae0f13eacc03e2d7e4f813b6507e40171ffd9f747787b40, .excepted, 169, 0, 111, 125, 126, 168, 4, 109⟩,
  ⟨⟨KzLaw.Acts.Z1900000212.«a2», "2", some 1⟩, 109, 0x1d1e657e8d2a42a5aa18a4787ad9245b80cd24d122ad0f03fad856f4ced0cd67, .differ, 193, 0, 3, 3, 3, 3, 3, 193⟩,
  ⟨⟨KzLaw.Acts.Z1900000212.«a9», "3", some 2⟩, 321, 0xde98f917a3969d1d48602cc196ef81a82d5c47f24ed3492be691bef401cfeaf6, .excepted, 310, 0, 265, 279, 280, 309, 3, 263⟩,
  ⟨⟨KzLaw.Acts.Z1900000236.«a2», "2", some 1⟩, 129, 0x319050cef449e4fdc53e7e15d393381e58b847a7e61f2f0f49b4eef239ab24fc, .priority, 297, 0, 3, 3, 3, 3, 3, 297⟩,
  ⟨⟨KzLaw.Acts.Z1900000236.«a15», "5", some 4⟩, 541, 0x6f8e65bd841d8d2e14dd8d78daaeb835b2960b960a86c601453b9b58c76657b4, .excepted, 325, 0, 230, 244, 245, 324, 0, 228⟩,
  ⟨⟨KzLaw.Acts.Z1900000236.«a19», "1", some 0⟩, 633, 0x35cd020a16a69062a25b12768667127244cbdd4d31bed1bec64399e70d5dfbbc, .fallback, 310, 0, 265, 269, 270, 309, 3, 263⟩,
  ⟨⟨KzLaw.Acts.Z1900000242.«a2», "2", some 1⟩, 125, 0x1d1e657e8d2a42a5aa18a4787ad9245b80cd24d122ad0f03fad856f4ced0cd67, .differ, 193, 0, 3, 3, 3, 3, 3, 193⟩,
  ⟨⟨KzLaw.Acts.Z1900000242.«a18», "3", some 8⟩, 639, 0x9d815595cbf76737a4738d9ec143635311add2b560c6ba518eadd6a6f370ad69, .given, 313, 0, 0, 13, 14, 174, 179, 312⟩,
  ⟨⟨KzLaw.Acts.Z1900000242.«a18», "17", some 45⟩, 807, 0xdf758c0865f1292bf0569ede2d9a7328e869b3e4f2f19f61bdbd575c1cf7d9b8, .excepted, 408, 0, 336, 350, 351, 407, 4, 334⟩,
  ⟨⟨KzLaw.Acts.Z1900000242.«a38», "3", some 4⟩, 1421, 0xdfe2752a869c803fdbf0415e1fb71654767b11158422441367c32a6b6432ddc4, .given, 308, 0, 156, 172, 173, 307, 3, 154⟩,
  ⟨⟨KzLaw.Acts.Z1900000242.«a44», "4", some 6⟩, 1671, 0x9f4b1675fcc2b477d6242f6b294ef15fb4e6f1cfe88197a23714a9b813f5bd81, .given, 297, 0, 145, 161, 162, 296, 3, 143⟩,
  ⟨⟨KzLaw.Acts.Z1900000288.«a1», "", none⟩, 35, 0xc7ba74860b4e59f841765380eb704f7d7ed0d81c1ea773eeafe2099943d20797, .differ, 190, 0, 0, 0, 0, 0, 0, 190⟩,
  ⟨⟨KzLaw.Acts.Z1900000288.«a16», "", none⟩, 363, 0xa7e0e88932b6ae0bac431c0e92deba04b3d064226d4aa6224acb96ad1c0618ab, .given, 338, 0, 176, 180, 181, 337, 0, 174⟩,
  ⟨⟨KzLaw.Acts.Z1900000288.«a19», "", none⟩, 389, 0xaa476bd37ae24e32326da02315d3c59e689941836d00a67061101a571c091563, .excepted, 216, 0, 137, 151, 152, 215, 0, 135⟩,
  ⟨⟨KzLaw.Acts.Z1900000288.«a35», "1", some 0⟩, 659, 0x3049e2f0a67ef1deb915962b7ad06aaa35f80212974deb94765567303fc243ee, .given, 698, 0, 407, 411, 412, 452, 140, 405⟩,
  ⟨⟨KzLaw.Acts.Z1900000293.«a2», "2", some 1⟩, 49, 0x1d1e657e8d2a42a5aa18a4787ad9245b80cd24d122ad0f03fad856f4ced0cd67, .differ, 193, 0, 3, 3, 3, 3, 3, 193⟩,
  ⟨⟨KzLaw.Acts.Z2000000322.«a1», "2", some 1⟩, 35, 0x1d1e657e8d2a42a5aa18a4787ad9245b80cd24d122ad0f03fad856f4ced0cd67, .differ, 193, 0, 3, 3, 3, 3, 3, 193⟩,
  ⟨⟨KzLaw.Acts.Z2000000333.«a2», "6", some 5⟩, 73, 0xa92868181b32baf69ae43cd4fdee85afd06fefde11c1d6c72e81a0ab3763640a, .differ, 193, 0, 3, 3, 3, 3, 3, 193⟩,
  ⟨⟨KzLaw.Acts.Z2000000333.«a9», "1", some 0⟩, 313, 0x1c9aa10bac3a52d235805a6654e8270855a021909dceede7644f0f15e1b1b06e, .excepted, 187, 0, 158, 172, 173, 186, 104, 156⟩,
  ⟨⟨KzLaw.Acts.Z2000000333.«a9», "3", some 2⟩, 321, 0xc934a7e92ae351616c708f9f12fd3421a71911f75187fb907f37a858b4318575, .given, 404, 0, 3, 17, 18, 209, 211, 403⟩,
  ⟨⟨KzLaw.Acts.Z2000000333.«a9», "6", some 11⟩, 339, 0xf08c2d764bca3171a27ee757557d1776e0f1467b0a5d7ea3ce9dfc3acb435125, .excepted, 206, 0, 122, 136, 137, 205, 3, 120⟩,
  ⟨⟨KzLaw.Acts.Z2000000333.«a9», "6", some 11⟩, 341, 0x5096e42d0b6ef05ffc7752cf27a81f8c92373a462080fd4ec2b93b404435859c, .excepted, 205, 0, 121, 135, 136, 204, 0, 119⟩,
  ⟨⟨KzLaw.Acts.Z2000000333.«a16», "1", some 0⟩, 535, 0x46e52c251216762ef2f1e57999dadd30358689482a7a8644d072bfaad6be6ba4, .given, 345, 0, 264, 268, 269, 344, 3, 262⟩,
  ⟨⟨KzLaw.Acts.Z2000000396.«a2», "2", some 1⟩, 141, 0x1d1e657e8d2a42a5aa18a4787ad9245b80cd24d122ad0f03fad856f4ced0cd67, .differ, 193, 0, 3, 3, 3, 3, 3, 193⟩,
  ⟨⟨KzLaw.Acts.Z2000000396.«a15», "3", some 2⟩, 465, 0xc5703d322181818f290f4ee418cd1623c9f00ddf1ce092fbc9ebc5b4511e13d8, .given, 250, 0, 149, 153, 154, 249, 3, 147⟩,
  ⟨⟨KzLaw.Acts.Z2000000396.«a19», "10", some 9⟩, 599, 0xfcecc587bf8e8a5f61cbbf41f07a0e68e19e05dfe0211901674b8d9bdc45b1cc, .given, 136, 0, 63, 67, 68, 135, 4, 61⟩,
  ⟨⟨KzLaw.Acts.Z2000000396.«a20», "4", some 5⟩, 621, 0x27969db5f5c689633893de5e97260d7ecccd8eb22b6abeead7841cb7de8bf5c4, .given, 258, 0, 175, 179, 180, 257, 3, 173⟩,
  ⟨⟨KzLaw.Acts.Z2000000396.«a22», "1", some 0⟩, 685, 0xc77d7f5b2f0aa52a149ee0edc516cf8eb223e3c1c40b518fc3ec9dcbe752229f, .fallback, 221, 0, 172, 176, 177, 220, 3, 170⟩,
  ⟨⟨KzLaw.Acts.Z2000000396.«a25», "3", some 2⟩, 735, 0x98e151e8a512d6d05af10113021ae4ac4fc96cf7a8c6a760065facd4125fd455, .fallback, 328, 0, 277, 281, 282, 327, 3, 275⟩,
  ⟨⟨KzLaw.Acts.Z2000000396.«a26», "4", some 5⟩, 761, 0xaf37456e0e0ad211d0322e56b417971cac531d7473f8497c8e1b799ba7697a4d, .fallback, 259, 0, 208, 212, 213, 258, 3, 206⟩,
  ⟨⟨KzLaw.Acts.Z2000000396.«a34», "1", some 0⟩, 865, 0x62d86b3aceb02a39fbcacf5f4c8b7e3ce7097907754b9f91ca0b092c85311c89, .given, 176, 0, 117, 131, 132, 175, 3, 115⟩,
  ⟨⟨KzLaw.Acts.Z2000000396.«a36», "5", some 4⟩, 913, 0xdb60435d6e3a7eb00e6e8ec3ad73ae7d76716cc3aebb23446569b930e3f40b9a, .given, 192, 0, 107, 111, 112, 191, 3, 105⟩,
  ⟨⟨KzLaw.Acts.Z2000000396.«a38», "3", some 7⟩, 943, 0xa1e01fceae5230c44bc22a1314707e996ce77f83c7ed5c33b4efc71fa68b589d, .given, 302, 0, 253, 257, 258, 301, 190, 251⟩,
  ⟨⟨KzLaw.Acts.Z2100000047.«a3», "2", some 1⟩, 157, 0xbfe79dad993bcbb7f7a52df5ff8982424772b3de6a0c93a2c3109b65760d854e, .differ, 195, 0, 3, 3, 3, 3, 3, 195⟩,
  ⟨⟨KzLaw.Acts.Z2100000047.«a5», "3", some 5⟩, 199, 0xa64ee8b356548721a478f2f4dd301f01b005d5f397163ac7675c633fa9f1af50, .excepted, 128, 0, 59, 73, 74, 127, 3, 57⟩,
  ⟨⟨KzLaw.Acts.Z2100000047.«a6», "3", some 2⟩, 207, 0xe010f14ae9562922f2b5a997bf6087b7982a22757316a27feb6d0290f7146ea9, .excepted, 317, 0, 245, 259, 260, 316, 3, 243⟩,
  ⟨⟨KzLaw.Acts.Z2100000057.«a2», "1", some 0⟩, 55, 0xdf463b8ecb8aa711656bf4ad7fee0eb4b776e76409fbaff40b18ecdbedadb7dd, .excepted, 246, 0, 185, 190, 191, 245, 0, 183⟩,
  ⟨⟨KzLaw.Acts.Z2100000057.«a4», "2", some 1⟩, 101, 0x319050cef449e4fdc53e7e15d393381e58b847a7e61f2f0f49b4eef239ab24fc, .priority, 297, 0, 3, 3, 3, 3, 3, 297⟩,
  ⟨⟨KzLaw.Acts.Z2100000057.«a7», "3", some 2⟩, 159, 0xecf72ed24b8e374918d096928300b1bc61f7954e1e8e1ea6c21ea11537cf300a, .excepted, 352, 0, 231, 236, 237, 351, 3, 229⟩,
  ⟨⟨KzLaw.Acts.Z2100000086.«a2», "2", some 1⟩, 127, 0xbfe79dad993bcbb7f7a52df5ff8982424772b3de6a0c93a2c3109b65760d854e, .differ, 195, 0, 3, 3, 3, 3, 3, 195⟩,
  ⟨⟨KzLaw.Acts.Z2100000097.«a2», "2", some 1⟩, 131, 0x1d1e657e8d2a42a5aa18a4787ad9245b80cd24d122ad0f03fad856f4ced0cd67, .differ, 193, 0, 3, 3, 3, 3, 3, 193⟩,
  ⟨⟨KzLaw.Acts.Z2100000097.«a11», "1", some 0⟩, 385, 0xb011499aac020312a4c4c35c883a28f27ef79ed1f4a638680b5e6e1b6607f310, .given, 478, 0, 354, 362, 363, 477, 3, 352⟩,
  ⟨⟨KzLaw.Acts.Z2100000097.«a18», "7", some 6⟩, 499, 0xf9fb5bd2bf788afc8fc224b2efc4aee47e78be076d2963f9f9e759cc937e1019, .excepted, 204, 0, 130, 144, 145, 203, 3, 128⟩,
  ⟨⟨KzLaw.Acts.Z2100000097.«a18», "9", some 8⟩, 507, 0x502a0000f873a3209c29af8b995a037e7524038809212d2f1cdd91a480ad0288, .excepted, 214, 0, 140, 154, 155, 213, 3, 138⟩,
  ⟨⟨KzLaw.Acts.Z2100000097.«a19», "4", some 3⟩, 517, 0x9824b68f530ab7c4693ceae19d3f4a11428a43a44a02d641239b406d67e60e21, .excepted, 274, 0, 202, 216, 217, 273, 3, 200⟩,
  ⟨⟨KzLaw.Acts.Z2100000097.«a26», "4", some 3⟩, 665, 0x70466be6f078d24da75b51e4d98b6e629a5e5f5f39e65e8d7db9bbf96fe3973a, .given, 215, 0, 185, 189, 190, 214, 3, 183⟩,
  ⟨⟨KzLaw.Acts.Z2200000122.«a2», "2", some 1⟩, 77, 0x1d1e657e8d2a42a5aa18a4787ad9245b80cd24d122ad0f03fad856f4ced0cd67, .differ, 193, 0, 3, 3, 3, 3, 3, 193⟩,
  ⟨⟨KzLaw.Acts.Z2200000166.«a3», "2", some 1⟩, 141, 0x1d1e657e8d2a42a5aa18a4787ad9245b80cd24d122ad0f03fad856f4ced0cd67, .differ, 193, 0, 3, 3, 3, 3, 3, 193⟩,
  ⟨⟨KzLaw.Acts.Z2200000172.«a2», "2", some 1⟩, 93, 0x1d1e657e8d2a42a5aa18a4787ad9245b80cd24d122ad0f03fad856f4ced0cd67, .differ, 193, 0, 3, 3, 3, 3, 3, 193⟩,
  ⟨⟨KzLaw.Acts.Z2200000172.«a11», "1", some 0⟩, 277, 0xd39b371f7af3b8c33af8b21446b02e0a51f6312409db47969a39e30b4be778c9, .fallback, 332, 0, 287, 291, 292, 331, 3, 285⟩,
  ⟨⟨KzLaw.Acts.Z2200000172.«a12», "1", some 0⟩, 301, 0xdb5cf9eb8a0f6699ff769d2b73280e20b66de80caaee4d62df0b4f040bf28d66, .fallback, 202, 0, 157, 161, 162, 201, 3, 155⟩,
  ⟨⟨KzLaw.Acts.Z2200000172.«a18», "2", some 1⟩, 375, 0x69ce049c0839c967feb32dd307d88843668cb6bdd18fc595124ac4063224fc4c, .given, 373, 0, 284, 288, 289, 372, 3, 282⟩,
  ⟨⟨KzLaw.Acts.Z2200000172.«a23», "4", some 9⟩, 443, 0xeaf6900c96e896f73e755d76fbac03a754df67e0af6e5b06f89d35612ceccf15, .given, 453, 0, 359, 363, 364, 452, 0, 357⟩,
  ⟨⟨KzLaw.Acts.Z2200000178.«a2», "2", some 1⟩, 77, 0x1d1e657e8d2a42a5aa18a4787ad9245b80cd24d122ad0f03fad856f4ced0cd67, .differ, 193, 0, 3, 3, 3, 3, 3, 193⟩,
  ⟨⟨KzLaw.Acts.Z2200000178.«a5», "3", some 6⟩, 127, 0x60f0e86448a7795766d44c73a1462188a4192e0c008afb3a87c07d390a34738f, .given, 172, 0, 85, 89, 90, 171, 3, 83⟩,
  ⟨⟨KzLaw.Acts.Z2200000178.«a13», "", none⟩, 351, 0xba423ac75c4c5bd766cd671b73dd09619bfc47ea4d05fe2ab973bdbd8401c943, .fallback, 232, 0, 189, 193, 194, 231, 0, 187⟩,
  ⟨⟨KzLaw.Acts.Z2200000178.«a14», "3", some 2⟩, 363, 0x835e737d5e2ac465cabec18c1b206a1c1eebeb72761c58fea888b2d72563ddc7, .given, 394, 0, 268, 272, 273, 393, 3, 266⟩,
  ⟨⟨KzLaw.Acts.Z2200000178.«a23», "3", some 17⟩, 643, 0x1172fd26dba852ba728875da70195090277d8623412d2da41d4b69897bd3d1c9, .excepted, 233, 0, 155, 169, 170, 232, 3, 153⟩,
  ⟨⟨KzLaw.Acts.Z2200000178.«a27», "2", some 1⟩, 721, 0x0b4261e26421d16bf0d08627fddcbfa8b43974965ad07193a0fbfeeb942c655c, .given, 415, 0, 0, 13, 14, 272, 277, 414⟩,
  ⟨⟨KzLaw.Acts.Z2200000178.«a29», "5", some 18⟩, 805, 0xefd2923530a872c4e5b0ca9e51a2502ed3860aeaf24926be1babc609d325624c, .given, 401, 0, 0, 4, 5, 167, 172, 400⟩,
  ⟨⟨KzLaw.Acts.Z2200000178.«a41», "5", some 4⟩, 1041, 0xee5b61f7290f5a27307dc6c9cc7bb56576fa313b56402861941548951900cd01, .given, 231, 0, 3, 7, 8, 96, 98, 230⟩,
  ⟨⟨KzLaw.Acts.Z2200000178.«a41», "6", some 5⟩, 1043, 0xd7bd69ee2390496dc986345903b3580fc3d77aacc9519c175015c794fc467260, .given, 152, 0, 3, 7, 8, 96, 98, 151⟩]
theorem checked : entries.all Occurrence.valid = true := by decide +kernel
theorem size : entries.length = 90 := by decide +kernel
theorem count : (entries.filter (·.kind.treaty)).length = 21 := by decide +kernel
end KzLaw.Exceptions.E39
