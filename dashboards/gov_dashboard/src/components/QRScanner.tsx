import { useState, useRef, useEffect } from 'react';
import { useQRScanner } from '../hooks/useApi';
import { Card } from '@bioshield/shared';
import { ScanLine, Camera, XCircle, CheckCircle, MapPin, FileText } from 'lucide-react';

export function QRScanner() {
  const { result, scanning, scan } = useQRScanner();
  const videoRef = useRef<HTMLVideoElement>(null);
  const [cameraError, setCameraError] = useState(false);

  const startCamera = async () => {
    try {
      setCameraError(false);
      const stream = await navigator.mediaDevices.getUserMedia({ video: { facingMode: 'environment' } });
      if (videoRef.current) {
        videoRef.current.srcObject = stream;
      }
    } catch (err) {
      setCameraError(true);
    }
  };

  useEffect(() => {
    startCamera();
    return () => {
      if (videoRef.current?.srcObject) {
        (videoRef.current.srcObject as MediaStream).getTracks().forEach(track => track.stop());
      }
    };
  }, []);

  const handleManualScan = () => {
    scan();
  };

  return (
    <div className="space-y-4">
      <Card title="Farm-to-Fork QR Scanner" subtitle="Scan QR codes to verify farm certification and status">
        {!result ? (
          <div className="space-y-4">
            <div className="relative bg-slate-100 rounded-xl overflow-hidden h-[400px] flex items-center justify-center">
              {cameraError ? (
                <div className="text-center p-6">
                  <XCircle size={48} className="mx-auto mb-3 text-red-500" />
                  <p className="text-slate-600 mb-4">Camera access unavailable</p>
                  <button
                    onClick={handleManualScan}
                    className="px-6 py-3 bg-blue-600 text-white rounded-lg hover:bg-blue-700 flex items-center gap-2 mx-auto"
                  >
                    <ScanLine size={18} />
                    Simulate QR Scan
                  </button>
                </div>
              ) : (
                <>
                  <video ref={videoRef} autoPlay playsInline muted className="w-full h-full object-cover" />
                  <div className="absolute inset-0 flex items-center justify-center pointer-events-none">
                    <div className="w-64 h-64 border-2 border-blue-500 rounded-lg opacity-50" />
                  </div>
                  <div className="absolute bottom-4 left-1/2 -translate-x-1/2">
                    <button
                      onClick={handleManualScan}
                      disabled={scanning}
                      className="px-6 py-3 bg-blue-600 text-white rounded-lg hover:bg-blue-700 disabled:opacity-50 flex items-center gap-2 shadow-lg"
                    >
                      <Camera size={18} />
                      {scanning ? 'Scanning...' : 'Scan QR Code'}
                    </button>
                  </div>
                </>
              )}
            </div>
            <div className="text-center text-sm text-slate-500">
              Position the QR code within the frame and tap Scan
            </div>
          </div>
        ) : (
          <div className="space-y-4">
            <div className="flex items-center gap-3 p-4 bg-emerald-50 rounded-lg border border-emerald-200">
              <CheckCircle size={24} className="text-emerald-600" />
              <div>
                <h3 className="font-semibold text-emerald-900">QR Code Verified</h3>
                <p className="text-sm text-emerald-700">Farm identity and certification confirmed</p>
              </div>
            </div>

            <div className="grid grid-cols-1 md:grid-cols-2 gap-4">
              <div className="space-y-3">
                <div className="flex items-center gap-3">
                  <MapPin size={18} className="text-slate-400" />
                  <div>
                    <p className="text-sm text-slate-500">Farm</p>
                    <p className="font-semibold text-slate-900">{result.farmName}</p>
                  </div>
                </div>
                <div className="flex items-center gap-3">
                  <FileText size={18} className="text-slate-400" />
                  <div>
                    <p className="text-sm text-slate-500">Location</p>
                    <p className="font-semibold text-slate-900">{result.location}</p>
                  </div>
                </div>
              </div>
              <div className="space-y-3">
                <div className="flex items-center gap-3">
                  <FileText size={18} className="text-slate-400" />
                  <div>
                    <p className="text-sm text-slate-500">Certification</p>
                    <p className="font-semibold text-slate-900">{result.certification}</p>
                  </div>
                </div>
                <div className="flex items-center gap-3">
                  <CheckCircle size={18} className="text-slate-400" />
                  <div>
                    <p className="text-sm text-slate-500">Last Inspection</p>
                    <p className="font-semibold text-slate-900">{result.lastInspection}</p>
                  </div>
                </div>
              </div>
            </div>

            <div className="flex items-center gap-3 pt-4 border-t border-slate-200">
              <div className="text-sm text-slate-500">Risk Level:</div>
              <span className={`inline-flex items-center px-3 py-1 rounded-full text-sm font-medium ${
                result.riskLevel === 'low' ? 'bg-emerald-100 text-emerald-700' :
                result.riskLevel === 'medium' ? 'bg-amber-100 text-amber-700' :
                result.riskLevel === 'high' ? 'bg-orange-100 text-orange-700' :
                'bg-red-100 text-red-700'
              }`}>
                {result.riskLevel.toUpperCase()}
              </span>
            </div>

            <button
              onClick={() => {
                if (videoRef.current?.srcObject) {
                  (videoRef.current.srcObject as MediaStream).getTracks().forEach(track => track.stop());
                }
              }}
              className="w-full py-2 border border-slate-300 rounded-lg hover:bg-slate-50 text-sm font-medium"
            >
              Scan Another Code
            </button>
          </div>
        )}
      </Card>
    </div>
  );
}
