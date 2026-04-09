# Skill List

## 1. Clear-type Skills

### ClearCircle
- Clear vùng tròn quanh điểm trung tâm
- Params:
  - radius: bán kính vùng clear
  - power: hệ số điểm

### ClearCross
- Clear hình chữ thập (ngang + dọc)
- Params:
  - width: độ rộng đường clear

### ClearHorizontal
- Clear 1 hàng ngang
- Params:
  - rowCount: số hàng clear

### ClearVertical
- Clear 1 cột dọc
- Params:
  - colCount: số cột clear

### ClearZigzag
- Clear theo đường zigzag
- Params:
  - length: độ dài zigzag

### ClearRandom
- Clear X tsum ngẫu nhiên
- Params:
  - count: số tsum clear

---

## 2. Transform-type Skills

### TransformToSelf
- Biến 1 loại Tsum thành Main Tsum
- Params:
  - count: số tsum biến đổi

### TransformRandom
- Biến random Tsum thành loại khác
- Params:
  - targetId: id Tsum mục tiêu

---

## 3. Time-type Skills

### AddTime
- Thêm thời gian vào trận
- Params:
  - seconds: số giây thêm

### SlowMotion
- Làm chậm thời gian trong X giây
- Params:
  - duration: thời gian hiệu lực

---

## 4. Bomb-type Skills

### CreateBomb
- Tạo bomb tại vị trí random
- Params:
  - count: số bomb

### CreateBigBomb
- Tạo bomb lớn (clear rộng hơn)
- Params:
  - radius: bán kính nổ

### CreateRainbowBomb
- Bomb clear toàn bộ 1 màu

---

## 5. Fever-type Skills

### FeverBoost
- Tăng fever gauge
- Params:
  - amount: lượng tăng

### InstantFever
- Kích hoạt fever ngay lập tức

---

## 6. Support-type Skills

### ScoreBoost
- Tăng điểm trong X giây
- Params:
  - multiplier: hệ số điểm
  - duration: thời gian

### ComboBoost
- Tăng combo multiplier
- Params:
  - multiplier: hệ số combo

### CoinBoost
- Tăng coin multiplier
- Params:
  - multiplier: hệ số coin

---

## 7. Special Skills

### MickeyPattern
- Clear theo hình đầu Mickey

### AutoChain
- Tự động tạo chain dài nhất trên board
