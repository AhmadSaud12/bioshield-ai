"""Explainability utilities for BioShield-AI risk scoring."""

from typing import Dict, List, Any


class ExplainabilityEngine:
    """Generates human-readable explanations for risk scores."""

    RISK_LEVEL_DESCRIPTIONS = {
        "low": "Normal biosecurity conditions. No immediate action required.",
        "medium": "Elevated risk detected. Increased monitoring recommended.",
        "high": "Significant risk factors present. Immediate biosecurity review required.",
        "critical": "Critical risk level. Emergency protocols should be activated.",
    }

    FACTOR_DESCRIPTIONS = {
        "feed_intake_delta": {
            "high": "Significant feed intake drop detected. May indicate disease or stress.",
            "low": "Feed intake within normal range.",
        },
        "water_consumption_delta": {
            "high": "Water consumption deviation detected. Monitor for health issues.",
            "low": "Water consumption within normal range.",
        },
        "mortality_rate": {
            "high": "Mortality rate above threshold. Immediate investigation required.",
            "low": "Mortality rate within acceptable range.",
        },
        "disinfection_compliance": {
            "high": "Disinfection protocols not consistently followed.",
            "low": "Disinfection compliance satisfactory.",
        },
        "visitor_frequency": {
            "high": "High visitor traffic increases contamination risk.",
            "low": "Visitor frequency within safe limits.",
        },
        "historical_baseline": {
            "high": "Significant deviation from historical performance.",
            "low": "Performance consistent with historical baseline.",
        },
    }

    @classmethod
    def explain_risk_level(cls, level: str) -> str:
        """Get human-readable description for risk level."""
        return cls.RISK_LEVEL_DESCRIPTIONS.get(level, "Unknown risk level.")

    @classmethod
    def explain_factor(cls, factor_name: str, contribution: float, threshold: float = 0.1) -> str:
        """Generate explanation for a contributing factor."""
        severity = "high" if contribution > threshold else "low"
        descriptions = cls.FACTOR_DESCRIPTIONS.get(factor_name, {})
        return descriptions.get(severity, f"Factor: {factor_name} = {contribution:.4f}")

    @classmethod
    def build_explanation(
        cls,
        score: float,
        risk_level: str,
        contributing_factors: List[Dict[str, float]],
        rule_violations: List[str],
    ) -> Dict[str, Any]:
        """Build a complete explanation for a risk score."""
        top_factors = contributing_factors[:3] if contributing_factors else []

        return {
            "score": score,
            "risk_level": risk_level,
            "summary": cls.explain_risk_level(risk_level),
            "top_risks": [
                {
                    "factor": f["factor"],
                    "contribution": f["contribution"],
                    "description": cls.explain_factor(f["factor"], f["contribution"]),
                }
                for f in top_factors
            ],
            "violations": rule_violations,
            "recommendations": cls._generate_recommendations(risk_level, rule_violations),
        }

    @classmethod
    def _generate_recommendations(cls, risk_level: str, violations: List[str]) -> List[str]:
        """Generate actionable recommendations based on violations."""
        recommendations = []

        if risk_level in ("high", "critical"):
            recommendations.append("Activate enhanced biosecurity protocols immediately.")
            recommendations.append("Notify farm manager and veterinary team.")

        for violation in violations:
            if "mortality" in violation.lower():
                recommendations.append("Conduct post-mortem examination on recent fatalities.")
            if "feed" in violation.lower():
                recommendations.append("Check feed quality and storage conditions.")
            if "water" in violation.lower():
                recommendations.append("Inspect water supply system for contamination.")
            if "disinfection" in violation.lower():
                recommendations.append("Reinforce disinfection schedule compliance.")
            if "visitor" in violation.lower():
                recommendations.append("Review and restrict non-essential visitor access.")

        if not recommendations:
            recommendations.append("Continue standard monitoring protocols.")

        return list(dict.fromkeys(recommendations))

    @staticmethod
    def format_score_card(explanation: Dict[str, Any]) -> str:
        """Format explanation as a readable score card."""
        lines = [
            "=" * 50,
            f"  RISK SCORE: {explanation['score']}/100",
            f"  LEVEL: {explanation['risk_level'].upper()}",
            "=" * 50,
            "",
            f"Summary: {explanation['summary']}",
            "",
            "Top Contributing Factors:",
        ]

        for factor in explanation.get("top_risks", []):
            lines.append(f"  - {factor['factor']}: {factor['contribution']:.4f}")
            lines.append(f"    {factor['description']}")

        if explanation.get("violations"):
            lines.extend(["", "Rule Violations:"])
            for v in explanation["violations"]:
                lines.append(f"  ! {v}")

        lines.extend(["", "Recommendations:"])
        for rec in explanation.get("recommendations", []):
            lines.append(f"  > {rec}")

        lines.append("=" * 50)
        return "\n".join(lines)
