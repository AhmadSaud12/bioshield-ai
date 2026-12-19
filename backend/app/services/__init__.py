from app.services.risk_scoring import calculate_risk_score
from app.services.contact_tracing import trace_contacts
from app.core.database import SessionLocal
from app.models.shed_flock import ShedFlock
from app.models.alert import Alert, AlertSeverity
import logging

logger = logging.getLogger("bioshield.background")

def run_risk_scoring_job():
    db = SessionLocal()
    try:
        sheds = db.query(ShedFlock).all()
        for shed in sheds:
            risk = calculate_risk_score(db, shed.id)
            if risk and risk.score >= 70:
                existing = db.query(Alert).filter(Alert.shed_id == shed.id, Alert.status == "open").first()
                if not existing:
                    alert = Alert(
                        shed_id=shed.id,
                        alert_type="high_risk",
                        severity=AlertSeverity.CRITICAL if risk.score >= 90 else AlertSeverity.HIGH,
                        message=f"Risk score {risk.score} detected for shed {shed.name}",
                        status="open",
                    )
                    db.add(alert)
        db.commit()
        logger.info("Risk scoring job completed")
    except Exception as exc:
        db.rollback()
        logger.exception("Risk scoring job failed: %s", exc)
    finally:
        db.close()
