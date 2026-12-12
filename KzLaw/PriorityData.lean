import KzLaw.Kernel.Priority
import KzLaw.Acts.Z950002444_
import KzLaw.Acts.Z2600000258.S0
import KzLaw.Acts.Z1200000056.S0
import KzLaw.Acts.K2500000214.S0
import KzLaw.Acts.K1700000123.S0

/-! Generated from the pinned positions and bilingual evidence.
The least significant digit in base eight marks the first numbered position.
The heading dates and order are independently classified in Lean. -/
namespace KzLaw.PriorityData
open KzLaw.Priority
set_option maxRecDepth 15000
set_option maxHeartbeats 18000000

def records : List (String × EndDate × Nat) := [
  ("1", .march, 4681),
  ("1-1", .march, 19173961),
  ("2", .march, 84327972908386521673),
  ("2-1", .march, 585),
  ("3", .march, 2398793),
  ("4", .march, 9),
  ("4-1", .march, 585),
  ("5", .march, 0),
  ("5-1", .march, 741163824390115913),
  ("6", .march, 585),
  ("7", .march, 73),
  ("8", .march, 12152941675747802266549093122563150409),
  ("8-1", .march, 628292358729),
  ("9", .march, 585),
  ("10", .march, 73),
  ("10-1", .march, 0),
  ("11", .excluded, 0),
  ("11-1", .march, 1751423475275301552409539464552113515046948987027624521),
  ("11-2", .march, 1705448933106408269058633),
  ("12", .excluded, 0),
  ("13", .march, 2396745),
  ("13-1", .march, 1414788616326148885598999113),
  ("14", .march, 329),
  ("15", .march, 37449),
  ("16", .mixed, 628309136545),
  ("16-1", .march, 585),
  ("16-2", .march, 585),
  ("16-3", .mixed, 42129),
  ("17", .mixed, 14112073041),
  ("17-1", .march, 5669291642006534539678549458298985193084839512854246098883502040977993),
  ("17-2", .july, 2454267026),
  ("18", .march, 41),
  ("19", .march, 78536544841),
  ("20", .march, 27389376552148100248796908567116722838984090687148617),
  ("21", .march, 0),
  ("22", .excluded, 0),
  ("23", .march, 73),
  ("24", .march, 1227133513),
  ("25", .march, 0),
  ("26", .march, 2763295909750156961288777),
  ("27", .march, 628292358729),
  ("28", .march, 621),
  ("29", .march, 43175923254993805955913),
  ("30", .march, 203892527529422840151183714533042775719711305),
  ("31", .march, 3699385408197225),
  ("31-1", .july, 0),
  ("32", .march, 301641),
  ("33", .march, 73),
  ("34", .march, 427593621893384168068735219628992517750764264018761),
  ("34-1", .march, 11318308930609191123446698569),
  ("35", .march, 2396745),
  ("36", .march, 135112312859147218574704415305),
  ("36-1", .march, 674623783267092173677),
  ("37", .march, 0),
  ("38", .march, 37449),
  ("39", .march, 1227133513),
  ("40", .march, 10540996613548315209),
  ("40-1", .january, 4244365848978446656796997339),
  ("40-2", .january, 57521883),
  ("40-3", .january, 15079016609499),
  ("40-4", .january, 530545731122305832099624667),
  ("40-5", .march, 19173961),
  ("41", .march, 0),
  ("42", .march, 2396745),
  ("42-1", .march, 2396745),
  ("43", .march, 77),
  ("44", .march, 37449),
  ("45", .march, 299593),
  ("45-1", .march, 176848577040768610699874889),
  ("45-2", .march, 37449),
  ("46", .march, 1317624576693539401),
  ("47", .excluded, 0),
  ("47-1", .march, 353414451785),
  ("47-2", .march, 37449),
  ("48", .march, 1668952563031950427665545927365193),
  ("48-1", .july, 329406144173384850),
  ("49", .excluded, 0),
  ("50", .mixed, 120459748823417860257680938993976089401785910243961452526920046665),
  ("51", .march, 84327972908386521673),
  ("52", .excluded, 0),
  ("52-1", .march, 0),
  ("52-2", .march, 585),
  ("52-3", .march, 73),
  ("52-4", .march, 9),
  ("52-5", .march, 5026338869833),
  ("52-6", .march, 1227133513),
  ("52-7", .march, 0),
  ("52-8", .march, 1227133545),
  ("52-9", .march, 19173961),
  ("52-10", .march, 4681),
  ("52-11", .march, 299593),
  ("52-12", .march, 1227133513),
  ("52-13", .march, 0),
  ("52-14", .march, 1317624576693555785),
  ("52-15", .march, 321685687669321),
  ("52-16", .march, 78536544841),
  ("52-17", .march, 1227133513),
  ("53", .march, 0),
  ("54", .march, 2889),
  ("54-1", .march, 9),
  ("55", .march, 9),
  ("56", .march, 9),
  ("57", .march, 5026347275081),
  ("58", .excluded, 0),
  ("59", .excluded, 0),
  ("59-1", .july, 0),
  ("59-2", .july, 18),
  ("59-3", .july, 41175768021673106),
  ("60", .march, 2396745),
  ("60-1", .march, 299593),
  ("61", .march, 0),
  ("61-1", .march, 9),
  ("61-2", .march, 5026405978697),
  ("61-3", .excluded, 0),
  ("61-4", .march, 628292358729),
  ("61-5", .march, 9817068105),
  ("61-6", .july, 2454267026),
  ("61-7", .july, 38347922),
  ("61-8", .july, 10793980532273474774162),
  ("61-9", .july, 306783378),
  ("61-10", .july, 157073089682),
  ("61-11", .july, 2635249153387078802),
  ("61-12", .july, 38347922),
  ("61-13", .july, 80421421917330),
  ("62", .july, 87210),
  ("63", .july, 9362),
  ("64", .july, 18),
  ("65", .july, 18),
  ("66", .july, 18),
  ("67", .july, 146),
  ("67-1", .july, 4793490),
  ("68", .march, 9),
  ("68-1", .march, 9),
  ("69", .march, 628300747337),
  ("70", .march, 0),
  ("71", .march, 585),
  ("72", .march, 9),
  ("73", .march, 1227133545),
  ("73-1", .excluded, 0),
  ("74", .march, 41),
  ("74-1", .march, 4681),
  ("74-2", .march, 628292358729),
  ("74-3", .march, 78536544841),
  ("74-4", .march, 153391689),
  ("74-5", .march, 2573485501354569),
  ("75", .march, 6729),
  ("76", .excluded, 0),
  ("76-1", .march, 0),
  ("77", .march, 0),
  ("78", .march, 9)]

theorem all_dates : Acts.Z950002444_.act.arts.map record = records := by decide +kernel

structure Entry where
  site : Loc
  category : Bucket
  line : Nat
  ru : Nat
  kk : Nat

structure Schedule where
  rule : Rule
  lead : Loc
  first : Nat
  entries : List Entry

def Schedule.valid (s : Schedule) : Bool :=
  s.lead.inForce && (s.entries.map (·.category) == order s.rule) &&
  (s.entries.map (·.category)).eraseDups.length == s.entries.length &&
  s.entries.zipIdx.all fun (e,i) =>
    e.site.inForce && e.site.art.act == s.lead.art.act && e.site.art.num == s.lead.art.num &&
    e.line == s.first + 2 * (i+1) && e.ru != 0 && e.kk != 0

noncomputable def schedules : List Schedule := [
  ⟨.oldBank, ⟨Acts.Z950002444_.«a34», "7-1", some 25⟩, 2459, [
    ⟨⟨Acts.Z950002444_.«a34», "7-1/1", some 26⟩, .overduePrincipal, 2461, 0xcc8216c277d3075ae241dadf2aa9dbf5c03a35060e634dc65c810b6cfc4a7205, 0x268491caa33f5cc154fb053b0b302abda46b1cf540dad6788fae608b91652806⟩,
    ⟨⟨Acts.Z950002444_.«a34», "7-1/2", some 27⟩, .overdueInterest, 2463, 0x0dd524f06c837d3097a4775d033d2b6d855941acd411cd096351a27776710c75, 0x18963348e55115cf2314e45cfd8435f5e57ac1abdeeefb77d8d7a5560b9d3aa9⟩,
    ⟨⟨Acts.Z950002444_.«a34», "7-1/3", some 28⟩, .penalty, 2465, 0x4908fec4cb1ef275b84380fafd7e7c87f3bda1075720097db8c3361011849b35, 0x3437dc14bbe015d348ebaeda42d50ed2cfe2e004c388a88fcf92f8c98b499bb7⟩,
    ⟨⟨Acts.Z950002444_.«a34», "7-1/4", some 29⟩, .principal, 2467, 0xeb0c66de3fd58d6a132fc3e815a42ee0242236b0bf04863041656d821eb76a4e, 0xc527e60a33a929d5b775e341f3a1b886916d373bca4f183dbb2930ab66685eaf⟩,
    ⟨⟨Acts.Z950002444_.«a34», "7-1/5", some 30⟩, .interest, 2469, 0x3b21ce70d9371ecc793a5fa224d55f64adc59066a2528b0dc000ed70d6daff26, 0x8b2b59d8ba0d8a43dcfd1aa9b6f07a2cd47f3aaeb60a1b8f8b660e7e0e590826⟩,
    ⟨⟨Acts.Z950002444_.«a34», "7-1/5-1", some 31⟩, .overdueFees, 2471, 0x22c4be92cae29f4097a56781a6fa1dcd5fe063bc859b59cdd6de42e0534ae657, 0xf0da38c64c438a86bb2bb78d3e3658db5e8bb6164f5da4e9b3fc5e4761c09414⟩,
    ⟨⟨Acts.Z950002444_.«a34», "7-1/6", some 32⟩, .costs, 2473, 0xf134db232b6dfcbe435d20837ef9707815e6fb8a3848485040544da92ef7ec93, 0x3c22982c125c4a33d724beb74c7c3443d761bbedcd82a34fbc5d2ad3625b88f6⟩]⟩,
  ⟨.oldLate, ⟨Acts.Z950002444_.«a34», "7-1", some 25⟩, 2475, [
    ⟨⟨Acts.Z950002444_.«a34», "7-1/1", some 33⟩, .overduePrincipal, 2477, 0xcc8216c277d3075ae241dadf2aa9dbf5c03a35060e634dc65c810b6cfc4a7205, 0x268491caa33f5cc154fb053b0b302abda46b1cf540dad6788fae608b91652806⟩,
    ⟨⟨Acts.Z950002444_.«a34», "7-1/2", some 34⟩, .overdueInterest, 2479, 0x0dd524f06c837d3097a4775d033d2b6d855941acd411cd096351a27776710c75, 0x18963348e55115cf2314e45cfd8435f5e57ac1abdeeefb77d8d7a5560b9d3aa9⟩,
    ⟨⟨Acts.Z950002444_.«a34», "7-1/3", some 35⟩, .principal, 2481, 0x3fd1b806d0dbd025ede48e7bc969ac45b9452b8e4e7498802878a49bfe3bce18, 0xfb16d932b37f01cc613323083f408a9edf607907cfd0a2e0dff99aeed1d4b1c4⟩,
    ⟨⟨Acts.Z950002444_.«a34», "7-1/4", some 36⟩, .interest, 2483, 0x6824d6dac17d90791018adcf4fede292745ab038d97729f66084522a54bb30ad, 0x2b03413d978dc109b8aeeebbbfea39fabe62129c71bcea773c47a989e86944b2⟩,
    ⟨⟨Acts.Z950002444_.«a34», "7-1/5", some 37⟩, .penalty, 2485, 0xaaab7c5cb4bc5fa11a0d6d21fb86700c766bf41ef43203911d08c7949e681dce, 0xa05cc0d17ab93de7fa4e06fec069f5a60f24eb54e65ebaa9dd0db002374f7137⟩,
    ⟨⟨Acts.Z950002444_.«a34», "7-1/5-1", some 38⟩, .fees, 2487, 0xaad3700dd6a8622b8fdbb7432bb1bde8b9c7178f2c696af15fa808ccfacd4369, 0xab83825312fab36b2b4b712be41ea0bf377a7765addec612abef7d3934368bb4⟩,
    ⟨⟨Acts.Z950002444_.«a34», "7-1/6", some 39⟩, .costs, 2489, 0xf134db232b6dfcbe435d20837ef9707815e6fb8a3848485040544da92ef7ec93, 0x3c22982c125c4a33d724beb74c7c3443d761bbedcd82a34fbc5d2ad3625b88f6⟩]⟩,
  ⟨.oldMortgage, ⟨Acts.Z950002444_.«a34-1», "10", some 13⟩, 2589, [
    ⟨⟨Acts.Z950002444_.«a34-1», "10/1", some 14⟩, .overdueInterest, 2591, 0x3cc40112768d5ab0087163568fb6a6efd2f1a191c5d63f8a23f200db8b772f41, 0x614a87f540239db2244e414c404feda3528b8df616857f15ab5fd0d50a105211⟩,
    ⟨⟨Acts.Z950002444_.«a34-1», "10/2", some 15⟩, .overdueFees, 2593, 0xa62e9c35e8b62e50909171a5ce8c9aeb17e71aea8c1e909dbbd4b953a6094293, 0x22c9bb55695fad3a30905641bb7874bd97dfe1302cab7090208231a114e5bc95⟩,
    ⟨⟨Acts.Z950002444_.«a34-1», "10/3", some 16⟩, .penalty, 2595, 0x4908fec4cb1ef275b84380fafd7e7c87f3bda1075720097db8c3361011849b35, 0x398955bc919dc48d60c4e947e2d58a073d3470240d66c8c85c9609a25bba30be⟩,
    ⟨⟨Acts.Z950002444_.«a34-1», "10/4", some 17⟩, .interest, 2597, 0x6824d6dac17d90791018adcf4fede292745ab038d97729f66084522a54bb30ad, 0x2b03413d978dc109b8aeeebbbfea39fabe62129c71bcea773c47a989e86944b2⟩,
    ⟨⟨Acts.Z950002444_.«a34-1», "10/5", some 18⟩, .fees, 2599, 0xe71bbd8dc8cf8b5e38b9f46837bd0040499048242002c7558e870715f892e49e, 0xed7a033feee5ee69c281d5457d8f8227a81d5d29c632461eac705f04ef016226⟩,
    ⟨⟨Acts.Z950002444_.«a34-1», "10/6", some 19⟩, .costs, 2601, 0x6c7841d52118d8da2e410400ce98938b471808f54b97e1b1dbf9569d2a3b2b88, 0x03e28558c03907cecdee67852a6d307e0a0a67130b0cd9b951350d729149bd2e⟩,
    ⟨⟨Acts.Z950002444_.«a34-1», "10/7", some 20⟩, .overduePrincipal, 2603, 0x9417da12faf8d7229e67285a886a2e795a795a8ea13e5249e4b494c49f845758, 0x59dee5953a65f4149144e4d45d761e0443953c451598af8c57b0a08e29e2412f⟩,
    ⟨⟨Acts.Z950002444_.«a34-1», "10/8", some 21⟩, .principal, 2605, 0xba064273036b3e7da9757c7a0bd995827b21280500fc38fd6f8561c2b5667d1e, 0xd22718837a928789546c495b5e416102779067ccb477ab9dff70d1c07d013ae1⟩]⟩,
  ⟨.newBank, ⟨Acts.Z2600000258.«a58», "20", some 27⟩, 2667, [
    ⟨⟨Acts.Z2600000258.«a58», "20/1", some 28⟩, .overduePrincipal, 2669, 0xcc8216c277d3075ae241dadf2aa9dbf5c03a35060e634dc65c810b6cfc4a7205, 0x268491caa33f5cc154fb053b0b302abda46b1cf540dad6788fae608b91652806⟩,
    ⟨⟨Acts.Z2600000258.«a58», "20/2", some 29⟩, .overdueInterest, 2671, 0x0dd524f06c837d3097a4775d033d2b6d855941acd411cd096351a27776710c75, 0x18963348e55115cf2314e45cfd8435f5e57ac1abdeeefb77d8d7a5560b9d3aa9⟩,
    ⟨⟨Acts.Z2600000258.«a58», "20/3", some 30⟩, .penalty, 2673, 0xfad4509fb7ffdde126cb34142a4b4b390ebbb59ef540289bf8104fb8fc001386, 0x9ed99416bc363ce93ebed1525e58d7578efd5957e6ca3acc5719ad8dae402d13⟩,
    ⟨⟨Acts.Z2600000258.«a58», "20/4", some 31⟩, .principal, 2675, 0xeb0c66de3fd58d6a132fc3e815a42ee0242236b0bf04863041656d821eb76a4e, 0xc527e60a33a929d5b775e341f3a1b886916d373bca4f183dbb2930ab66685eaf⟩,
    ⟨⟨Acts.Z2600000258.«a58», "20/5", some 32⟩, .interest, 2677, 0x3b21ce70d9371ecc793a5fa224d55f64adc59066a2528b0dc000ed70d6daff26, 0x8b2b59d8ba0d8a43dcfd1aa9b6f07a2cd47f3aaeb60a1b8f8b660e7e0e590826⟩,
    ⟨⟨Acts.Z2600000258.«a58», "20/6", some 33⟩, .overdueFees, 2679, 0xde0fd4dc5e3c56d0064ce45fdbee825ddbe4df4ade4bf1d0d1cff36f73613ec8, 0xafe521d0269ca616d4c1e699eda6e7add4688c7f2d408dd0fc0287c82609e9d5⟩,
    ⟨⟨Acts.Z2600000258.«a58», "20/7", some 34⟩, .costs, 2681, 0x726d4e624661cfdc965789855605e907596955d09f76c529309631bc8ead94d3, 0x4821bbdc08ba895b92aec51b5cc20dfdbf145ae3da94316d2e031dc2d3496504⟩]⟩,
  ⟨.micro, ⟨Acts.Z1200000056.«a6», "1-1", some 1⟩, 393, [
    ⟨⟨Acts.Z1200000056.«a6», "1-1/1", some 2⟩, .overduePrincipal, 395, 0xcc8216c277d3075ae241dadf2aa9dbf5c03a35060e634dc65c810b6cfc4a7205, 0x268491caa33f5cc154fb053b0b302abda46b1cf540dad6788fae608b91652806⟩,
    ⟨⟨Acts.Z1200000056.«a6», "1-1/2", some 3⟩, .overdueInterest, 397, 0x0dd524f06c837d3097a4775d033d2b6d855941acd411cd096351a27776710c75, 0x18963348e55115cf2314e45cfd8435f5e57ac1abdeeefb77d8d7a5560b9d3aa9⟩,
    ⟨⟨Acts.Z1200000056.«a6», "1-1/3", some 4⟩, .penalty, 399, 0x4051819760b2b62eaf2e887fa8862223921b73e5ce6f1deb3dfd30f92fa16e99, 0xd78b5a66fb553595c564b237e10a51a00c68c1266f7b23ce83a2738bb420f9ef⟩,
    ⟨⟨Acts.Z1200000056.«a6», "1-1/4", some 5⟩, .principal, 401, 0xeb0c66de3fd58d6a132fc3e815a42ee0242236b0bf04863041656d821eb76a4e, 0xd7e86e574c0aeead00f2e0b1af2aab6bc8b28b2f015c463b94167a802f0dd309⟩,
    ⟨⟨Acts.Z1200000056.«a6», "1-1/5", some 6⟩, .interest, 403, 0x3b21ce70d9371ecc793a5fa224d55f64adc59066a2528b0dc000ed70d6daff26, 0x8b2b59d8ba0d8a43dcfd1aa9b6f07a2cd47f3aaeb60a1b8f8b660e7e0e590826⟩,
    ⟨⟨Acts.Z1200000056.«a6», "1-1/6", some 7⟩, .costs, 405, 0x836687f8cc1c6a3e09638d771b649482d716d5b5fb83033934f92ff91af12c84, 0xfa366e122aeebb811f58ab824e9a05dd9364bec1f5ab07cffceea54f9b120aee⟩]⟩,
  ⟨.taxDebt, ⟨Acts.K2500000214.«a62», "10", some 23⟩, 2059, [
    ⟨⟨Acts.K2500000214.«a62», "10/1", some 24⟩, .tax, 2061, 0x34be972c79c24abdf8623caefaa8f21c5d067de1a50d842ae1d73ede0aad11fe, 0x719964a9f549c098be7f0d52c540bf1abe7c178d7e045d8b102d9d3707ba1b9d⟩,
    ⟨⟨Acts.K2500000214.«a62», "10/2", some 25⟩, .lateCharge, 2063, 0xdf9b9ef4fda41962d93edf3e2bc39f0a4d741327f3150c547b907210000c0f14, 0x0e5325621cf07d0b751a6343cc12434d80101ef25939ce41083173c67e405646⟩,
    ⟨⟨Acts.K2500000214.«a62», "10/3", some 26⟩, .fine, 2065, 0x182c755150264a7b228e3ea0b19a5edea2fdece89f0a71b5a69fb7d30b30cd88, 0xc89fd0cb4da449cf39d1543f6ce9d383410deb4acd5b706e2736ee3aea47c34a⟩]⟩,
  ⟨.customsDebt, ⟨Acts.K1700000123.«a120», "", none⟩, 3553, [
    ⟨⟨Acts.K1700000123.«a120», "0/1", some 0⟩, .customs, 3555, 0x5ba52142af3687cad35e247fd3c93d4a340130cee3525567f121d2a110354233, 0x7d81e667b2f042fd252d3ca7871628570901429d6c93954a30524e29b9c9b991⟩,
    ⟨⟨Acts.K1700000123.«a120», "0/2", some 1⟩, .lateCharge, 3557, 0x73d044a7573c3d1a667e1d55221a0bed0f3814e8bfb42e101339ca7329abbf64, 0xc070d6ce7deb1fc62a2ad0c0db3b7c82ff85ef0a6d6cd145669944761b234b41⟩]⟩]

noncomputable def context : List (Loc × Nat × Nat × Nat) := [
  (⟨Acts.Z1200000056.«a6», "1-1", some 1⟩, 407, 0x896cb71723d71b54f18a1d31fc0d058f0f427c26a486f66e1ce22dda27d465a0, 0x60c581febcd4df60696de6cc16690f6c5b72febc4ea44c5e11fbcda0427323e6),
  (⟨Acts.Z2600000258.«a135», "1", some 0⟩, 5855, 0x9bcbda014c4ab996549d256798335424dc73ba224d1006767273ffe847bbb051, 0xd782255b269655e221ffa956a04c99f6fff91145405e2beb125eb074b3eddfb2),
  (⟨Acts.Z2600000258.«a135», "1/1", some 1⟩, 5857, 0x43331fea424038ad062deda56a024dc02cbf780e6c01938106ab9953936017d4, 0x983044b83822df5e2cc164621e10496f5974d744100320b9dea4a3f6667b943a),
  (⟨Acts.Z2600000258.«a135», "1/2", some 2⟩, 5859, 0x672dffad2b708e2e50a5e13cee2b7d4005271df4cea1bb92f10603404e39d60a, 0x952548042e2017f8bdfe0c1c65fb0e1ad09508b07d6a637c1fa75666538df8cd),
  (⟨Acts.Z2600000258.«a135», "1/3", some 3⟩, 5861, 0xe4f1591f804c6fe61fc54413dd71d4e77d51bc5d97f82c95326fb01a7961c646, 0xf106cbbfac10208cd40ae411bda0342dfb7d6ad59db4e1c79aa43e26c4a13301),
  (⟨Acts.Z2600000258.«a135», "1/4", some 4⟩, 5863, 0x1da3c137ce96ccc5932bc107588dde871a920686c4fe9743608dd5410c9eb01a, 0x382c6396def1c717f119417ed29a68b32c8b19b4527dbe520b59c2d84ace1ce3),
  (⟨Acts.Z2600000258.«a135», "5", some 11⟩, 5913, 0x4e8a998508c232e1c6d2ee33df82bc0a6fc70b8f060bcb382d5d22dd54545ea5, 0x0374cace5b3dd8753d90b75c00c347f23a52e03ba6c128e90a192741f063da50),
  (⟨Acts.Z2600000258.«a135», "5/1", some 12⟩, 5915, 0xd5a1a325a22efe5a574df3d637d9ddefca5d733691a87be23ef7cfe625d527ea, 0xecd93f2b48fc463be7edabfeb81a5ee5c703b0983578fee2498fb1a56a175392),
  (⟨Acts.Z2600000258.«a135», "5/2", some 13⟩, 5917, 0x9c07f3766d513fa35601b9c2bebbb484704ea8e76cc8bd6e37536f980d5d5a57, 0x55f0f523e6f9533e83ab5f7ee70306c17c161ddda8e2b268b5d63afd56745d80),
  (⟨Acts.Z2600000258.«a135», "6", some 20⟩, 5939, 0xd07fadb6fe8217e9031deff929ac7d19e3127f055e437d464b33931f0087ce2a, 0xd0f69b284b08987d93723095ad89fa9f21a261e84f4bd02e889a61bf952cf453),
  (⟨Acts.Z2600000258.«a135», "6/1", some 21⟩, 5941, 0x67388700362bbcee45169fe5ae6ed7f2353df2dd74f79896339f110b45c32a1f, 0x4d57fb953662a5e3a174222f1115aa2ca9b3a14be7b0cd13cf20ea21694f30df),
  (⟨Acts.Z2600000258.«a135», "6/2", some 22⟩, 5943, 0xa28f58272abfe6840ffcb547dcb3f8122a25167042dea510a24c8ca3901a9aab, 0x5e4e37dbe0f12340ecd126bbd64afd457c03f05e2a0e398475310da745d1cb49),
  (⟨Acts.Z2600000258.«a58», "18", some 25⟩, 2657, 0x22f0e6d200e1b41980025e52bb51aac1c471e2487533a4a5bfedaf4f6dbe4c79, 0xc2d1c77ac58a90ce2e3f826f1be7f84d06da004cd46f11af55c845f30de98f14),
  (⟨Acts.Z2600000258.«a58», "18", some 25⟩, 2659, 0x19173fa2780c66d3d0b9735004e2131a966b602cce39d75da4a799aa5cc51fc6, 0x5f6428dcba267ad46a2d8ed3d54ae7149fa07229d4508c07fde172e965975e87),
  (⟨Acts.Z2600000258.«a58», "18", some 25⟩, 2661, 0x3efd33b9a87d0d8dbc6f6503bb89faf8288be678d3ccbf19429a5e4e37e6b66a, 0x6cb4f48c1d87dea2bfff535d23bbf245ee43d359ca9b0d0b5ba0eff5b643d686),
  (⟨Acts.Z2600000258.«a58», "19", some 26⟩, 2663, 0x1cd3b2f3c3c33bc3faf140361579d4bf4ce0784b2a5bca49dc20f2d0a054609d, 0x023ab4586819c71bcf8c13e584467a34694134b889aa70521ab848e470dd2b78),
  (⟨Acts.Z2600000258.«a58», "19", some 26⟩, 2665, 0x5116bc64c360decd604ae12f022f182a160d909b5bd75dcb472365b8942134bb, 0x2cf2108edaffa039d1985026e9f867edbd72e5f8b34774023ac34741acffde16),
  (⟨Acts.Z2600000258.«a60», "3", some 6⟩, 2731, 0x4f49f62cfaed118ca17f45bdf6e574e6a270955441bda174bae91839c36a9724, 0x21980f3c07feabde931d3c4d57fba18029597358be0f2a4a118dbcf47939fb58)]

theorem bound : schedules.all Schedule.valid = true ∧
    schedules.map (·.rule) = [.oldBank,.oldLate,.oldMortgage,.newBank,.micro,.taxDebt,.customsDebt] ∧
    context.all (fun (site,line,ru,kk) => site.inForce && line > 0 && ru != 0 && kk != 0) = true := by
  decide +kernel

end KzLaw.PriorityData
