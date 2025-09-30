-- Date : merepresentasikan tanggal
-- datetime : merepresentasikan tanggal dan waktu
-- tanggal hari ini
select current_date();

-- tanggal dan waktu hari ini
select current_datetime('Asia/Jakarta');

-- function date 
select date(2019,12,25);

-- date_add : menambahkan interval waktu tertentu ke suatu tanggal
select date_add(date '2025-09-29', interval 10 day);
-- untuk mengganti waktunya tinggal edit interval waktunya sesuai yang diinginkan.
-- Misal : 1 month, 1 week

-- workversary for every employee
select employee_id, hire_date, 
date_add (hire_date, interval 1 year) as workvesary
from learningdqlab.live_session.employees;

-- date_diff : mencari selisih antara dua buah tanggal
-- ingin tahu berapa tahun jarak antara tanggal 29 september 2025 dengan 17 agustus1945
select date_diff(date '2025-09-29', date '1945-08-17', year) as umur_Indonesia;

-- berapa lama masa kerja masing-masing employee per hari ini berapa tahun
-- tampilkan employee_id, hire_date dan masa_kerja (dalam tahun)
select employee_id, hire_date, 
date_diff(current_date (), hire_date, year) as masa_kerja
from learningdqlab.live_session.employees
order by masa_kerja desc;

-- date_sub : mencari tanggal mundur
select date_sub(current_date(), interval 2 week) as tanggal_mundur; 

-- extract tahun, bulan, minggu dari tanggal hari ini
select extract (year from current_date()) as tahun,
extract (month from current_date()) as bulan,
extract (week from current_date()) as minggu; 

-- klausa in 
-- tampilkan data karyawan yang diinput di 2000, 1991 atau 1994
select *
from learningdqlab.live_session.employees
where extract (year from hire_date) in (1991, 1994, 2000); 

-- format_date : fungsi yang menampilkan tanggal dan waktu sesuai dengan keinginan
-- %B : Nama bulan lengkap (Januari, Febuari, ...)
-- %b : Nama bulan disingkat (Jan, Feb, ...)
-- %m : Nama bulan numerik (01, 02, ...)
-- %d : Tanggal (01-31)
-- %e : Tanggal tanpa leading zero (1-31)
-- %j : Hari ke berapa dalam setahun (001 - 361)
-- %Y : Tahun penuh (2025)
-- %y : Tahun dua digit (25)
-- %H : Jam 24 jam (00 - 23)
-- %h : Jam 12 jam (01 - 12)
-- %M : Menit (00 - 59)
-- %S : Detik (00 - 59)
-- %p : AM/PM
select format_date('%B-%d-%Y', current_date()) as contoh_1;
select format_date('%b/%d/%y', current_date()) as contoh_2;

-- last_day : mengekstrak tanggal terakhir dari suatu bulan atau suatu minggu
-- contoh last_day untuk setiap hire_date pada table employee
select employee_id, hire_date,
last_day(hire_date, month) as eom, 
last_day(hire_date, week) as eow
from learningdqlab.live_session.employees;

select last_day(current_date(), week) as hari_terakhir_minggu_ini;

-- parse_date : mengonversi tanggal string menjadi objek date 
select parse_date('%A %b %e %Y', 'Thursday Dec 25 2008');

-- datetime : menyusun menjadi tipe data datetime. 
-- datetime_add 
-- datetime_diff : mencari selisih waktu antara dua buah waktu
select datetime (2025,09,04,19,56,00) as waktu_sekarang,
datetime_diff (current_datetime('Asia/Jakarta'), datetime '2025-01-01 00:00:00', hour) as selisih, 
datetime_add(current_datetime('Asia/Jakarta'), interval 24 minute); 

--contoh ambil tahun tanggal pertama
select date_trunc(current_date(), year), 
date_trunc (current_date(), month);

-- casting : proses mengubah dari suatu tipe data ke tipe data lain
select cast(employee_id as string) as employee_id, -- mengubah dari ke bentuk string
cast(employee_id as float64) as employee_id_float -- mengubah ke bentuk numerik (koma)
from learningdqlab.live_session.employees;
-- kalau string, maka penulisan menjorok ke kiri
-- kalau float, maka penulisan menggunakan .o dan menjorok ke kanan berarti numerik

-- Subquery : ada query didalam query
-- Subquery digunakan setelah kata from maka query menjadi derivetable
-- Subquery digunakan setelah kata where digunakan untuk memfilter data
-- contoh : mengetahui employee yang tidak mempunyai tanggungan. artinya, mencari employee_id yang tidak ada di dependent
-- step 1 : query list employee yang punya tanggungan (artinya, semua employee_id di table dependents)
select employee_id
from learningdqlab.live_session.dependents;
-- step 2 : query semua data semua employee
select *
from learningdqlab.live_session.employees;
-- step 3 : query semua data employee yang tidak punya tanggungan 
select *
from learningdqlab.live_session.employees
where employee_id not in (select employee_id
                          from learningdqlab.live_session.dependents);

-- query department_id, avg(salary) untuk masing-masing department
select department_id, rata_rata_gaji
from (
select department_id, avg(salary) as rata_rata_gaji
from learningdqlab.live_session.employees
group by department_id) as contoh
where rata_rata_gaji > 8000;
-- jika hanya ingin mengambil department_idnya saja, maka caranya 
-- 1. tulis select diatas select
-- 2. kemudian from
-- 3. wajib dikasih alias setelah tutup kurung 
 
-- list karyawan yang merupakan manager 
-- step 1 : list semua employee_id manager id = manager_id
select distinct manager_id
from learningdqlab.live_session.employees;
-- step 2 : query semua karyawan
select *
from learningdqlab.live_session.employees;
-- step 3 : semua karyawan yang merupakan manager 
select *
from learningdqlab.live_session.employees
where employee_id in (select distinct manager_id
from learningdqlab.live_session.employees);

-- hitung jumlah tanggungan karyawan yang merupakan manager
-- hint : employee_id dan jumlah_tanggungan 
-- step 1 :semua karyawan yang mempunyai tanggungan artinya semua employee_id di dependents
select employee_id, count (dependent_id) as jumlah_tanggungan
from learningdqlab.live_session.dependents
group by employee_id;
-- step 2 : list semua employee_id manager id = manager_id
select distinct manager_id
from learningdqlab.live_session.employees;
-- step 3 : jumlah tanggungan masing-masing manager_id 
select employee_id, count (dependent_id) as jumlah_tanggungan
from learningdqlab.live_session.dependents
where employee_id in (select distinct manager_id
from learningdqlab.live_session.employees)
group by employee_id;

-- query informasi dari semua karyawan yang jumlah tanggungannya lebih dari 0
-- step 1 :  semua karyawan yang memiliki tanggungan 
select employee_id, count (dependent_id) as jumlah_tanggungan
from learningdqlab.live_session.dependents
group by employee_id;
-- step 2 : semua karyawan yang memiliki tanggungan > 0
select *
from (
select employee_id, count (dependent_id) as jumlah_tanggungan
from learningdqlab.live_session.dependents
group by employee_id) as tanggungan
where jumlah_tanggungan > 0;

-- CTE (Common table expression) : mirip seperti sub query tetapi lebih mudah dan cepat serta tidak banyak memakan memori
-- search : geeksforgeeks cte for sql
-- contoh : CTE menghitung jumlah tanggungan per employee_id
with tanggungan as (
  select employee_id, count (dependent_id) as jumlah_tanggungan
  from learningdqlab.live_session.dependents
  group by employee_id
)
select *
from tanggungan
where jumlah_tanggungan > 0; 

-- cte yang memuat data employee yang direkrut 1994 saja
with employee_1994 as(
  select *
  from learningdqlab.live_session.employees
  where extract (year from hire_date) = 1994 
)
select employee_id 
from employee_1994; 

-- Latihan : CTE data employee yang di hire di tahun 1991, 2000 dan gaji lebih dari 8000
 with employee_1991_2000 as(
  select *
  from learningdqlab.live_session.employees
  where extract (year from hire_date) in (1991, 2000)
  and salary > 8000
)
select *
from employee_1991_2000; 