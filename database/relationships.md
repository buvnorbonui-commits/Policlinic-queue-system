
# Database Relationships

## Users
- One user can have many appointments.
- One user can have many notifications.
- One user can write many reviews.
- One user can have one doctor profile.

## Departments
- One department can have many doctors.

## Doctors
- One doctor belongs to one department.
- One doctor can have many appointments.
- One doctor can receive many reviews.

## Appointments
- One appointment belongs to one user.
- One appointment belongs to one doctor.
- One appointment can have one review.

## Notifications
- Each notification belongs to one user.

## Reviews
- Each review belongs to one user.
- Each review belongs to one doctor.
- Each review can reference one appointment.
