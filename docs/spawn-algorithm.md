# Spawn Algorithm (Smart Pattern-Based)

## 1. Goals
- Không random thuần túy
- Luôn có chain ≥ 3
- Thỉnh thoảng có chain 7–10 để tạo hứng thú
- Không để board quá dễ hoặc quá khó
- Điều chỉnh theo kỹ năng người chơi (hidden rating)

---

## 2. Board Initialization

### Step 1: Spawn tạm random theo weight
- 5–7 màu
- Weight tùy theo rarity

### Step 2: EvaluateBoard(board)
- Đếm số chain tiềm năng
- Đếm chain ≥ 3, ≥ 5, ≥ 7

### Step 3: Reroll nếu:
- Không có chain ≥ 3
- Quá nhiều chain ≥ 10 (giảm độ dễ)

---

## 3. Spawn After Clear

### Context-based spawn:
- Nếu người chơi combo tốt → giảm chain dài
- Nếu người chơi yếu → tăng chain dễ

### Pattern rules:
- Easy:
  - minChains3 = 5
  - minChains5 = 2
  - maxChains8 = 1

- Normal:
  - minChains3 = 3
  - minChains5 = 1
  - maxChains8 = 1

- Hard:
  - minChains3 = 2
  - minChains5 = 0
  - maxChains8 = 0

---

## 4. Hidden Difficulty Rating
- Tăng khi người chơi chơi tốt
- Giảm khi người chơi chơi yếu
- Ảnh hưởng:
  - Spawn pattern
  - Fever gauge requirement
  - Skill gauge requirement
  - Time extend frequency

---

## 5. Anti-Deadlock System
Nếu board không có chain ≥ 3:
- Shuffle board
- Hoặc spawn 1 pattern chain 3

---

## 6. Bomb & Skill Influence
- Nếu skill tạo bomb → tăng tỉ lệ bomb spawn
- Nếu skill clear nhiều → giảm chain dài để cân bằng
