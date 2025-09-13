## 1. PostgreSQL কি?

**PostgreSQL** হলো একটি ওপেন-সোর্স **relational database management system (RDBMS)**।  
Relational database মানে হলো ডাটা **table-এ rows এবং columns আকারে সংরক্ষণ করা হয়**, এবং টেবিলগুলোর মধ্যে **relation/relationship** তৈরি করা যায়।  
এতে ডাটা সংরক্ষণ, খোঁজা, আপডেট বা মুছে ফেলার কাজ করা যায়।  
ওয়েব অ্যাপ, মোবাইল অ্যাপ, ছোট থেকে বড় সব সিস্টেমে PostgreSQL ব্যবহার করা যায়।

**Relational database কেন ব্যবহার হয়?**

- ডাটা structured থাকে, সহজে query করা যায়
- টেবিলগুলোর মধ্যে সম্পর্ক তৈরি করা যায়, যা ডাটা integrity নিশ্চিত করে

**Main points:**

- Open-source এবং free
- SQL compatible
- বড় ডাটার জন্যও efficient
- Relation তৈরি করে data consistency বজায় রাখে

**Example:**

```sql
CREATE TABLE students (
    id SERIAL PRIMARY KEY,
    name VARCHAR(50),
    age INT
);
```

---

## 2. Primary Key এবং Foreign Key

**Primary Key**

- টেবিলের একটি column বা columns যা প্রতিটি row আলাদা করে।
- অবশ্যই unique হতে হবে এবং null value থাকতে পারবে না।

**Foreign Key**

- অন্য টেবিলের Primary Key-এর সাথে সম্পর্ক তৈরি করতে ব্যবহার হয়।
- Data integrity বজায় রাখে।

**Main points:**

- Primary Key → unique + not null
- Foreign Key → অন্য table reference
- Relation maintain করে orphan row হয় না

**Example:**

```sql
-- Parent table
CREATE TABLE rangers (
    ranger_id SERIAL PRIMARY KEY,
    name VARCHAR(50)
);

-- Child table
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    ranger_id INT REFERENCES rangers(ranger_id),
    task_name TEXT
);
```

---

## 3. VARCHAR এবং CHAR এর পার্থক্য

**VARCHAR(n)**

- Variable length string
- যত অক্ষর লাগবে ততটুকুই জায়গা নেবে
- Max length n

**CHAR(n)**

- Fixed length string
- সবসময় n জায়গা নেবে, ছোট হলে space দিয়ে ভরে যাবে

**Main points:**

- VARCHAR → flexible, space saving
- CHAR → fixed, padding করবে

**Example:**

```sql
CREATE TABLE example (
    name_v VARCHAR(10), -- 'Ali' হলে 3 character নেবে
    name_c CHAR(10)     -- 'Ali' হলেও 10 character নেবে
);
```

---

## 4. LIMIT এবং OFFSET

**LIMIT**

- কতগুলো row show করতে হবে তা নির্ধারণ করে

**OFFSET**

- কতগুলো row skip করবে, তারপর দেখাবে

**Main points:**

- Pagination, batch-wise data দেখানোর জন্য ব্যবহার হয়
- LIMIT + OFFSET একসাথে ব্যবহার করা যায়

**Example:**

```sql
-- প্রথম 5 row দেখাবে
SELECT * FROM students LIMIT 5;

-- প্রথম 10 row skip, পরের 5 row দেখাবে
SELECT * FROM students OFFSET 10 LIMIT 5;
```

---

## 5. GROUP BY এবং Aggregation

**GROUP BY**

- একরকম ডাটা একসাথে group করে
- Aggregate function (COUNT, SUM, AVG) এর সাথে ব্যবহার হয়

**Main points:**

- Similar data একত্র করে
- রিপোর্টিং বা summary বের করার জন্য
- Aggregate function ছাড়া GROUP BY সাধারণত ব্যবহার হয় না

**Example:**

```sql
-- প্রতিটি বয়স অনুযায়ী কতজন student আছে
SELECT age, COUNT(*) AS total_students
FROM students
GROUP BY age;
```

**Output:**

```
 age | total_students
-----+----------------
  18 | 5
  19 | 3
  20 | 2
```
