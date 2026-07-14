"""
KLA WasteNet MVP — Seed initial data
Creates admin, sample collector, service fee, and demo accounts
"""
from django.core.management.base import BaseCommand
from django.utils import timezone
from wastenet.apps.accounts.models import User, CollectorProfile, ResidentProfile
from wastenet.apps.payments.models import ServiceFee


class Command(BaseCommand):
    help = 'Seed initial MVP data: admin, collectors, service fee'

    def handle(self, *args, **options):
        self.stdout.write('🌱 Seeding KLA WasteNet MVP data...')

        # Service Fee
        fee, _ = ServiceFee.objects.get_or_create(
            name='Monthly Service Fee',
            defaults={'amount_ugx': 45000, 'is_active': True}
        )
        self.stdout.write(f'  ✅ Service fee: UGX {fee.amount_ugx:,.0f}/month')

        # Admin
        if not User.objects.filter(username='admin').exists():
            admin = User.objects.create_user(
                username='admin',
                email='admin@klawastenet.go.ug',
                password='Admin@2024',
                first_name='System',
                last_name='Administrator',
                role='admin',
                division='central',
                phone='+256700000001',
                is_staff=True,
                is_superuser=True,
            )
            self.stdout.write(f'  ✅ Admin: admin / Admin@2024')
        else:
            self.stdout.write('  ℹ️  Admin already exists')

        # Collectors
        collectors_data = [
            {
                'username': 'collector1',
                'first_name': 'John',
                'last_name': 'Ssebatta',
                'phone': '+256701000001',
                'division': 'central',
                'employee_id': 'COL001',
                'vehicle_type': 'truck',
                'vehicle_number': 'UAR 001T',
            },
            {
                'username': 'collector2',
                'first_name': 'Mary',
                'last_name': 'Nakato',
                'phone': '+256701000002',
                'division': 'central',
                'employee_id': 'COL002',
                'vehicle_type': 'pickup',
                'vehicle_number': 'UAR 002P',
            },
        ]

        for cd in collectors_data:
            if not User.objects.filter(username=cd['username']).exists():
                user = User.objects.create_user(
                    username=cd['username'],
                    email=f"{cd['username']}@klawastenet.go.ug",
                    password='Collector@2024',
                    first_name=cd['first_name'],
                    last_name=cd['last_name'],
                    phone=cd['phone'],
                    role='collector',
                    division=cd['division'],
                )
                CollectorProfile.objects.create(
                    user=user,
                    employee_id=cd['employee_id'],
                    vehicle_type=cd['vehicle_type'],
                    vehicle_number=cd['vehicle_number'],
                    assigned_division=cd['division'],
                )
                self.stdout.write(f"  ✅ Collector: {cd['username']} / Collector@2024")

        # Demo resident
        if not User.objects.filter(username='resident1').exists():
            resident = User.objects.create_user(
                username='resident1',
                email='resident1@example.com',
                password='Resident@2024',
                first_name='Grace',
                last_name='Namukasa',
                role='resident',
                division='central',
                phone='+256702000001',
                address='Plot 12, Nakasero Road, Central Division',
                parish='Nakasero',
                zone='Zone A',
            )
            ResidentProfile.objects.create(
                user=resident,
                service_status='pending_payment',
            )
            self.stdout.write('  ✅ Demo resident: resident1 / Resident@2024')

        self.stdout.write(self.style.SUCCESS('\n✅ Seed complete! Login credentials:'))
        self.stdout.write('  Admin:     admin / Admin@2024')
        self.stdout.write('  Collector: collector1 / Collector@2024')
        self.stdout.write('  Resident:  resident1 / Resident@2024')
