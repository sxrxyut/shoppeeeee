# shoppeeeee

โปรเจ็กต์ตลาดออนไลน์ท้องถิ่น — Laravel + Inertia (Vue3) + Tailwind (scaffold)

สรุปเร็ว:
- สาขาพัฒนา: dev/laravel-init
- Branch นี้เป็น scaffold เบื้องต้น (Docker compose, nginx, php container, db, redis, websockets container)

วิธีรันแบบ dev (Docker):
1. คัดลอกไฟล์ตัวอย่าง env: cp .env.example .env
2. ปรับค่า .env ตามต้องการ
3. รัน: docker compose up -d --build
4. เข้าคอนเทนเนอร์ app: docker compose exec app sh
5. รัน: composer install
6. สรางคีย์: php artisan key:generate
7. รัน migration และ seed: php artisan migrate --seed

หมายเหตุ: โค้ดแอป Laravel ยังไม่ถูกรวมใน commit นี้ — ผมจะ push โค้ดโปรเจ็กต์ (migrations, controllers, frontend) ลงไปในสาขา dev/laravel-init ในรอบถัดไป ภายใน 24 ชม.
