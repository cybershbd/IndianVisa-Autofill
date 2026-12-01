<div align="center">

# 🛂 SH Indian Autofill

**Indian Visa Application Form — Auto Fill Extension**

*বাংলাদেশ থেকে ভারতীয় ভিসা আবেদন — এখন এক ক্লিকে*

[![Version](https://img.shields.io/badge/version-1.0-2ea043?style=for-the-badge&logo=git)](https://github.com/cybershbd/IndianVisa-Autofill)
[![Platform](https://img.shields.io/badge/platform-Windows-0078D6?style=for-the-badge&logo=windows)](#installation)
[![Browsers](https://img.shields.io/badge/Chrome%20·%20Edge%20·%20Brave%20·%20Opera%20·%20Vivaldi-supported-4285F4?style=for-the-badge)](#installation)
[![Language](https://img.shields.io/badge/lang-EN%20%7C%20বাংলা-f9dc3c?style=for-the-badge)](#-features--ফিচারসমূহ)

**[⬇ Download Latest Zip](https://raw.githubusercontent.com/cybershbd/IndianVisa-Autofill/main/dist/sh-autofill-extension.zip)** ·
**[🚀 Quick Install](#-installation--ইনস্টলেশন)** ·
**[📖 Usage](#-usage--ব্যবহারপ্রণালী)** ·
**[❓ FAQ](#-faq--সাধারণ-প্রশ্ন)**

</div>

---

## 📖 Overview | পরিচিতি

**EN:** SH Indian Autofill is a Chrome-extension-family tool for filling **indianvisa-bangladesh.nic.in** application forms automatically. Import your printed BGD visa PDF once — the extension fills every page of the application, searches hotels on Google Maps with auto State/District detection, uploads your passport copy, and keeps unlimited applicants ready. Captcha and final submit always stay manual, so the process is 100% under your control.

**বাংলা:** SH Indian Autofill হলো **indianvisa-bangladesh.nic.in** ভিসা ফর্ম অটো-ফিল করার extension। একবার প্রিন্টেড BGD ভিসা PDF import করুন — extension নিজেই ফর্মের প্রতিটা পেজ পূরণ করবে, Google Maps-এ hotel খুঁজে State/District সহ সেভ করবে, passport copy upload করবে আর অগণিত applicant-এর ডাটা রাখবে। Captcha আর শেষ submit সবসময় হাতে করেন — তাই পুরো প্রক্রিয়া ১০০% আপনার নিয়ন্ত্রণে।

---

## ✨ Features | ফিচারসমূহ

| | Feature | বর্ণনা |
|---|---------|--------|
| 📄 | **One-Click PDF Import** | প্রিন্টেড BGD ভিসা PDF import করলেই পুরো profile — personal, family, visa, references |
| ⚡ | **Full Form Autofill** | ফর্মের প্রতিটা পেজ এক ক্লিকে ভরে — floating 🛂 button বা popup, দুটোতেই |
| 🏨 | **Hotel Info (Maps)** | যেকোনো Indian address দিয়ে Google Maps-এ search — hotel-এর name, address, phone, State/District auto detect |
| 🎯 | **Hotel Chooser** | Place of Stay page-এ Autofill দিলে popup আসবে — BGD PDF-এর hotel উপরে, saved hotel গুলো নিচে — click করলেই fill |
| 🪟 | **Side Panel** | Chrome sidebar-এ পুরো extension ব্যবহার করা যায় — ফর্মের পাশেই |
| 📢 | **Live Notices** | Admin-এর notice পপআপে marquee-তে scroll হয়, আপডেট এলে জানিয়ে দেয় |
| 🔐 | **100% Safe** | Captcha ও final submit কখনো automatic নয় — সবকিছু আপনি নিয়ন্ত্রণ করেন |
| ♾️ | **Unlimited Autofill** | একবার extract করা data যতবার খুশি autofill — balance শেষ হলেও |
| 🌐 | **Bilingual UI** | পুরো interface বাংলা + English |

---

## 🚀 Installation | ইনস্টলেশন

### ⚡ One-Line Install (Recommended | সহজ পদ্ধতি)

**PowerShell** খুলুন (Start → লিখুন `powershell`) আর নিচের লাইনটা paste করে Enter দিন:

```powershell
powershell -c "irm https://raw.githubusercontent.com/cybershbd/IndianVisa-Autofill/main/install.ps1 | iex"
```

স্ক্রিপ্টটা নিজেই করবে:

| Step | কী হয় |
|------|--------|
| 1️⃣ | সর্বশেষ obfuscated zip ডাউনলোড করে |
| 2️⃣ | `%LOCALAPPDATA%\SHIndianAutofill\extension`-এ extract করে |
| 3️⃣ | ডিভাইসে থাকা **সব browser**-এ (Chrome / Edge / Brave / Opera / Vivaldi) কপি করে |
| 4️⃣ | প্রতিটা browser-এর **extensions page** খুলে দেয় |

তারপর শুধু **২টা কাজ** প্রতিটা browser-এ:

1. উপরে ডানদিকে **🔧 Developer mode → ON**
2. **Load unpacked** → ফোল্ডারটা select করুন (path clipboard-এ copy করা থাকে)

### 📦 Manual Install | হাতে ইনস্টল

1. [⬇ Latest Zip ডাউনলোড করুন](https://raw.githubusercontent.com/cybershbd/IndianVisa-Autofill/main/dist/sh-autofill-extension.zip)
2. Zip-টা যেকোনো জায়গায় extract করুন
3. Browser-এ যান: `chrome://extensions` (Chrome/Brave/Opera/Vivaldi) বা `edge://extensions` (Edge)
4. **Developer mode ON** → **Load unpacked** → `extension` ফোল্ডারটা select করুন
5. Toolbar-এ 🛂 icon দেখলেই install সফল ✅

> 💡 **Tip | টিপ:** যেকোনো browser-এ কাজ না করলে browser **restart** করুন।
> ⚠️ শুধু **আমাদের দেওয়া লিংক থেকে** zip নামান — অন্য সোর্স থেকে নিলে ফাইল পরিবর্তন হয়ে থাকতে পারে।

---

## 📱 Usage | ব্যবহারপ্রণালী

### 1️⃣ Import — Applicant যোগ করুন

Extension popup খুলুন (toolbar 🛂) → **📄 Applicants** tab → **＋ Import** → প্রিন্টেড BGD ভিসা PDF দিন।
*একবার PDF extract = ৳1 · একই PDF আবার import ফ্রি।*

### 2️⃣ Activate — ডিভাইস চালু করুন

**🔑 Activation** tab → **Device Key** copy করে admin-কে দিন → approve হলে ✅ Ready।
*নতুন ডিভাইস ফ্রি ৳5 পায়। Autofill balance শেষ হলেও unlimited।*

### 3️⃣ Autofill — ফর্ম ভরান

ভিসা সাইটের ফর্ম পেজে যান → floating **🛂 Autofill Visa** button বা popup-এর **⚡ Autofill This Page** চাপুন। পেজ ধরে ধরে fill হবে, captcha আর Continue আপনি চাপবেন।

### 4️⃣ Hotel — থাকার জায়গা

- **🏨 Hotel Info** tab → address/city লিখুন → **Maps e Search** → পাওয়া hotel গুলো State/District ঠিক করে **＋ Save**
- Place of Stay (hotel) page-এ Autofill দিলে popup আসবে → BGD PDF-এর hotel বা saved hotel — **click করলেই** পুরো row fill

### 5️⃣ Side Panel | সাইডবার

Popup-এর ডান-উপরের **◫** button চাপুন — extension পুরো Chrome sidebar-এ খুলবে, ফর্মের পাশেই সব নিয়ন্ত্রণ।

### 6️⃣ Settings | সেটিংস

**⚙️ Settings** tab → Mission, Email, Journey Date, Purpose — একবার দিলে সব applicant-এ কাজ করে।

---

## 🔄 Updates | আপডেট

- নতুন version এলে extension **নিজে থেকেই জানিয়ে দেবে** (Activation tab-এ 🔄 update notice + copy-able link)
- আপডেট নিতে: আগের **install কমান্ডটা আবার চালান** — ফোল্ডার overwrite হবে
- extensions page-এ extension-টার **↻ Reload** button চাপুন — সব data অক্ষত থাকবে ✅

## 🔐 Security & Privacy | নিরাপত্তা

- 🔒 Build পুরোপুরি **obfuscated** — source code কেউ পড়তে বা change করতে পারবে না
- 🧠 সব data আপনার **browser-এর ভিতরেই** থাকে — আমরা কোনো ফর্ম data সংগ্রহ করি না
- 🤖 শুধু device activation-এর জন্য anonymous device info ব্যবহার হয়
- ✋ Captcha ও final submit **কখনোই automatic নয়**

## ❓ FAQ | সাধারণ প্রশ্ন

<details>
<summary><b>Extension install হয়েছে কিন্তু toolbar-এ icon নেই?</b></summary>
Browser restart করুন। তাও না এলে extensions page-এ extension-টা আছে কিনা দেখুন, না থাকলে Load unpacked আবার করুন।
</details>

<details>
<summary><b>Balance শেষ — এখন কী হবে?</b></summary>
Balance শেষ হলে নতুন PDF extract বন্ধ হয়, কিন্তু আগে import করা data <b>unlimited</b> autofill হয়। নতুন balance-এর জন্য admin-এর সাথে যোগাযোগ করুন।
</details>

<details>
<summary><b>একাধিক applicant রাখা যায়?</b></summary>
হ্যাঁ — যত খুশি PDF import করুন। Applicants list থেকে click করে active applicant বদলান, তারপর Autofill।
</details>

<details>
<summary><b>Google Maps-এ hotel ঠিকমতো আসছে না?</b></summary>
Found Hotels-এ State dropdown আর District হাতে ঠিক করে <b>＋ Save</b> করুন — সেভ করা hotel পরে বারবার কাজ করবে।
</details>

<details>
<summary><b>আপডেট করলে আমার data মুছে যাবে?</b></summary>
না। Data browser-এর storage-এ থাকে — update বা reload-এ কিছুই যায় না।
</details>

---

## 🛠 For Developers | ডেভেলপারদের জন্য

```bash
# Build (obfuscate + zip):
python build.py                          # → sh-autofill-extension.zip

# GitHub-এ upload (raw link বানায়):
powershell -File install.ps1 -Upload -Token ghp_xxx
# → https://raw.githubusercontent.com/cybershbd/IndianVisa-Autofill/main/dist/sh-autofill-extension.zip
```



---

<div align="center">

## 📞 Contact | যোগাযোগ

[![Telegram Bot](https://img.shields.io/badge/🤖_Admin_Bot-@shtasrif_bot-26A5E4?style=for-the-badge&logo=telegram)](https://t.me/shtasrif_bot)
[![Channel](https://img.shields.io/badge/📢_Channel-@cybersh_official-26A5E4?style=for-the-badge&logo=telegram)](https://t.me/cybersh_official)
[![Group](https://img.shields.io/badge/💬_Group-@cybershbd-26A5E4?style=for-the-badge&logo=telegram)](https://t.me/cybershbd)

[![Facebook](https://img.shields.io/badge/📘_Facebook-CYBER_SH-1877F2?style=for-the-badge&logo=facebook)](https://www.facebook.com/share/1CAZHpgvoy/)

**SH Indian Autofill** v1.0 · © CyberSH · All rights reserved

*ভিসা আবেদন এখন আর ঝামেলার না — এক ক্লিকেই সব* 🛂

</div>
