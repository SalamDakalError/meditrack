# BHIS Firestore Schema & Security Design

## 1. Authentication & Custom Claims
Staff accounts must be created via Firebase Admin SDK or Cloud Functions to include the following custom claims:
- `role`: `admin` | `nurse` | `bhw`
- `barangay`: String (Name of the assigned barangay)

## 2. Global Collection Schema

### `patients/{patientId}`
- **Description**: Core patient registry.
- **Fields**: `firstName`, `lastName`, `middleName`, `birthDate` (Timestamp), `gender`, `contactNumber`, `address`, `barangay`, `city`, `province`, `philHealthId`, `createdAt` (Timestamp), `updatedAt` (Server Timestamp).
- **Sub-collections**:
    - `consultations/{consultationId}`: Visit-scoped records (vitals, chief complaints).
    - `medications/{medId}`: Longitudinal medication history.
    - `allergies/{allergyId}`: Known allergies.
    - `immunizations/{immunizationId}`: Vaccination records.

### `home_visits/{visitId}`
- **Description**: Top-level collection for cross-patient reporting.
- **Fields**: `patientId`, `visitDate`, `remarks`, `barangay`, `staffId`.

### `referrals/{referralId}`
- **Description**: Referrals to higher-level health units.
- **Fields**: `patientId`, `fromUnit`, `toUnit`, `reason`, `status`.

### `follow_up_reminders/{reminderId}`
- **Description**: Task list for BHWs.
- **Fields**: `patientId`, `dueDate`, `taskDescription`, `isCompleted`.

### `satisfaction_surveys/{surveyId}`
- **Description**: Anonymized feedback (Data Privacy compliant).
- **Fields**: No PII allowed. Write-only from client.

## 3. Data Privacy (RA 10173)
All patient records are treated as Sensitive Personal Information. Access is restricted by Auth + Barangay assignment.
