import { FC } from 'react';
import { AlertTriangle, Shield, Activity, MapPin } from 'lucide-react';

interface RiskBadgeProps {
  level: 'low' | 'medium' | 'high' | 'critical';
  size?: 'sm' | 'md' | 'lg';
}

export const RiskBadge: FC<RiskBadgeProps> = ({ level, size = 'md' }) => {
  const config = {
    low: {
      bg: 'bg-emerald-100',
      text: 'text-emerald-700',
      border: 'border-emerald-200',
      icon: Shield,
      label: 'Low Risk',
    },
    medium: {
      bg: 'bg-amber-100',
      text: 'text-amber-700',
      border: 'border-amber-200',
      icon: Activity,
      label: 'Medium Risk',
    },
    high: {
      bg: 'bg-orange-100',
      text: 'text-orange-700',
      border: 'border-orange-200',
      icon: AlertTriangle,
      label: 'High Risk',
    },
    critical: {
      bg: 'bg-red-100',
      text: 'text-red-700',
      border: 'border-red-200',
      icon: MapPin,
      label: 'Critical',
    },
  };

  const { bg, text, border, icon: Icon, label } = config[level];
  const sizeClasses = {
    sm: 'text-xs px-2 py-0.5',
    md: 'text-sm px-2.5 py-1',
    lg: 'text-base px-3 py-1.5',
  };

  return (
    <span className={`inline-flex items-center gap-1.5 rounded-full font-medium border ${bg} ${text} ${border} ${sizeClasses[size]}`}>
      <Icon size={size === 'sm' ? 12 : size === 'md' ? 14 : 16} />
      {label}
    </span>
  );
};
