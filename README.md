# sql-course-registration

- Qrup üzvləri:
  - Qadiyeva Sevinc (ID: BURA_YAZIN)
  - Quliyeva Nilufər (ID: BURA_YAZIN)
  - Əliyeva Zenfira (ID: BURA_YAZIN)
- DBMS: MySQL 8

## Repozitoriya strukturu
- `README.md`: layihə haqqında məlumat
- `normalization.pdf`: 1NF, 2NF və 3NF addımları
- `er_diagram.png`: ER diaqramı
- `schema.sql`: cədvəllərin yaradılması
- `data.sql`: nümunə məlumatlar
- `queries.sql`: Q1-Q12 sorğuları

## Necə işlətmək
Faylları boş verilənlər bazasında bu ardıcıllıqla işlədin:

```sql
CREATE DATABASE course_registration CHARACTER SET utf8mb4;
USE course_registration;
SOURCE schema.sql;
SOURCE data.sql;
SOURCE queries.sql;
```

MySQL Workbench-də isə ilk iki əmri işlədin, sonra faylları eyni ardıcıllıqla açıb icra edin.
