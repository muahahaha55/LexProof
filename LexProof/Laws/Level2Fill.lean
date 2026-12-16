import LexProof.Verify.Fill
import LexProof.Verify.Cases
import LexProof.Laws.Law44

/-!
# Level 2, step S2b: the content Nghị định 24/2020/NĐ-CP gives to the five open atoms of Luật 44

**BẢN NHÁP DO AI MÃ HÓA, CHƯA AI DUYỆT** (`status := .draft`). The atoms of the decree, the five fills and the
cases are an AI reading of Nghị định 24/2020 Điều 5 khoản 1–4 and Điều 6; source sentences are quoted in
`data/level2/alcohol-s2b.md`. Nothing here enters a conclusion until a reviewer accepts that sheet.

Construction: the situation table is `Law44.tS` followed by the decree's atoms (`tD2`); readers likewise. Each
open atom of `Law44` is replaced by a condition of the decree (`fills`), through `Norm.substAll`. By
`conflict_substAll_iff` the filled module is Luật 44 **restricted to the situations where the five links hold**.

Two fills are **partial**: the decree gives content only inside its stated scope, and outside it the atom stays
open (the fill reads the atom itself there).
-/

namespace LexProof.Level2.Fill

open LexProof
open LexProof.Laws

def status : ReviewStatus := .draft

private def src (s : String) : String := s!"Nghị định 24/2020/NĐ-CP {s}"

/-- Atoms of the decree (all `Bool`). -/
def tD2 : AtomTable :=
  [ { name := "nd24_tai_tro_tai_dia_diem_dai_hoi_giai_the_thao_khu_vuc_chau_luc_the_gioi_tai_viet_nam", source := src "Điều 5 khoản 1", domain := .bool }
  , { name := "nd24_phat_song_truc_tiep_tren_bao_noi_bao_hinh", source := src "Điều 5 khoản 1", domain := .bool }
  , { name := "nd24_kich_thuoc_khong_theo_quy_chuan_ky_thuat_quoc_gia", source := src "Điều 5 khoản 2 điểm a", domain := .bool }
  , { name := "nd24_cach_duoi_200m_toi_mam_non_pho_thong_cham_soc_vui_choi_cho_nguoi_chua_du_18", source := src "Điều 5 khoản 2 điểm b", domain := .bool }
  , { name := "nd24_cach_duoi_100m_toi_giao_duc_nghe_nghiep_dai_hoc", source := src "Điều 5 khoản 2 điểm b", domain := .bool }
  , { name := "nd24_ngoai_troi_dat_truoc_24_02_2020_hop_dong_con_hieu_luc", source := src "Điều 5 khoản 2 điểm b", domain := .bool }
  , { name := "nd24_canh_bao_co_mot_trong_ba_noi_dung", source := src "Điều 5 khoản 3 điểm a", domain := .bool }
  , { name := "nd24_canh_bao_dung_hinh_thuc_theo_phuong_tien", source := src "Điều 5 khoản 3 điểm b, c, d, đ", domain := .bool }
  , { name := "nd24_khong_hien_thi_truoc_khi_khai_bao_tuoi", source := src "Điều 5 khoản 4 điểm a", domain := .bool }
  , { name := "nd24_khong_lien_ket_toi_tai_khoan_trang_kenh_chua_du_18", source := src "Điều 5 khoản 4 điểm b", domain := .bool }
  , { name := "nd24_truc_tuyen_thuc_hien_truoc_24_02_2020_hop_dong_con_hieu_luc", source := src "Điều 5 khoản 4 điểm c", domain := .bool }
  , { name := "nd24_co_ung_dung_khai_bao_ten_tuoi_va_thong_tin_nguoi_mua", source := src "Điều 6 khoản 1", domain := .bool }
  , { name := "nd24_thong_tin_san_pham_khong_lien_ket_toi_tai_khoan_trang_kenh_chua_du_18", source := src "Điều 6 khoản 2", domain := .bool }
  , { name := "nd24_kiem_tra_tuoi_nguoi_nhan_hang_khi_nghi_ngo", source := src "Điều 6 khoản 3", domain := .bool } ]

def tS : AtomTable := Law44.tS ++ tD2
def rD2 : List ReaderSpec := tD2.zipIdx.map fun (a, j) => (a.name, Law44.tS.length + j, 1)
def rS : List ReaderSpec := Law44.rS ++ rD2

/-- Reader of a decree atom. -/
private def nd (j : Nat) : Cond := .sit (Law44.rS.length + j)
/-- Reader of a `Law44` reader, by name. -/
def lr (name : String) : Nat := Law44.rS.findIdx (fun r => r.1 == name)
private def l (name : String) : Cond := .sit (lr name)

/-- Rượu, bia dưới 5,5 độ: the reading `Law44` uses for the scope of Điều 12 (wine and beer have their own threshold atom). -/
private def lt55 : Cond :=
  .or (.and (l "loai_do_uong = rượu") (l "do_con_nguong_5_5 = dưới 5,5 độ"))
    (.and (l "loai_do_uong = bia") (l "do_con_bia_nguong_5_5 = dưới 5,5 độ"))
private def ruouLt15OrBia : Cond :=
  .or (.and (l "loai_do_uong = rượu") (l "do_con = dưới 15 độ")) (l "loai_do_uong = bia")

def openAtoms : List String :=
  [ "thuoc_truong_hop_ngoai_le_khac_theo_quy_dinh_chinh_phu_khung_gio_18_21"
  , "vi_pham_kich_thuoc_khoang_cach_tu_khuon_vien_co_so_lan_can"
  , "quang_cao_co_canh_bao_tac_hai_ruou_bia"
  , "co_he_thong_chan_loc_kiem_soat_tuoi_truy_cap"
  , "thuc_hien_bien_phap_ngan_nguoi_chua_du_18_tiep_can_mua_ruou_bia" ]

/-- The five fills, in the order of `openAtoms`. -/
def fills : List (Nat × Cond) :=
  [ -- Điều 5 khoản 1: «bao gồm các quảng cáo … của đơn vị tài trợ tại địa điểm diễn ra … đại hội thể thao, giải thi
    -- đấu thể thao quy mô khu vực, châu lục hoặc thế giới tổ chức tại Việt Nam được phát sóng trực tiếp»; read as
    -- the whole list (Q19). Rượu, bia dưới 5,5 độ: the same readers `Law44` uses for Điều 12.
    (lr (openAtoms[0]!), .and lt55 (.and (nd 0) (nd 1)))
  , -- Điều 5 khoản 2 (only «dưới 5,5 độ»; outside it the atom stays open): violation = size not per the national
    -- technical regulation, or closer than 200 m / 100 m; not a signboard; not an earlier contract still running.
    (lr (openAtoms[1]!), .or
      (.and lt55 (.and (.not (l "la_bien_hieu_cua_co_so_kinh_doanh_ruou_bia"))
        (.and (.or (nd 2) (.or (nd 3) (nd 4))) (.not (nd 5)))))
      (.and (.not lt55) (l (openAtoms[1]!))))
  , -- Điều 5 khoản 3 (rượu dưới 15 độ và bia; outside it the atom stays open): one of the three warnings, in the
    -- form required for the medium.
    (lr (openAtoms[2]!), .or (.and ruouLt15OrBia (.and (nd 6) (nd 7))) (.and (.not ruouLt15OrBia) (l (openAtoms[2]!))))
  , -- Điều 5 khoản 4: the system meets điểm a and điểm b, or the ad started before 24/02/2020 under a contract still
    -- running (điểm c).
    (lr (openAtoms[3]!), .or (.and (nd 8) (nd 9)) (nd 10))
  , -- Điều 6 khoản 1, 2, 3 (khoản 4, the deadline 30/6/2020 for sellers already active, is not encoded).
    (lr (openAtoms[4]!), .and (nd 11) (.and (nd 12) (nd 13))) ]

/-- Luật 44 with the five open atoms filled. -/
def norms : List Norm := Law44.norms.map (Norm.substAll fills)

/-- Every name used by a fill is a reader of `Law44`, and the fills target exactly the five open atoms. -/
theorem readers_found :
    ([lr "do_con_nguong_5_5 = dưới 5,5 độ", lr "do_con_bia_nguong_5_5 = dưới 5,5 độ", lr "loai_do_uong = rượu", lr "do_con = dưới 15 độ",
      lr "loai_do_uong = bia", lr "la_bien_hieu_cua_co_so_kinh_doanh_ruou_bia"] ++ openAtoms.map lr).all
      (· < Law44.rS.length) = true := by decide +kernel
theorem fills_target_open_atoms : fills.map (fun f => (rS[f.1]?.map (·.1))) = openAtoms.map some := by
  decide +kernel

/-- Exactly these norms change: the ones that read an open atom. -/
theorem changed :
    (Law44.norms.filter fun n => n.substAll fills != n).map (·.id) =
      ["Điều 12:12.3.c.ii", "Điều 12:12.3.d", "Điều 12:12.4", "Điều 12:12.5", "Điều 13:13.dan.12.3.c.ii",
       "Điều 13:13.dan.12.3.d", "Điều 13:13.dan.12.4", "Điều 13:13.dan.12.5", "Điều 16:16.3"] := by decide +kernel

/-- **Meaning of the fills.** Wherever the five links hold, the filled norms conflict exactly as Luật 44's do. -/
theorem conflict_iff_where_linked (π : Valuation Law44.tP) (s : Valuation tS)
    (h : ∀ f ∈ fills, Cond.Linked (atomsOf tS Law44.tP rS Law44.rP) π s f) (n₁ n₂ : Norm) :
    Conflict (atomsOf tS Law44.tP rS Law44.rP) (n₁.substAll fills) (n₂.substAll fills) π s ↔
      Conflict (atomsOf tS Law44.tP rS Law44.rP) n₁ n₂ π s :=
  conflict_substAll_iff h n₁ n₂

theorem silent : pfindings tS Law44.tP rS Law44.rP Law44.catalog norms = [] := by decide +kernel

/-- The filled norms. -/
def changedNorms : List Norm := norms.filter fun n => Law44.norms.all (· != n)

/-- No filled norm has a partner with the same act and a clashing modality (checked on act and modality only). -/
theorem changed_no_clashing_partner :
    changedNorms.all (fun n => norms.all fun m => !(n.act == m.act && Incompatible n.modality m.modality)) = true := by
  decide +kernel

/-- **So filling creates no conflict**: a filled norm conflicts with no norm of the module, at any point. The pairs
of unchanged norms are the pairs of `Law44`, whose conditions are untouched (`Law44.consistent` on its own table;
the merged table only adds atoms that those norms do not read — not restated as a theorem here). -/
theorem changed_never_conflict :
    ∀ n ∈ changedNorms, ∀ m ∈ norms, ∀ (π : Valuation Law44.tP) (s : Valuation tS),
      ¬ Conflict (atomsOf tS Law44.tP rS Law44.rP) n m π s := by
  intro n hn m hm π s hc
  have h := List.all_eq_true.mp changed_no_clashing_partner n hn
  have h2 := List.all_eq_true.mp h m hm
  obtain ⟨hact, -, -, hinc, -⟩ := hc
  simp [hact, hinc] at h2

theorem changed_ids : changedNorms.map (·.id) =
    ["Điều 12:12.3.c.ii", "Điều 12:12.3.d", "Điều 12:12.4", "Điều 12:12.5", "Điều 13:13.dan.12.3.c.ii",
       "Điều 13:13.dan.12.3.d", "Điều 13:13.dan.12.4", "Điều 13:13.dan.12.5", "Điều 16:16.3"] := by decide +kernel

/-! ## Cases: outcomes the law leaves open and the decree decides -/

private def no (ns : List String) : List (String × String) := ns.map (·, "sai")

/-- Every atom read by the advertising norms, at «sai», except those a case sets. -/
private def adBase : List (String × String) :=
  [("loai_do_uong", "bia"), ("do_con", "dưới 15 độ"), ("do_con_nguong_5_5", "dưới 5,5 độ"),
   ("do_con_bia_nguong_5_5", "dưới 5,5 độ")] ++
  no ["noi_dung_khuyen_khich_uong_ruou_bia", "noi_dung_ruou_bia_tao_truong_thanh_thanh_dat_than_thien_hap_dan_gioi_tinh",
    "su_dung_nguoi_chua_du_18_hoac_hinh_anh_trong_quang_cao", "phuong_tien_quang_cao_la_phuong_tien_giao_thong",
    "phuong_tien_quang_cao_la_bao_noi_bao_hinh", "trong_khung_gio_18_den_21_gio",
    "quang_cao_co_san_trong_chuong_trinh_the_thao_ban_quyen_tiep_song_truc_tiep_nuoc_ngoai",
    "phuong_tien_quang_cao_ngoai_troi", "co_so_lan_can_la_co_so_giao_duc", "co_so_lan_can_la_co_so_khu_vuc_cham_soc_vui_choi",
    "quang_cao_tren_moi_truong_dien_tu", "quang_cao_trong_chuong_trinh_hoat_dong_van_hoa_san_khau_dien_anh_the_thao",
    "quang_cao_tren_phuong_tien_quang_cao_ngoai_troi", "la_bien_hieu_cua_co_so_kinh_doanh_ruou_bia"]

private def adParams : List (String × String) :=
  no ["quang_cao_huong_den_tre_em_hssv_thanh_nien_phu_nu_mang_thai", "su_dung_yeu_to_danh_cho_tre_em_hoc_sinh_sinh_vien",
    "su_kien_phuong_tien_san_pham_danh_cho_nhom_dac_biet", "ngay_truoc_trong_ngay_sau_chuong_trinh_danh_cho_tre_em",
    "co_so_lan_can_danh_cho_nguoi_chua_du_18"]

/-- `set` overrides the base values of the keys it names. -/
private def with_ (base set : List (String × String)) : List (String × String) :=
  set ++ base.filter fun (k, _) => !set.any (·.1 == k)

/-- Atoms of the decree, all «sai» unless set. -/
private def ndBase : List (String × String) := no (tD2.map (·.name))
private def ndWarningOk : List (String × String) :=
  [("nd24_canh_bao_co_mot_trong_ba_noi_dung", "đúng"), ("nd24_canh_bao_dung_hinh_thuc_theo_phuong_tien", "đúng")]

private def mk (id desc : String) (sit : List (String × String)) (exp : CaseStatus) (clause quote : String) : Case :=
  { id := id, description := desc, situation := sit, params := adParams, act := "quang_cao_ruou_bia",
    expected := exp, clause := clause, quote := quote, kind := .positive, confidence := .medium,
    note := "AI soạn, chưa duyệt" }

private def tv : List (String × String) :=
  [("phuong_tien_quang_cao_la_bao_noi_bao_hinh", "đúng"), ("trong_khung_gio_18_den_21_gio", "đúng")]

def cases : List Case :=
  [ mk "F1" "Quảng cáo bia 4 độ của đơn vị tài trợ giải bóng đá châu Á tổ chức tại Việt Nam, phát trực tiếp trên truyền hình lúc 19 giờ, có cảnh báo đúng quy định."
      (with_ (adBase ++ ndBase) (tv ++ ndWarningOk ++ [("nd24_tai_tro_tai_dia_diem_dai_hoi_giai_the_thao_khu_vuc_chau_luc_the_gioi_tai_viet_nam", "đúng"), ("nd24_phat_song_truc_tiep_tren_bao_noi_bao_hinh", "đúng")]))
      .noNormApplies "Nghị định 24/2020 Điều 5 khoản 1" "bao gồm các quảng cáo rượu, bia của đơn vị tài trợ tại địa điểm diễn ra chương trình đại hội thể thao, giải thi đấu thể thao quy mô khu vực, châu lục hoặc thế giới tổ chức tại Việt Nam được phát sóng trực tiếp"
  , mk "F1b" "Như F1 nhưng phát lại, không phát trực tiếp."
      (with_ (adBase ++ ndBase) (tv ++ ndWarningOk ++ [("nd24_tai_tro_tai_dia_diem_dai_hoi_giai_the_thao_khu_vuc_chau_luc_the_gioi_tai_viet_nam", "đúng")]))
      .forbidden "Luật 44 Điều 12 khoản 3 điểm c" "trong thời gian từ 18 giờ đến 21 giờ hằng ngày"
  , mk "F2" "Biển quảng cáo bia 4 độ ngoài trời, cách cổng một trường đại học 80 m, có cảnh báo đúng quy định."
      (with_ (adBase ++ ndBase) (ndWarningOk ++ [("phuong_tien_quang_cao_ngoai_troi", "đúng"), ("co_so_lan_can_la_co_so_giao_duc", "đúng"), ("nd24_cach_duoi_100m_toi_giao_duc_nghe_nghiep_dai_hoc", "đúng")]))
      .forbidden "Nghị định 24/2020 Điều 5 khoản 2 điểm b" "tối thiểu 100m tính từ điểm đặt phương tiện quảng cáo đến ranh giới gần nhất của khuôn viên cơ sở giáo dục nghề nghiệp, cơ sở giáo dục đại học"
  , mk "F3" "Quảng cáo bia 4 độ trên truyền hình ngoài khung giờ cấm, có câu cảnh báo đúng nội dung nhưng chữ quá nhỏ (dưới 10% diện tích)."
      (with_ (adBase ++ ndBase) [("phuong_tien_quang_cao_la_bao_noi_bao_hinh", "đúng"), ("nd24_canh_bao_co_mot_trong_ba_noi_dung", "đúng")])
      .forbidden "Nghị định 24/2020 Điều 5 khoản 3 điểm c" "chiếm tối thiểu 10% diện tích quảng cáo" ]

/-- The same situations without the decree's atoms, against Luật 44 alone (the open atom left out). -/
def casesLaw44 : List Case :=
  cases.map fun c => { c with situation := c.situation.filter fun (k, _) => !(k.startsWith "nd24_") && !(openAtoms.contains k) }

/-- The two partial fills still read their open atom outside the decree's scope, so a fail-closed case must fix it.
Each case is therefore run with **every** value of those two atoms; the outcome must not depend on them. -/
def partialOpen : List String := [openAtoms[1]!, openAtoms[2]!]

def variants (c : Case) : List Case :=
  [("sai", "sai"), ("sai", "đúng"), ("đúng", "sai"), ("đúng", "đúng")].map fun (a, b) =>
    { c with id := s!"{c.id}[{a},{b}]", situation := (partialOpen[0]!, a) :: (partialOpen[1]!, b) :: c.situation }

def results : List CaseResult := (cases.flatMap variants).map (runCase tS Law44.tP rS Law44.rP norms)
def resultsLaw44 : List CaseResult := casesLaw44.map (runCase Law44.tS Law44.tP Law44.rS Law44.rP Law44.norms)

/-- With the decree's content, every case is decided as expected, whatever value the open atoms keep outside the
decree's scope. -/
theorem cases_pass : results.all (·.outcome == .pass) = true ∧ results.length = 16 := by decide +kernel

/-- Under Luật 44 alone the same situations cannot be decided: each needs the open atom the law leaves to the
Government (F1b needs the exception atom too: «không phát trực tiếp» says nothing about other exceptions). -/
theorem law44_alone_open : resultsLaw44.map (·.outcome) =
    [ .underspecified ["thuoc_truong_hop_ngoai_le_khac_theo_quy_dinh_chinh_phu_khung_gio_18_21", "vi_pham_kich_thuoc_khoang_cach_tu_khuon_vien_co_so_lan_can", "quang_cao_co_canh_bao_tac_hai_ruou_bia", "co_he_thong_chan_loc_kiem_soat_tuoi_truy_cap"]
    , .underspecified ["thuoc_truong_hop_ngoai_le_khac_theo_quy_dinh_chinh_phu_khung_gio_18_21", "vi_pham_kich_thuoc_khoang_cach_tu_khuon_vien_co_so_lan_can", "quang_cao_co_canh_bao_tac_hai_ruou_bia", "co_he_thong_chan_loc_kiem_soat_tuoi_truy_cap"]
    , .underspecified ["thuoc_truong_hop_ngoai_le_khac_theo_quy_dinh_chinh_phu_khung_gio_18_21", "vi_pham_kich_thuoc_khoang_cach_tu_khuon_vien_co_so_lan_can", "quang_cao_co_canh_bao_tac_hai_ruou_bia", "co_he_thong_chan_loc_kiem_soat_tuoi_truy_cap"]
    , .underspecified ["thuoc_truong_hop_ngoai_le_khac_theo_quy_dinh_chinh_phu_khung_gio_18_21", "vi_pham_kich_thuoc_khoang_cach_tu_khuon_vien_co_so_lan_can", "quang_cao_co_canh_bao_tac_hai_ruou_bia", "co_he_thong_chan_loc_kiem_soat_tuoi_truy_cap"] ] := by
  decide +kernel

end LexProof.Level2.Fill
