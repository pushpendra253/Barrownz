# MVP Architecture - Phase 1

This document defines a practical first-build blueprint for the IEA Business Networking Platform.

## 1. Scope (Phase 1 Only)

### Included

1. Auth: register/login/logout/reset password (basic)
2. Member profile (minimum fields)
3. Referral system
4. Member dashboard
5. Admin panel (users/chapters + summary reporting)

### Deferred to Phase 2

- Visitor conversion lifecycle
- Notifications service
- Full leaderboard and advanced rankings
- Advanced analytics and exports

## 2. High-level Technical Design

- **Client**: Next.js app (SSR/CSR hybrid)
- **API**: REST API with role-based authorization
- **DB**: MySQL with normalized relational design
- **Auth**: JWT access token + secure refresh strategy

## 3. RBAC Matrix

| Module | Super Admin | Chapter Admin | Member | Visitor |
|---|---|---|---|---|
| Manage chapters | ✅ | ❌ | ❌ | ❌ |
| Approve members | ✅ | ✅ (own chapter) | ❌ | ❌ |
| Submit referrals | ✅ | ✅ | ✅ | ❌ |
| View all referrals | ✅ | ✅ (own chapter) | ❌ | ❌ |
| View own referrals | ✅ | ✅ | ✅ | ❌ |
| Dashboard | ✅ | ✅ | ✅ | limited |

## 4. MVP Entities

1. `users`
2. `chapters`
3. `memberships` (user ↔ chapter + role)
4. `member_profiles`
5. `referrals`
6. `tyfcb_entries`

## 5. Referral Lifecycle

Status enum:

- `NEW`
- `IN_PROGRESS`
- `CLOSED`
- `REJECTED`

Rules:

1. Referrer and receiver must belong to same chapter.
2. Only sender/chapter admin/super admin can update referral.
3. TYFCB entry requires referral status = `CLOSED`.

## 6. Dashboard KPIs (Member)

- Referrals Given (month + total)
- Referrals Received (month + total)
- Closed Business Amount (month + total)
- Attendance % (placeholder until meeting module)
- Chapter Ranking (derived score)

### Initial ranking formula (MVP)

`score = (given * 2) + (received * 1) + (closed_count * 3) + ln(1 + closed_amount)`

## 7. Core API Endpoints (MVP)

### Auth

- `POST /api/auth/register`
- `POST /api/auth/login`
- `POST /api/auth/refresh`
- `POST /api/auth/logout`

### Profiles

- `GET /api/me/profile`
- `PUT /api/me/profile`

### Referrals

- `POST /api/referrals`
- `GET /api/referrals?mode=given|received|chapter`
- `PATCH /api/referrals/:id/status`
- `GET /api/referrals/:id`

### TYFCB

- `POST /api/tyfcb`
- `GET /api/tyfcb?period=monthly|all`

### Dashboard

- `GET /api/dashboard/me`

### Admin

- `GET /api/admin/chapters`
- `POST /api/admin/chapters`
- `GET /api/admin/users`
- `PATCH /api/admin/memberships/:id`
- `GET /api/admin/reports/summary`

## 8. Non-functional Constraints

- Mobile-first responsive UI
- P95 API response target under 400ms for dashboard and lists
- Audit fields on critical transactional tables
- Soft-delete for users where possible

## 9. Delivery Plan

### Week 1

- Database schema + migrations
- Auth + RBAC foundation
- User/chapter/member setup

### Week 2

- Referral module (create/list/status)
- TYFCB posting and linkage

### Week 3

- Dashboard and basic admin panel
- QA, bug fixes, deployment hardening
