# IEA Business Networking Platform

A web-based business networking platform inspired by BNI to manage members, chapters, referrals, meetings, and business tracking in a simple and scalable way.

## Product Vision

Build a high-trust networking system where chapter members can exchange referrals, track closed business, and measure accountability through transparent dashboards.

## Roles

- **Super Admin**: platform-wide control, chapter management, reports.
- **Chapter Admin**: chapter operations, member approvals, performance tracking.
- **Member**: profile management, referrals, TYFCB, attendance, one-to-ones.
- **Visitor**: guest registration and member conversion flow.

## Phase Plan

### Phase 1 (MVP, 20-30 days)

- Authentication (register/login)
- Member dashboard
- Referral system (create, track, status transitions)
- Basic admin panel

### Phase 2 (20 days)

- Leaderboard
- Notifications
- Visitor management
- Advanced reports

## Recommended Stack

- **Frontend**: Next.js (React + TypeScript)
- **Backend**: Node.js (NestJS/Express) or .NET API
- **Database**: MySQL
- **Hosting**: AWS or DigitalOcean

## Core Success Metrics

- Members can submit and track referrals in under 60 seconds.
- Admin can view total business generated at chapter and platform level.
- The system operates smoothly for 50-100 active users.

For detailed MVP architecture and data model, see `docs/mvp-architecture.md` and `docs/mvp-schema.sql`.
