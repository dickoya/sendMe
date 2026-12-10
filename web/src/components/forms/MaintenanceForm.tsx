import { useState, type FormEvent } from 'react';
import { useTranslation } from 'react-i18next';
import { format } from 'date-fns';
import { Wrench, Calendar, Clock } from 'lucide-react';
import Input from '@/components/ui/Input';
import Button from '@/components/ui/Button';
import { adminService } from '@/services/adminService';
import { useToast } from '@/store/notification/toastContext';
import { getErrorMessage } from '@/lib/utils';
import { formatDate } from '@/utils/formatDate';

/**
 * Valeur minimale sélectionnable pour un champ `datetime-local`
 * (date et heure actuelles, à la minute près).
 */
function getMinDateTime(): string {
    return format(new Date(), "yyyy-MM-dd'T'HH:mm");
}

/**
 * Formulaire d'envoi d'une notification de maintenance.
 *
 * Namespace "admin" (clés settings.maintenance.*).
 *
 * La date est saisie via un champ `datetime-local` (sélecteur natif)
 * et ne peut pas être antérieure à la date actuelle : l'attribut `min`
 * bloque la sélection dans le calendrier et une validation explicite
 * couvre la saisie manuelle. La date est ensuite formatée en français
 * ("15 juin 2025 à 02:00") avant l'envoi, car l'email de maintenance
 * est toujours rédigé en français.
 */
function MaintenanceForm() {
    const { t } = useTranslation('admin');
    const { showToast } = useToast();
    const [date, setDate] = useState('');
    const [duration, setDuration] = useState('');
    const [isSubmitting, setIsSubmitting] = useState(false);
    const [error, setError] = useState<string | null>(null);

    const handleSubmit = async (e: FormEvent) => {
        e.preventDefault();
        setError(null);

        if (!date.trim() || !duration.trim()) {
            setError(t('settings.maintenance.errors.fieldsRequired'));
            return;
        }

        const maintenanceDate = new Date(date);
        if (Number.isNaN(maintenanceDate.getTime())) {
            setError(t('settings.maintenance.errors.fieldsRequired'));
            return;
        }

        if (maintenanceDate.getTime() < Date.now()) {
            setError(t('settings.maintenance.errors.pastDate'));
            return;
        }

        setIsSubmitting(true);
        try {
            await adminService.sendMaintenanceNotification(formatDate(date), duration.trim());
            showToast(t('settings.maintenance.toasts.success'), 'success');
            setDate('');
            setDuration('');
        } catch (err) {
            setError(getErrorMessage(err));
        } finally {
            setIsSubmitting(false);
        }
    };

    return (
        <form onSubmit={handleSubmit} className="flex flex-col gap-4">
            <Input
                label={t('settings.maintenance.dateLabel')}
                type="datetime-local"
                step={60}
                min={getMinDateTime()}
                icon={<Calendar size={16} />}
                value={date}
                onChange={(e) => setDate(e.target.value)}
                hint={t('settings.maintenance.dateHint')}
                required
            />

            <Input
                label={t('settings.maintenance.durationLabel')}
                placeholder={t('settings.maintenance.durationPlaceholder')}
                icon={<Clock size={16} />}
                value={duration}
                onChange={(e) => setDuration(e.target.value)}
                required
            />

            {error && (
                <div className="rounded-lg bg-danger-50 px-3 py-2 text-sm text-danger-600">{error}</div>
            )}

            <Button type="submit" loading={isSubmitting} icon={<Wrench size={16} />} className="self-start">
                {t('settings.maintenance.submitButton')}
            </Button>
        </form>
    );
}

export default MaintenanceForm;