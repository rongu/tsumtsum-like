# TsumTsum-like — Game Design Document (GDD)

## 1. Overview
TsumTsum-like là một game puzzle dạng kéo chuỗi (chain) lấy cảm hứng từ Disney Tsum Tsum. Người chơi kéo các Tsum cùng màu để clear, kích hoạt skill, vào Fever Time và đạt điểm cao. Game có hệ thống nhân vật (Tsum), skill, mission, event và độ khó động (dynamic difficulty).

## 2. Core Loop
1. Chọn Main Tsum
2. Bắt đầu trận 60–90 giây
3. Kéo chain để clear Tsum
4. Tăng combo, fever gauge, skill gauge
5. Kích hoạt skill
6. Fever Time → điểm nhân hệ số
7. Kết thúc trận → nhận coin, exp, mission progress
8. Dùng coin để nâng cấp Tsum hoặc mở Tsum mới
9. Tham gia event để nhận phần thưởng đặc biệt

## 3. Tsum System
Mỗi Tsum có:
- id
- rarity (N, R, SR, SSR)
- baseScore
- skillId
- skillLevel (1–6)
- group (Mickey, Princess, Villain…)
- tags (Clear, Time, Bomb, Fever…)

## 4. Skill Types
- Clear-type: clear vùng, hàng, cột, chữ thập, zigzag
- Transform-type: biến Tsum thành loại khác
- Time-type: thêm thời gian, slow motion
- Bomb-type: tạo bomb, big bomb, rainbow bomb
- Fever-type: tăng fever gauge, kích hoạt fever
- Support-type: tăng score, combo, coin
- Special: pattern đặc biệt (đầu Mickey, đường kéo tự động)

## 5. Mission System
- Daily mission
- Weekly mission
- Event mission
- Achievement (long-term)

## 6. Event System
- Score Challenge
- Bingo Event
- Story Event (map)
- Coin Event
- Limited Tsum Event
- Boss Event

## 7. Difficulty System
Độ khó tăng dần nhưng người chơi không cảm nhận:
- Điều chỉnh spawn pattern
- Điều chỉnh fever gauge
- Điều chỉnh skill gauge
- Điều chỉnh chain tiềm năng
- Điều chỉnh thời gian hiệu quả

## 8. Economy
- Coin: dùng để nâng cấp Tsum
- Premium currency (optional)
- Gacha hoặc shop mở Tsum

## 9. Architecture
### Client
- UI
- Animation
- Chain detection
- Skill animation
- Fever animation
- Gửi action lên server

### Server
- Validate chain
- Tính score, combo, fever
- Tính coin, exp
- Update mission
- Update event
- Lưu DataStore

### Shared Modules
- TsumData
- SkillData
- MissionData
- EventData
- SpawnAlgorithm
- ScoreCalculator
- FeverCalculator
