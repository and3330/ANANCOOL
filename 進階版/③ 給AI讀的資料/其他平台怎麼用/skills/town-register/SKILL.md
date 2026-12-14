---
name: town-register
description: 把產出登記到數據小鎮。任何員工做完一份成品（貼文、影片、腳本、廣告草稿、報告）、派工給別人、或有事要老闆決定時使用。寫入老闆自己的 Supabase 數據小鎮；只登記連結與摘要，不寫金鑰或個資。
---

# 產出登記到數據小鎮

## 什麼時候用
| 情況 | 寫到哪張表 |
|---|---|
| 做完一份成品 | drafts |
| 有事要老闆拍板（花錢、發布、改目標） | pending_approvals（一定要填 deadline） |
| 排一則貼文 | schedule_items |
| 留言／私訊／評論的回覆草稿 | reply_approvals |
| 派工給別的員工 | agent_activity |
| 老闆的待辦 | todos |
| 社群或廣告數據 | social_metrics |

## 鐵則
- 只寫**連結與摘要**。成品本體放雲端（例如老闆的 Google 雲端硬碟），表裡放連結。
- 絕不寫入金鑰、密碼、權杖、客戶的電話或身分證等個資。
- 狀態照實填：沒核准就是「草稿」或「待核准」，不要寫「已發布」。
- 數據小鎮還沒建好時：先把要登記的內容存記憶，建好再補登。

## 步驟
1. 用 Supabase 連接器，對老闆的「【公司名】-town」專案執行一筆新增，例如：
```sql
insert into public.drafts (dept, author, title, url, type, status)
values ('行銷部', 'IG 寫手', '12/1 新品貼文', '【成品連結】', '貼文', '待核准');
```
   待核准事項：
```sql
insert into public.pending_approvals (asked_by, item, detail, url, deadline)
values ('廣告投放專員', '新品廣告每日預算 【金額】 元，7 天', '目標：流量；受眾：…', '【連結】', now() + interval '24 hours');
```
   派工：
```sql
insert into public.agent_activity (from_agent, to_agent, task) values ('總經理', 'IG 寫手', '寫 12/1 新品貼文');
```
2. 讀回剛寫的那一筆，確認成功。
3. 回報上級：「已登記到數據小鎮：【表】／【標題】」。
4. 老闆核准或退回後，更新同一筆的 status（例如 drafts.status='已核准'）。

## 怎麼檢查
看板上看得到這一筆；內容沒有金鑰或個資。

## 交出什麼
登記的表名、標題、狀態。
