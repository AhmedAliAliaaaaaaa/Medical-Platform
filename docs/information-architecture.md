# تصميم هيكل المعلومات

تم تقسيم المخطط إلى أربعة مخططات مستقلة لتسهيل القراءة والطباعة:

## 1. المصادقة

```mermaid
flowchart TB
    AUTH["المصادقة"] --> LOGIN["تسجيل الدخول"]
    AUTH --> REGISTER["إنشاء حساب"]
    REGISTER --> PATIENT_REG["تسجيل المريض"]
    REGISTER --> DOCTOR_REG["تسجيل الطبيب"]
    DOCTOR_REG --> APPROVAL["بانتظار الموافقة"]
```

الصورة: [authentication.svg](./authentication.svg)

## 2. قسم المريض

```mermaid
flowchart TB
    PATIENT["قسم المريض"] --> HOME["الرئيسية"]
    HOME --> NEW_CASE["إنشاء حالة طبية"]
    HOME --> DASH["لوحة تحكم المريض"]
    PATIENT --> CASES["حالاتي"]
    CASES --> DETAILS["تفاصيل الحالة"]
    CASES --> RESPONSES["ردود الأطباء"]
    RESPONSES --> RESPONSE_DETAILS["تفاصيل الرد"]
    RESPONSES --> PAYMENT["الدفع"]
    PAYMENT --> RATE["تقييم الطبيب"]
    PATIENT --> DOCTORS["البحث عن الأطباء"]
    DOCTORS --> PROFILE["ملف الطبيب"]
    PROFILE --> REVIEWS["التقييمات"]
    PATIENT --> NOTIFICATIONS["الإشعارات"]
    PATIENT --> PATIENT_PROFILE["الملف الشخصي"]
    PATIENT_PROFILE --> SETTINGS["الإعدادات"]
    SETTINGS --> LANGUAGE["اللغة"]
    SETTINGS --> SERVER["إعدادات الخادم"]
```

الصورة: [patient-area.svg](./patient-area.svg)

## 3. قسم الطبيب

```mermaid
flowchart TB
    DOCTOR["قسم الطبيب"] --> DASH["لوحة تحكم الطبيب"]
    DASH --> CASES["حالات المرضى المسندة"]
    CASES --> DETAILS["تفاصيل الحالة"]
    DETAILS --> RESPOND["الرد على الحالة"]
    DOCTOR --> RESPONSES["ردودي"]
    RESPONSES --> RESPONSE_DETAILS["تفاصيل الرد"]
    DOCTOR --> PATIENTS["المرضى"]
    DOCTOR --> APPOINTMENTS["المواعيد"]
    DOCTOR --> EARNINGS["الأرباح"]
    DOCTOR --> ANALYTICS["التحليلات"]
    DOCTOR --> RATINGS["تقييماتي"]
    DOCTOR --> MESSAGES["الرسائل"]
    DOCTOR --> NOTIFICATIONS["الإشعارات"]
    DOCTOR --> PROFILE["ملف الطبيب"]
```

الصورة: [doctor-area.svg](./doctor-area.svg)

## 4. الإدارة

```mermaid
flowchart TB
    ADMIN["الإدارة"] --> DASH["لوحة تحكم الإدارة"]
    DASH --> USERS["إدارة المستخدمين"]
    DASH --> DOCTORS["إدارة الأطباء"]
    DASH --> CASES["إدارة الحالات"]
    DASH --> RESPONSES["إدارة الردود"]
    DASH --> NOTIFICATIONS["إدارة الإشعارات"]
    DASH --> REPORTS["التقارير"]
    DASH --> ANALYTICS["التحليلات"]
    DASH --> EARNINGS["الأرباح"]
    ADMIN --> MESSAGES["الرسائل"]
    ADMIN --> PROFILE["ملف الإدارة"]
    ADMIN --> SETTINGS["إعدادات الإدارة"]
```

الصورة: [administration.svg](./administration.svg)

## 5. Website-Admin

```mermaid
flowchart TB
    ADMIN["Website-Admin"] --> DASH["لوحة التحكم"]
    DASH --> USERS["إدارة المستخدمين"]
    USERS --> USER_UPDATE["تعديل المستخدم"]
    DASH --> DOCTORS["إدارة الأطباء"]
    DOCTORS --> DOCTOR_DETAILS["تفاصيل الطبيب"]
    DOCTORS --> DOCTOR_UPDATE["تعديل الطبيب"]
    DASH --> CASES["إدارة الحالات"]
    CASES --> CASE_DETAILS["تفاصيل الحالة"]
    CASES --> CASE_UPDATE["تعديل الحالة"]
    DASH --> RESPONSES["إدارة ردود الأطباء"]
    RESPONSES --> RESPONSE_DETAILS["تفاصيل الرد"]
    DASH --> NOTIFICATIONS["الإشعارات"]
    NOTIFICATIONS --> SEND_NOTIFICATION["إرسال إشعار"]
    DASH --> MESSAGES["الرسائل"]
    DASH --> STATISTICS["الإحصائيات"]
    DASH --> EARNINGS["الأرباح"]
```

الصورة: [website-admin.svg](./website-admin.svg)

## 6. قسم المريض في الموقع الإلكتروني

```mermaid
flowchart TB
    SITE["موقع المنصة الطبية"] --> DASH["لوحة تحكم المريض"]
    DASH --> NEW_CASE["إنشاء حالة"]
    NEW_CASE --> CASE_FORM["نموذج الحالة"]
    CASE_FORM --> SELECT_DOCTOR["اختيار الطبيب"]
    SELECT_DOCTOR --> CONFIRM["تأكيد اختيار الطبيب"]
    CONFIRM --> PAYMENT["الدفع"]

    DASH --> CASES["حالاتي"]
    CASES --> ALL_CASES["جميع الحالات"]
    ALL_CASES --> CASE_DETAILS["تفاصيل الحالة"]
    CASE_DETAILS --> RATE["تقييم الطبيب"]

    DASH --> RESPONSES["ردود الأطباء"]
    RESPONSES --> RESPONSE_CASE["تفاصيل الحالة والرد"]
    DASH --> NOTIFICATIONS["الإشعارات"]
    NOTIFICATIONS --> NOTIFIED_CASE["تفاصيل الحالة المرتبطة بالإشعار"]
    DASH --> PROFILE["الملف الشخصي"]
    DASH --> COMPLAINT["إرسال شكوى"]
    DASH --> SITE_LINKS["روابط الموقع العامة"]
    SITE_LINKS --> HOME["الرئيسية"]
    SITE_LINKS --> ABOUT["من نحن"]
    SITE_LINKS --> CONTACT["اتصل بنا"]
    SITE_LINKS --> FAQ["الأسئلة الشائعة"]
    SITE_LINKS --> LOGOUT["تسجيل الخروج"]
```

الصورة: [website-patient.svg](./website-patient.svg)

## 6. مخطط تسلسل إنشاء حساب جديد

```mermaid
sequenceDiagram
    actor U as المستخدم
    participant W as واجهة التسجيل
    participant S as خادم المنصة
    participant V as التحقق من البيانات
    participant DB as قاعدة البيانات
    participant A as لوحة الإدارة

    U->>W: فتح صفحة إنشاء حساب
    W-->>U: عرض نموذج التسجيل
    U->>W: إدخال البيانات وإرسال النموذج
    W->>S: إرسال طلب POST
    S->>V: التحقق من الحقول وكلمة المرور

    alt بيانات غير صحيحة أو مستخدمة مسبقاً
        V-->>S: إرجاع الأخطاء
        S-->>W: إعادة النموذج مع رسائل الخطأ
        W-->>U: عرض الأخطاء وتصحيح البيانات
    else بيانات صحيحة - مريض
        V-->>S: البيانات صحيحة
        S->>DB: إنشاء حساب المستخدم
        S->>DB: إنشاء ملف المريض
        DB-->>S: نجاح الحفظ
        S-->>W: نجاح التسجيل
        W-->>U: الحساب جاهز لتسجيل الدخول
    else بيانات صحيحة - طبيب
        V-->>S: البيانات صحيحة
        S->>DB: إنشاء حساب الطبيب وملفه المهني
        DB-->>S: الحالة = بانتظار الموافقة
        S->>A: إضافة طلب طبيب للمراجعة
        S-->>W: نجاح إرسال الطلب
        W-->>U: الطلب بانتظار موافقة الإدارة
    end
```

الصورة: [account-registration-sequence.svg](./account-registration-sequence.svg)

## 7. مخطط حالات طلب الاستشارة الطبية

```mermaid
flowchart LR
    START((بدء)) --> FORM["إدخال بيانات الحالة وإرفاق التقارير"]
    FORM --> VALID{"هل البيانات صحيحة؟"}
    VALID -- نعم --> DRAFT["حفظ الحالة كمسودة"]
    VALID -- لا --> ERRORS["عرض الأخطاء وتصحيح البيانات"]
    ERRORS --> FORM
    DRAFT --> DOCTOR["اختيار طبيب معتمد ومتاح"]
    DOCTOR --> AVAILABLE{"هل يوجد طبيب مناسب؟"}
    AVAILABLE -- نعم --> CONFIRM["تأكيد اختيار الطبيب<br/>الحالة: قيد المراجعة"]
    AVAILABLE -- لا --> NO_DOCTOR["لا يوجد طبيب متاح"]
    NO_DOCTOR --> DOCTOR
    CONFIRM --> PAYMENT["إنشاء عملية الدفع"]
    PAYMENT --> PAID{"هل اكتمل الدفع؟"}
    PAID -- لا --> RETRY["إعادة محاولة الدفع"]
    RETRY --> PAYMENT
    PAID -- نعم --> WAITING["إرسال الحالة للطبيب"]
    WAITING --> RESPONSE["انتظار رد الطبيب"]
    RESPONSE --> COMPLETE["استلام رد الطبيب<br/>الحالة: مكتملة"]
    COMPLETE --> RATING["تقييم الطبيب (اختياري)"]
    RATING --> END((نهاية))
```

يوضح هذا المخطط مسار إنشاء الحالة في الموقع. حالة «ملغاة» موجودة ضمن الحالات
المعرفة في النظام، لكن لا يظهر مسار إلغاء للمريض ضمن تدفق الموقع الحالي.

الصورة: [medical-case-state.svg](./medical-case-state.svg)

## 8. مخطط النشاط لإنشاء حالة طبية

```mermaid
flowchart LR
    START((بدء)) --> FORM["المريض: إدخال بيانات الحالة وإرفاق الملفات"]
    FORM --> VALID{"هل البيانات صحيحة؟"}
    VALID -- نعم --> DRAFT["النظام: حفظ الحالة كمسودة"]
    VALID -- لا --> FIX["عرض الأخطاء وتصحيح البيانات"]
    FIX --> FORM
    DRAFT --> DOCTOR["المريض: اختيار طبيب متاح"]
    DOCTOR --> AVAILABLE{"هل يوجد طبيب مناسب؟"}
    AVAILABLE -- نعم --> CONFIRM["تأكيد اختيار الطبيب<br/>الحالة: قيد المراجعة"]
    AVAILABLE -- لا --> RESELECT["اختيار طبيب آخر"]
    RESELECT --> DOCTOR
    CONFIRM --> PAYMENT["المريض: إكمال الدفع"]
    PAYMENT --> PAID{"هل نجح الدفع؟"}
    PAID -- نعم --> SEND["النظام: إرسال الحالة للطبيب"]
    PAID -- لا --> RETRY["إعادة محاولة الدفع"]
    RETRY --> PAYMENT
    SEND --> REVIEW["الطبيب: مراجعة الحالة وإرسال الرد"]
    REVIEW --> COMPLETE["النظام: تحديث الحالة إلى مكتملة"]
    COMPLETE --> RATE{"هل يرغب المريض بالتقييم؟"}
    RATE -- نعم --> SUBMIT_RATING["المريض: إرسال تقييم الطبيب"]
    RATE -- لا --> END((نهاية))
    SUBMIT_RATING --> END
```

الصورة: [medical-case-activity.svg](./medical-case-activity.svg)

**الشكل 4-2: تصميم هيكل المعلومات (تطبيق المنصة الطبية)**
