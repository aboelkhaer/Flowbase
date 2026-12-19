# تسليم API الموبايل (canonical) — للمراجعة مع فريق الموبايل

تاريخ: 7 ديسمبر 2026  
مصدر الحقيقة: `routes/api/mobile.php` + aliases اللوجين تحت `/api/mobile`  
كولكشن Postman: `postman/SST-Staff-Mobile-API.postman_collection.json`

## قاعدة ذهبية

- كل شاشات الـ Staff App الجديدة تضرب **`/api/mobile/...` فقط**.
- اللوجين/اللوج آوت كمان تحت الموبايل: `POST /api/mobile/login` و `POST /api/mobile/logout` (نفس القديم موجودين كمان بدون `/mobile` للتوافق).
- مفيش هيدر tenant. الشركة من حساب الموظف.
- بعد اللوجين: `Authorization: Bearer {token}`.
- القائمة من `features` + `permissions` (من اللوجين أو bootstrap).
- Feature مقفول → `403` + `{"message":"This feature is not enabled for your tenant."}`.

`baseUrl` = `http://main-manager.test/api`

حسابات تجريبية (باسورد `password`):
- موظف: `sales.maadi1@demo.tenants.local`
- مدير يوافق: `team.maadi@demo.tenants.local`

---

## 1) Auth / جلسة

### Login

`POST /api/mobile/login`

**Request**

```json
{
  "email": "sales.maadi1@demo.tenants.local",
  "password": "password",
  "fcm_token": "device-fcm"
}
```

**Response مثال**

```json
{
  "token": "1|…redacted…",
  "user": {
    "id": 120,
    "name": "يوسف سيلز المعادي",
    "email": "sales.maadi1@demo.tenants.local",
    "phone": "01001000685",
    "section_id": 30,
    "section_name": "المبيعات",
    "section": {
      "id": 30,
      "name": "المبيعات"
    },
    "company": {
      "id": 1,
      "name": "Ahmed Mosad",
      "slug": "Mossad"
    },
    "manager": {
      "id": 119,
      "name": "سارة ليدر المعادي",
      "email": "team.maadi@demo.tenants.local",
      "phone": "01001000548"
    },
    "roles": [
      "مندوب مبيعات"
    ],
    "role_kind": "agent",
    "permissions": [
      "read_users",
      "… +12 more"
    ],
    "features": [
      "users",
      "… +11 more"
    ],
    "effective": {
      "scope": "own",
      "features": {
        "users": true,
        "attendance": true,
        "salaries": true,
        "customer_service": true,
        "tasks": true,
        "complaints": true,
        "sales_targets": true,
        "sales_followup_dashboard": true,
        "crm": true,
        "multi_branch_management": true,
        "transactions": true,
        "reports": true
      },
      "modules": {
        "employees": {
          "scope": "…",
          "view": "…"
        },
        "leaves": {
          "scope": "…",
          "create": "…",
          "view": "…"
        },
        "attendance": {
          "scope": "…",
          "view": "…",
          "create": "…"
        },
        "crm": {
          "scope": "…",
          "view": "…",
          "access": "…"
        },
        "sales_targets": {
          "scope": "…",
          "view": "…"
        }
      }
    },
    "can": {
      "read_tasks": false,
      "create_tasks": false,
      "update_tasks": false,
      "delete_tasks": false
    },
    "updated_at": "2026-12-04T21:17:26+02:00"
  }
}
```

### Logout

`POST /api/mobile/logout`  
Header: Bearer token

```json
{ "message": "Logged out successfully" }
```

### Change password

`PUT /api/mobile/password`

```json
{ "current_password": "password", "new_password": "password", "new_password_confirmation": "password" }
```

```json
{ "message": "Password changed successfully" }
```

---

## 2) Bootstrap / Home / Permissions

### Bootstrap

`GET /api/mobile/bootstrap`

**Response مثال**

```json
{
  "data": {
    "user": {
      "id": 120,
      "name": "يوسف سيلز المعادي",
      "job_title": "مندوب مبيعات",
      "section": {
        "id": 30,
        "name": "المبيعات"
      },
      "email": "sales.maadi1@demo.tenants.local",
      "phone": "01001000685",
      "is_active": true,
      "status": "active",
      "manager": {
        "id": 119,
        "name": "سارة ليدر المعادي"
      },
      "image": null,
      "branch": {
        "id": 1,
        "name": "فرع المعادي"
      },
      "employment": {
        "status": "active"
      }
    },
    "tenant": {
      "id": 1,
      "name": "Ahmed Mosad",
      "slug": "Mossad",
      "is_active": true
    },
    "roles": {
      "is_platform_admin": false,
      "is_company_admin": false,
      "items": [
        {
          "id": 56,
          "name": "مندوب مبيعات",
          "is_company_admin": false,
          "data_scope": "own"
        }
      ]
    },
    "features": {
      "users": true,
      "attendance": true,
      "salaries": true,
      "customer_service": true,
      "tasks": true,
      "complaints": true,
      "sales_targets": true,
      "sales_followup_dashboard": true,
      "crm": true,
      "multi_branch_management": true,
      "transactions": true,
      "reports": true
    },
    "permissions": {
      "names": [
        "assign_crm_records",
        "… +12 more"
      ],
      "effective": {
        "scope": "own",
        "features": {
          "users": true,
          "attendance": true,
          "salaries": true,
          "customer_service": true,
          "tasks": true,
          "complaints": true,
          "sales_targets": true,
          "sales_followup_dashboard": true,
          "crm": true,
          "multi_branch_management": true,
          "transactions": true,
          "reports": true
        },
        "modules": {
          "employees": {
            "scope": "…",
            "view": "…"
          },
          "leaves": {
            "scope": "…",
            "create": "…",
            "view": "…"
          },
          "attendance": {
            "scope": "…",
            "view": "…",
            "create": "…"
          },
          "crm": {
            "scope": "…",
            "view": "…",
            "access": "…"
          },
          "sales_targets": {
            "scope": "…",
            "view": "…"
          }
        }
      }
    },
    "data_scope": {
      "scope": "own"
    },
    "management": {
      "manages_people": false,
      "scope": "own"
    },
    "screens": {
      "home": true,
      "attendance": true,
      "attendance_history": true,
      "attendance_corrections": true,
      "leaves": true,
      "schedule": true,
      "overtime": true,
      "tasks": false,
      "payroll": true,
      "sales_targets": true,
      "sales_leaderboard": true,
      "performance_evaluation": false,
      "profile": true,
      "notifications": true
    },
    "capabilities": {
      "attendance.punch": true,
      "attendance.history": true,
      "attendance.correction_request": true,
      "leaves.view": true,
      "leaves.create": true,
      "schedule.view": true,
      "schedule.request": true,
      "overtime.request": true,
      "tasks.view": false,
      "tasks.update_status": true,
      "payroll.payslip": true,
      "sales_targets.view": true,
      "sales_targets.leaderboard": true,
      "team_performance.view": false,
      "evaluations.view": false,
      "profile.view": true,
      "profile.update": true,
      "notifications.view": true
    },
    "app": {
      "locale": "en",
      "supported_locales": [
        "ar",
        "… +1 more"
      ],
      "timezone": "Africa/Cairo"
    }
  }
}
```

### Home

`GET /api/mobile/home`

**Response مثال**

```json
{
  "data": {
    "personal": {
      "user": {
        "id": 120,
        "name": "يوسف سيلز المعادي",
        "job_title": "مندوب مبيعات",
        "section": {
          "id": 30,
          "name": "المبيعات"
        }
      },
      "attendance": {
        "work_date": "2026-12-07",
        "status": "absent",
        "shift": {
          "name": "صباحي",
          "starts_at": "09:00",
          "ends_at": "17:00"
        },
        "checked_in_at": null,
        "checked_out_at": null,
        "late_minutes": 0,
        "early_minutes": 0
      },
      "leave": {
        "balances": {
          "regular": 8,
          "sick": 5,
          "emergency": 6
        },
        "permission_hours_remaining": 8,
        "pending_count": 1
      },
      "tasks": null,
      "payroll": {
        "month": "2026-12",
        "net_salary": 8495,
        "has_salary": true,
        "snapshot_missing": false
      },
      "sales_targets": {
        "assigned": 1,
        "current": 1,
        "not_linked": 0,
        "met": 0
      },
      "performance": null,
      "notifications": {
        "unread_count": 0,
        "latest": []
      },
      "evaluation": null
    },
    "management": null
  }
}
```

### Permissions refresh

`GET /api/mobile/permissions` — نفس فكرة بيانات المستخدم/الصلاحيات لتحديث القائمة بدون bootstrap كامل.

---

## 3) بروفايل وإشعارات

### My profile
`GET /api/mobile/profile`

### Personal
`GET /api/mobile/profile/personal`

### Other person
`GET /api/mobile/profile/{id}` — محتاج `read_users` + سكوب ظاهر.

### Update profile
`POST /api/mobile/profile`

```json
{ "name": "Demo User", "phone": "01000000000", "address": "Cairo" }
```

متبعتش: `email`, `status`, `join_date`, `tenant_id`.


### Notifications

`GET /api/mobile/notifications`

**Response مثال**

```json
{
  "today": [],
  "recent": {
    "current_page": 1,
    "data": [],
    "first_page_url": "http://localhost/api/mobile/notifications?page=1",
    "from": null,
    "last_page": 1,
    "last_page_url": "http://localhost/api/mobile/notifications?page=1",
    "links": [
      {
        "url": null,
        "label": "&laquo; Previous",
        "active": false
      },
      "… +2 more"
    ],
    "next_page_url": null,
    "path": "http://localhost/api/mobile/notifications",
    "per_page": 10,
    "prev_page_url": null,
    "to": null,
    "total": 0
  },
  "unread_notifications": "0"
}
```

### Mark read
`POST /api/mobile/notifications/read`

### Delete one
`DELETE /api/mobile/notifications/{id}` — UUID بتاع إشعاري أنا.

---

## 4) حضور (feature: `attendance`)

### Punch
`POST /api/mobile/attendance/punch`

```json
{ "type": "in", "latitude": 30.0444, "longitude": 31.2357 }
```

`type=in` دخول، غير كده خروج (حسب الكنترولر).


### Attendance history

`GET /api/mobile/attendance?month=2026-12`

**Response مثال**

```json
{
  "data": {
    "from": "2026-12-01",
    "to": "2026-12-31",
    "records": [
      {
        "id": 2865,
        "date": "2026-12-01",
        "attend": "2026-12-01 08:47:41",
        "leave": "2026-12-01 17:12:34",
        "delay": null,
        "time": "08:24:53",
        "early_leave": null,
        "disagree": false,
        "disagree_note": null
      },
      "… +2 more"
    ],
    "absences": [
      {
        "date": "2026-12-05",
        "status": "absent"
      },
      "… +2 more"
    ]
  }
}
```

### Published schedule

`GET /api/mobile/schedule`

**Response مثال**

```json
{
  "data": {
    "from": "2026-12-01",
    "to": "2026-12-31",
    "days": [
      {
        "work_date": "2026-12-01",
        "kind": "work",
        "day_class": "regular",
        "starts_at": "2026-12-01 09:00:00",
        "ends_at": "2026-12-01 17:00:00",
        "break_minutes": 60,
        "source": "pattern",
        "branch": {
          "id": "…",
          "name": "…"
        },
        "punch_location": {
          "id": "…",
          "name": "…",
          "branch_id": "…",
          "latitude": "…",
          "longitude": "…",
          "radius_meters": "…"
        }
      },
      "… +30 more"
    ]
  }
}
```

### Attendance corrections
- `GET /api/mobile/attendance-corrections`
- `POST /api/mobile/attendance-corrections` body: `attendance_id`, `requested_attend?`, `requested_leave?`, `reason`
- `GET /api/mobile/attendance-corrections/reviews` (مراجع)
- `GET /api/mobile/attendance-corrections/{id}`
- `POST /api/mobile/attendance-corrections/{id}/cancel`
- `POST /api/mobile/attendance-corrections/{id}/review` body: `{ "action": "approve"|"reject", "review_note": "..." }`

---

## 5) إجازات / إذن (feature: `attendance`)

### Leave balance

`GET /api/mobile/leaves/balance`

**Response مثال**

```json
{
  "data": {
    "year": 2026,
    "cycle_start": "2026-01-01",
    "cycle_end": "2026-12-31",
    "annual_total": 21,
    "annual_base": 21,
    "annual_carried": 0,
    "annual_used": 2,
    "annual_remaining": 19,
    "emergency": {
      "total": 6,
      "carried": 0,
      "used": 0,
      "remaining": 6
    },
    "sick": {
      "total": 5,
      "carried": 0,
      "used": 0,
      "remaining": 5
    },
    "regular": {
      "total": 10,
      "carried": 0,
      "used": 2,
      "remaining": 8
    },
    "permission": {
      "unit": "hours",
      "monthly_limit": 8,
      "used": 0,
      "remaining": 8,
      "year": 2026,
      "month": 12
    }
  }
}
```

### My leaves list

`GET /api/mobile/leaves`

**Response مثال**

```json
{
  "has_read": true,
  "must_acknowledge": false,
  "message": null,
  "instructions": {
    "version": "1",
    "title": "رصيدك السنوي",
    "content": "<div dir=\"rtl\">\n  <ul>\n    <li>إجمالي الإجازات السنوية: <strong>21 يوم عمل</strong> خلال السنة.</li>\n    <li>عارضة: <…"
  },
  "types": [
    {
      "value": "Permission",
      "label": "Requests",
      "form": "requests",
      "deducts_balance": false,
      "unit": "hours",
      "monthly_hours_limit": 8,
      "fields": [
        "from_time",
        "… +1 more"
      ],
      "monthly_limit": 8
    },
    "… +4 more"
  ],
  "balance": {
    "year": 2026,
    "cycle_start": "2026-01-01",
    "cycle_end": "2026-12-31",
    "annual_total": 21,
    "annual_base": 21,
    "annual_carried": 0,
    "annual_used": 2,
    "annual_remaining": 19,
    "emergency": {
      "total": 6,
      "carried": 0,
      "used": 0,
      "remaining": 6
    },
    "sick": {
      "total": 5,
      "carried": 0,
      "used": 0,
      "remaining": 5
    },
    "regular": {
      "total": 10,
      "carried": 0,
      "used": 2,
      "remaining": 8
    },
    "permission": {
      "unit": "hours",
      "monthly_limit": 8,
      "used": 0,
      "remaining": 8,
      "year": 2026,
      "month": 12
    }
  },
  "data": [
    {
      "id": 125,
      "section": "المبيعات",
      "role": "مندوب مبيعات",
      "user_name": "يوسف سيلز المعادي",
      "start_date": "2026-12-14",
      "end_date": "2026-12-15",
      "days_count": 2,
      "hours": null,
      "from_time": null,
      "to_time": null,
      "requests": null,
      "note": "طلب تجريبي — موافقة قائد الفريق من بوابة الموظف",
      "status": "Pending",
      "legacy_status": "Pending",
      "type": "Regular",
      "created_at": "2026-12-03T08:30:00.000000Z"
    }
  ]
}
```

### Compensatory balance
`GET /api/mobile/leaves/compensatory-balance`

### Policy
`GET /api/mobile/leaves/policy`  
`POST /api/mobile/leaves/policy/acknowledge`

### Create leave
`POST /api/mobile/leaves`

```json
{ "type": "Regular", "start_date": "2026-12-20", "end_date": "2026-12-20", "note": "Family" }
```

### Create permission (ساعات)
```json
{ "type": "Permission", "start_date": "2026-12-18", "end_date": "2026-12-18", "from_time": "15:00", "to_time": "17:00", "note": "Papers" }
```

### Cancel
`DELETE /api/mobile/leaves/{id}`

---

## 6) تبديل شيفت / أوفرتايم (feature: `attendance`)

### Swaps
- `GET /api/mobile/schedule-change-requests`
- `POST /api/mobile/schedule-change-requests/preview`
- `POST /api/mobile/schedule-change-requests`
- `GET /api/mobile/schedule-change-requests/{id}`
- `POST /api/mobile/schedule-change-requests/{id}/cancel`

مثال إنشاء:
```json
{
  "counterpart_id": 121,
  "requester_work_date": "2026-12-15",
  "counterpart_work_date": "2026-12-15",
  "requester_note": "Please swap"
}
```

### Overtime
- `GET /api/mobile/overtime-requests`
- `POST /api/mobile/overtime-requests`
- `GET /api/mobile/overtime-requests/{id}`
- `POST /api/mobile/overtime-requests/{id}/cancel`

```json
{
  "work_date": "2026-12-10",
  "starts_at": "2026-12-10 18:00:00",
  "ends_at": "2026-12-10 20:00:00",
  "compensation_type": "cash",
  "requester_note": "Closing"
}
```

---

## 7) موافقة المدير من الموبايل (feature: `attendance`) — جديد

نفس قواعد Portal Team Inbox. الموظف العادي → 403. المدير اللي معاه الصلاحية يشوف طلبات فريقه بس، ومش طلبه الشخصي.


### Team inbox list

`GET /api/mobile/team/inbox?type=all`

**Response مثال**

```json
{
  "data": {
    "rows": [
      {
        "key": "leave:125",
        "source": "leave",
        "source_id": 125,
        "employee_id": 120,
        "employee": "يوسف سيلز المعادي",
        "section": "المبيعات",
        "type_label": "Regular",
        "period": "2026-12-14 → 2026-12-15",
        "summary": "طلب تجريبي — موافقة قائد الفريق من بوابة الموظف",
        "created_at": "2026-12-03 10:30",
        "created_at_sort": 1796286600,
        "status": "pending",
        "status_raw": "Pending",
        "decided_by": null,
        "decided_at": null,
        "detail_url": "http://localhost/dashboard/core/vacations?highlight=125",
        "can_decide": true,
        "branch": "فرع المعادي"
      }
    ],
    "pending_counts": {
      "leave": 1,
      "permission": 0,
      "attendance_correction": 0,
      "overtime": 0,
      "shift_swap": 0
    },
    "capabilities": {
      "leave": true,
      "permission": true,
      "attendance_correction": false,
      "overtime": true,
      "shift_swap": false
    },
    "filters": {
      "type": "all",
      "status": "pending"
    },
    "meta": {
      "current_page": 1,
      "last_page": 1,
      "per_page": 20,
      "total": 1
    }
  }
}
```

### Approve
`POST /api/mobile/team/inbox/approve`

```json
{ "source": "leave", "id": 125, "note": "OK" }
```

`source`: `leave` | `permission` | `attendance_correction` | `overtime` | `shift_swap`

```json
{
  "message": "Request approved.",
  "data": { "source": "leave", "id": 125, "action": "approve" }
}
```

### Reject
`POST /api/mobile/team/inbox/reject`

```json
{ "source": "leave", "id": 125, "note": "Busy week" }
```

رفض تصحيح البصمة لازم `note` مش فاضي.

الصلاحيات:
- إجازة/إذن → `update_vacations`
- أوفرتايم → `update_overtimes`
- تبديل → `manage_employee_schedules`
- تصحيح بصمة → capability المراجعات (نفس الموبايل corrections reviews)

---

## 8) مهام (feature: `tasks`)

لو الفيتشير مقفول:
```json
{ "message": "This feature is not enabled for your tenant." }
```

### Tasks 403 example (feature off)

`GET /api/mobile/tasks`

**Response مثال**

```json
{
  "message": ""
}
```

- `GET /api/mobile/tasks?status=pending`
- `GET /api/mobile/tasks/{task}`
- `POST /api/mobile/tasks/{task}/status` `{ "status": "done" }`  
إنشاء المهمة من الداشبورد فقط.

---

## 9) رواتب (feature: `salaries`)

### Payslip

`GET /api/mobile/payroll/payslip?month=2026-12`

**Response مثال**

```json
{
  "data": {
    "is_locked": false,
    "closed_at": null,
    "month": "2026-12",
    "period": {
      "start": "2026-11-26",
      "end": "2026-12-25",
      "payout_date": null
    },
    "is_final": false,
    "user": {
      "id": 120,
      "name": "يوسف سيلز المعادي",
      "section": "المبيعات"
    },
    "has_salary": true,
    "salary_type": "fixed",
    "base_salary": 9500,
    "snapshot_missing": false,
    "currency": "EGP",
    "daily_rate": 380,
    "hour_price": 45.67,
    "hours_per_day": 8,
    "late_grace_minutes": 20,
    "days": {
      "scheduled": 25,
      "present": 7,
      "remote": 0,
      "paid_leave": 0,
      "unpaid_leave": 0,
      "absent": 2,
      "holidays": 0,
      "days_off": 5,
      "before_join": 0,
      "late": 0,
      "late_minutes": 0,
      "early": 0,
      "early_minutes": 44
    },
    "allowances": [
      {
        "id": 302,
        "type_id": 36,
        "name": "Meals",
        "amount": 300
      },
      "… +2 more"
    ],
    "earnings": {
      "base_salary": 9500,
      "allowances": 850,
      "overtime_bonus": 0,
      "bonuses": 0,
      "commissions": 0,
      "incentives": 0,
      "other_additions": 0,
      "total": 10350
    },
    "deductions": {
      "absence": 760,
      "unpaid_leave": 0,
      "before_join": 0,
      "time": 0,
      "late": 0,
      "early": 95,
      "advance": 1000,
      "manual": 0,
      "penalty": 0,
      "other": 0,
      "total": 1855
    },
    "deduction_lines": [
      {
        "amount": 95,
        "day_fraction": 0.25,
        "method": "quarter_day",
        "tier_id": null,
        "applies_to": "early",
        "work_date": "2026-12-03",
        "attendance_id": 2867,
        "policy_id": 10,
        "minutes": 44
      }
    ],
    "adjustments": [
      {
        "amount": 1000,
        "installment": 1000,
        "remaining_after": 1000,
        "id": 106,
        "user": {
          "id": "…",
          "name": "…"
        },
        "month": "2026-11",
        "source_month": "2026-11",
        "type": "advance",
        "status": "approved",
        "advance_total": 3000,
        "reason": "سلفة على 3 شهور",
        "source_type": null,
        "source_id": null,
        "payout_mode": "with_salary",
        "payout_date": null,
        "paid_at": null,
        "created_by": {
          "id": "…",
          "name": "…"
        },
        "approved_by": {
          "id": "…",
          "name": "…"
        },
        "created_at": "2026-11-15T12:00:00+02:00",
        "approved_at": "2026-11-15T12:00:00+02:00"
      }
    ],
    "separate_commissions": [
      {
        "id": 99,
        "user": {
          "id": "…",
          "name": "…"
        },
        "month": "2026-12",
        "source_month": null,
        "type": "commission",
        "status": "approved",
        "amount": 4000,
        "advance_total": null,
        "reason": "Sales commission 5.00% of target (115.0% achieved)",
        "source_type": "sales_target_period",
        "source_id": 64,
        "payout_mode": "separate",
        "payout_date": null,
        "paid_at": null,
        "created_by": {
          "id": "…",
          "name": "…"
        },
        "approved_by": {
          "id": "…",
          "name": "…"
        },
        "created_at": "2026-12-04T21:17:35+02:00",
        "approved_at": "2026-12-03T21:17:35+02:00"
      }
    ],
    "net_salary": 8495
  }
}
```

---

## 10) أداء / تقييمات / مبيعات

### Sales targets summary

`GET /api/mobile/sales-targets/summary`

**Response مثال**

```json
{
  "data": {
    "assigned": 1,
    "current": 1,
    "not_linked": 0,
    "met": 0
  }
}
```

- `GET /api/mobile/performance` — feature `team_performance`
- `GET /api/mobile/evaluations` — feature `reports`
- `GET /api/mobile/sales-targets/leaderboard`
- `GET /api/mobile/sales-targets`
- `GET /api/mobile/sales-targets/{period}`

---

## إيه مش على الموبايل (لسه Dashboard/Portal بس)

| مجال | ملاحظة |
|---|---|
| CRM / Pipeline / فرص / عملاء | داشبورد فقط |
| Programs / Messages / Errors / Quality / Complaints | مش تحت `/api/mobile` |
| تعريف تارجتات / فرق مبيعات / إغلاق مرتب / جداول نشر | داشبورد |
| إنشاء مهام للغير | داشبورد |

لو الموبايل محتاج حاجة من الجدول ده، نضيفها صراحة تحت `/api/mobile` ونحدّث الكولكشن.

---

## ملفات

| ملف | دور |
|---|---|
| `postman/SST-Staff-Mobile-API.postman_collection.json` | ابعتوه للموبايل |
| `docs/mobile-api-handoff.md` | الملف ده |
| `tests/Feature/MobileTeamInboxTest.php` | تغطية موافقات الموبايل + عزل tenant |
