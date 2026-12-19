import os
from sqlalchemy.orm import Session
from app.core.database import SessionLocal, engine, Base
from app.core.security import get_password_hash
from app.models.user import User, UserRole
from app.models.farm import Farm
from app.models.zone import Zone, AnimalType
from app.models.shed_flock import ShedFlock
from app.models.animal import Animal, AnimalStatus
from app.models.lab import Lab
from app.models.outbreak import Outbreak
from app.models.advisory import Advisory
from app.models.vet_center import VetCenter
from datetime import datetime, timedelta

def seed():
    db = SessionLocal()
    try:
        Base.metadata.create_all(bind=engine)
        if db.query(User).count() == 0:
            owner = User(email="owner@bioshield.ai", hashed_password=get_password_hash("owner123"), full_name="Farm Owner", role=UserRole.OWNER)
            vet = User(email="vet@bioshield.ai", hashed_password=get_password_hash("vet123"), full_name="Dr. Vet", role=UserRole.VET)
            gov = User(email="gov@bioshield.ai", hashed_password=get_password_hash("gov123"), full_name="Gov Authority", role=UserRole.GOV_AUTHORITY)
            worker1 = User(email="worker1@bioshield.ai", hashed_password=get_password_hash("worker123"), full_name="Worker One", role=UserRole.WORKER)
            worker2 = User(email="worker2@bioshield.ai", hashed_password=get_password_hash("worker123"), full_name="Worker Two", role=UserRole.WORKER)
            db.add_all([owner, vet, gov, worker1, worker2])
            db.commit()

            farm = Farm(name="Demo Farm", location="12.9716, 77.5946", latitude=12.9716, longitude=77.5946, owner_id=owner.id)
            db.add(farm)
            db.commit()
            db.refresh(farm)

            zone_a = Zone(farm_id=farm.id, zone_name="Zone A - Cows", zone_code="ZONE-A", animal_type=AnimalType.COW, description="Cow housing zone")
            zone_b = Zone(farm_id=farm.id, zone_name="Zone B - Pigs", zone_code="ZONE-B", animal_type=AnimalType.PIG, description="Pig housing zone")
            zone_c = Zone(farm_id=farm.id, zone_name="Zone C - Poultry", zone_code="ZONE-C", animal_type=AnimalType.POULTRY, description="Poultry sheds")
            db.add_all([zone_a, zone_b, zone_c])
            db.commit()
            db.refresh(zone_a)
            db.refresh(zone_b)
            db.refresh(zone_c)

            shed1 = ShedFlock(farm_id=farm.id, zone_id=zone_a.id, name="Cow Shed 1", shed_code="COW-01", location="North Block", latitude=12.972, longitude=77.595, flock_species="Holstein", initial_count=50, current_count=48)
            shed2 = ShedFlock(farm_id=farm.id, zone_id=zone_b.id, name="Pig Shed 1", shed_code="PIG-01", location="East Block", latitude=12.971, longitude=77.596, flock_species="Yorkshire", initial_count=100, current_count=98)
            shed3 = ShedFlock(farm_id=farm.id, zone_id=zone_c.id, name="Poultry Shed 1", shed_code="POULTRY-01", location="South Block", latitude=12.970, longitude=77.594, flock_species="Broiler", initial_count=500, current_count=495)
            db.add_all([shed1, shed2, shed3])
            db.commit()
            db.refresh(shed1)
            db.refresh(shed2)
            db.refresh(shed3)

            animal1 = Animal(animal_tag_id="COW-001", animal_name="Bessie", animal_type="cow", zone_id=zone_a.id, shed_id=shed1.id, breed="Holstein", age_months=24, weight_kg=450.0, status=AnimalStatus.HEALTHY)
            animal2 = Animal(animal_tag_id="COW-002", animal_name="Daisy", animal_type="cow", zone_id=zone_a.id, shed_id=shed1.id, breed="Holstein", age_months=18, weight_kg=380.0, status=AnimalStatus.HEALTHY)
            animal3 = Animal(animal_tag_id="PIG-001", animal_name="Porky", animal_type="pig", zone_id=zone_b.id, shed_id=shed2.id, breed="Yorkshire", age_months=6, weight_kg=80.0, status=AnimalStatus.HEALTHY)
            animal4 = Animal(animal_tag_id="POULTRY-001", animal_name="Flock A", animal_type="poultry", zone_id=zone_c.id, shed_id=shed3.id, breed="Broiler", age_months=2, weight_kg=2.5, status=AnimalStatus.HEALTHY)
            db.add_all([animal1, animal2, animal3, animal4])
            db.commit()

            lab1 = Lab(lab_name="District Vet Lab", address="123 Main St", contact_number="+91-9876543210", email="lab@example.com", lab_type="veterinary")
            lab2 = Lab(lab_name="State Animal Health Center", address="456 Hospital Rd", contact_number="+91-9876543211", email="state@example.com", lab_type="government")
            db.add_all([lab1, lab2])
            db.commit()

            outbreak1 = Outbreak(outbreak_id="OUT-001", disease_name="Avian Influenza", latitude=12.95, longitude=77.60, distance_km=4.5, severity="high", reported_at=datetime.utcnow() - timedelta(days=2), notes="Reported in nearby district")
            db.add(outbreak1)
            db.commit()

            advisory1 = Advisory(advisory_id="ADV-001", title="Increase ventilation in Shed 1", message="Humidity levels are rising. Increase ventilation to prevent respiratory issues.", language="en", target_roles="worker,vet", target_zone_ids=str(zone_c.id), priority="high")
            db.add(advisory1)
            db.commit()

            vet_center1 = VetCenter(name="Community Vet Clinic", address="789 Clinic Lane", latitude=12.975, longitude=77.590, contact_number="+91-9876543212", email="clinic@example.com", center_type="clinic")
            db.add(vet_center1)
            db.commit()

            print("Seed completed with zones, animals, labs, outbreaks, advisories, and vet centers")
        else:
            print("Data already exists")
    finally:
        db.close()

if __name__ == "__main__":
    seed()