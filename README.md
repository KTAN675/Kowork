Flutter Version: 3.41.0
Managed via FVM


# Kowork Vendor App (Flutter)

Vendor application for Kowork platform.  
Allows vendors/sales users to login via OTP, complete onboarding, and manage leads from dashboard.

Built with Flutter + GetX using modular clean structure for future API integration.

---

## 🛠 Tech Stack

- Flutter (FVM managed)
- GetX (routing + state management)
- Clean modular architecture
- Google Fonts (Inter + Poppins)
- Gradient-based theme system

---

## 📂 Project Structure
lib/
│
├── constants/ # Theme, colors, config, global styles
├── utils/ # Helpers (gradient text, toast, etc.)
├── routes/ # App routes & pages
│
├── data/
│ ├── models/ # API models (future)
│ └── repositories/ # API repositories (future)
│
├── modules/
│ ├── auth/
│ │ ├── login_type/
│ │ ├── role_select/
│ │ └── otp_login/
│ │
│ ├── onboarding/
│ │ └── company_form/
│ │
│ └── dashboard/ # Dashboard & lead management (next phase)
│
└── main.dart


---

## Authentication & Onboarding Flow

### Login Flow
LoginType → OTP (login) → Dashboard


### Signup Flow    
LoginType → RoleSelect → OTP (signup) → CompanyForm → Success → Dashboard

### Test Credentials
Mobile: 8111111111
OTP: 1234


---

## Theme Guidelines

Theme file: constants/app_theme.dart


- Primary gradient: `#FF0303 → #990202`
- Primary font: **Inter**
- Secondary font: **Poppins**

Always use: AppColors.
AppTextStyles.


Avoid hardcoded colors and fonts.

---

## State Management Rules

- Controllers contain logic only
- UI widgets should remain simple
- Use `GetBuilder` for state updates
- Navigation must use route constants

Example: Get.toNamed(Routes.dashboard);

## API Integration Design (Future Ready)

Controllers must NOT call APIs directly.

Correct architecture:
UI → Controller → Repository → ApiClient → Server



---

## Debug / Testing Config

Optional flags can be placed in:constants/app_config.dart

Example:
skipFormValidation = true
mockApi = true

Disable before production release.

---

## Adding a New Feature Module

Create:

modules/<feature_name>/


Each module should include:

view.dart
controller.dart
binding.dart


Register the route in:

routes/app_pages.dart


---

## Running the Project

Using FVM:

fvm flutter pub get
fvm flutter run


Without FVM:

flutter pub get
flutter run


---

## Development Notes

- Match UI with Figma designs
- Reuse widgets whenever possible
- Keep controllers small and focused
- Do not place API logic in UI files
- Maintain folder structure consistency

---

## Upcoming Development

- Dashboard UI & lead listing
- Vendor profile section
- Notifications
- Backend API integration

---

## Maintainer

Kowork Vendor Flutter App  
Modular architecture with GetX
