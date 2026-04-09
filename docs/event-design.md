# Event Design Document

## 1. Overview
Event là hệ thống nội dung theo thời gian, giúp người chơi quay lại game thường xuyên, tạo cảm giác mới mẻ và thúc đẩy tiến trình (progression). Mỗi event có:
- Thời gian diễn ra
- Luật chơi riêng
- Phần thưởng riêng
- Mission riêng (nếu cần)
- Tương tác với Tsum đặc biệt (nếu có)

Event được thiết kế để:
- Tăng retention (người chơi quay lại mỗi ngày)
- Tăng engagement (chơi nhiều trận hơn)
- Tăng giá trị Tsum (đặc biệt là Tsum mới)
- Tạo cảm giác “live game” như Tsum Tsum thật

---

## 2. Event Types

### 2.1. Score Challenge Event
**Mục tiêu:** đạt điểm cao nhất trong thời gian event  
**Đặc điểm:**
- Người chơi thi điểm cao
- Có bảng xếp hạng (local hoặc global)
- Mỗi người chơi có 3–5 lượt miễn phí mỗi ngày
- Có thể mua thêm lượt (optional)
- Tsum mới thường có bonus điểm

**Phần thưởng:**
- Coin
- Tsum shards
- Icon / badge
- Tsum giới hạn (nếu muốn)

---

### 2.2. Bingo Event
**Mục tiêu:** hoàn thành bảng 5×5 nhiệm vụ  
**Đặc điểm:**
- 25 ô nhiệm vụ
- Hoàn thành theo hàng/cột/chéo để nhận thưởng lớn
- Nhiệm vụ đa dạng:
  - Clear 50 tsum màu đỏ
  - Clear 10 bomb
  - Score ≥ 500,000
  - Dùng skill 10 lần

**Phần thưởng:**
- Coin
- Item tăng skill
- Tsum shards
- Tsum đặc biệt (nếu hoàn thành toàn bộ)

---

### 2.3. Story Event (Adventure Map)
**Mục tiêu:** vượt qua từng node trên bản đồ  
**Đặc điểm:**
- Map gồm 10–30 node
- Mỗi node là 1 trận với rule đặc biệt:
  - Fever nhanh hơn
  - Bomb mạnh hơn
  - Tsum spawn theo pattern đặc biệt
- Có cutscene đơn giản (optional)

**Phần thưởng:**
- Coin
- EXP boost
- Tsum shards
- Unlock Tsum mới

---

### 2.4. Coin Event
**Mục tiêu:** kiếm coin càng nhiều càng tốt  
**Đặc điểm:**
- Coin drop tăng 150–300%
- Bomb cho coin nhiều hơn
- Skill coin-boost mạnh hơn

**Phần thưởng:**
- Coin
- Item nâng cấp Tsum

---

### 2.5. Limited Tsum Event
**Mục tiêu:** quảng bá Tsum mới  
**Đặc điểm:**
- Tsum mới có bonus:
  - +10% score
  - +20% skill charge
  - +20% coin
- Mission yêu cầu dùng Tsum mới
- Gacha tăng tỉ lệ ra Tsum mới (optional)

**Phần thưởng:**
- Tsum shards
- Item nâng cấp skill
- Icon đặc biệt

---

### 2.6. Boss Event
**Mục tiêu:** gây damage lên boss bằng cách clear Tsum  
**Đặc điểm:**
- Boss có HP chung cho toàn server hoặc cá nhân
- Clear Tsum gây damage
- Bomb gây damage lớn
- Skill gây damage đặc biệt
- Boss có phase:
  - Phase 1: dễ
  - Phase 2: spawn khó hơn
  - Phase 3: boss phản công (giảm thời gian, tăng fever gauge requirement)

**Phần thưởng:**
- Coin
- Tsum shards
- Boss-exclusive Tsum
- Badge

---

## 3. Event Flow

### 3.1. Start Event
- Server bật flag event
- Client nhận thông báo
- UI hiển thị banner event

### 3.2. During Event
- Người chơi hoàn thành mission
- Nhận phần thưởng theo milestone
- Nếu có leaderboard → cập nhật theo trận

### 3.3. End Event
- Server tổng kết
- Gửi phần thưởng qua mailbox
- Tắt flag event

---

## 4. Event Rewards

### 4.1. Common Rewards
- Coin
- EXP boost
- Bomb item
- Skill charge item

### 4.2. Rare Rewards
- Tsum shards
- Tsum mới
- Badge
- Avatar item (optional)

### 4.3. Premium Rewards (optional)
- Gacha ticket
- Premium currency

---

## 5. Event Data Structure (Server)

```lua
return {
    ScoreChallenge = {
        id = "ScoreChallenge",
        duration = 7,
        rewards = {
            rank1 = { coin = 50000, shards = 50 },
            rank10 = { coin = 20000, shards = 20 },
            rank100 = { coin = 5000 },
        }
    },

    Bingo = {
        id = "Bingo",
        duration = 14,
        board = { ... }, -- danh sách 25 mission
        rewardFullClear = { shards = 30, tsum = "SpecialMickey" }
    },

    Story = {
        id = "Story",
        duration = 10,
        nodes = { ... }, -- danh sách node
        reward = { tsum = "AdventureDonald" }
    },

    CoinEvent = {
        id = "CoinEvent",
        duration = 5,
        coinMultiplier = 2.0
    },

    BossEvent = {
        id = "BossEvent",
        duration = 7,
        bossHP = 10000000,
        reward = { shards = 40, badge = "BossSlayer" }
    }
}

6. Event Scheduling
6.1. Weekly Cycle
Thứ 2–CN: Daily mission
Thứ 6–CN: Score Challenge
Thứ 7–CN: Coin Event

6.2. Monthly Cycle
Tuần 1: Bingo
Tuần 2: Story Event
Tuần 3: Limited Tsum Event
Tuần 4: Boss Event

6.3. Seasonal Event
Halloween
Christmas
New Year
Summer Festival

7. Event UI
7.1. Event Hub
Banner event
Nút vào event
Thời gian còn lại
Phần thưởng chính

7.2. Event Detail
Mô tả event
Mission list
Progress bar
Reward preview

8. Event Integration With Other Systems
8.1. Mission System
Event mission được thêm vào danh sách mission hiện tại
Có thể có mission riêng theo event
8.2. Tsum System
Tsum mới có bonus trong event
Một số event yêu cầu dùng Tsum thuộc group nhất định

8.3. Spawn Algorithm
Event có thể thay đổi spawn pattern:
Boss event → spawn nhiều màu boss
Coin event → spawn nhiều bomb
Story event → spawn theo pattern đặc biệt

9. Future Expansion Ideas
Co-op boss event (nhiều người cùng đánh boss)
Event PvP (so điểm trực tiếp)
Event shop (đổi token lấy phần thưởng)
Event pass (free + premium track)