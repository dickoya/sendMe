import { describe, it, expect, vi, beforeEach } from 'vitest';
import { render, screen, fireEvent, waitFor } from '@testing-library/react';
import MaintenanceForm from '../MaintenanceForm';

const sendMaintenanceNotification = vi.fn();
const showToast = vi.fn();

vi.mock('@/services/adminService', () => ({
    adminService: {
        sendMaintenanceNotification: (...args: unknown[]) => sendMaintenanceNotification(...args),
    },
}));

vi.mock('@/store/notification/toastContext', () => ({
    useToast: () => ({ showToast }),
}));

// Mock de la traduction pour éviter l'initialisation d'i18next dans les tests.
vi.mock('react-i18next', () => ({
    useTranslation: () => ({
        t: (key: string) => {
            const map: Record<string, string> = {
                'settings.maintenance.dateLabel': 'Date et heure de la maintenance',
                'settings.maintenance.dateHint': 'La date doit être postérieure à maintenant',
                'settings.maintenance.durationLabel': 'Durée estimée',
                'settings.maintenance.durationPlaceholder': '2 heures',
                'settings.maintenance.submitButton': 'Envoyer la notification',
                'settings.maintenance.errors.fieldsRequired': 'Veuillez renseigner la date et la durée',
                'settings.maintenance.errors.pastDate':
                    'La date de la maintenance ne peut pas être antérieure à la date actuelle',
                'settings.maintenance.toasts.success': 'Notification de maintenance envoyée',
            };
            return map[key] ?? key;
        },
    }),
}));

/**
 * Remplit les champs du formulaire et le soumet.
 * `fireEvent.change` est utilisé car jsdom ne gère pas la saisie
 * caractère par caractère des champs `datetime-local`.
 */
function submitForm(date: string, duration = '2 heures') {
    const form = document.querySelector('form') as HTMLFormElement;
    const [dateInput, durationInput] = Array.from(form.querySelectorAll('input'));

    fireEvent.change(dateInput, { target: { value: date } });
    fireEvent.change(durationInput, { target: { value: duration } });
    fireEvent.submit(form);
}

describe('MaintenanceForm', () => {
    beforeEach(() => {
        vi.clearAllMocks();
    });

    it('utilise un champ date/heure natif avec une borne minimale', () => {
        render(<MaintenanceForm />);

        const dateInput = screen.getByLabelText(/date et heure de la maintenance/i);
        expect(dateInput).toHaveAttribute('type', 'datetime-local');

        // La borne minimale correspond à l'instant présent (à la minute près).
        const min = dateInput.getAttribute('min');
        expect(min).toMatch(/^\d{4}-\d{2}-\d{2}T\d{2}:\d{2}$/);
        expect(new Date(min as string).getTime()).toBeLessThanOrEqual(Date.now());
    });

    it('refuse une date antérieure à la date actuelle', async () => {
        render(<MaintenanceForm />);
        submitForm('2020-01-15T10:30');

        expect(
            await screen.findByText(/ne peut pas être antérieure à la date actuelle/i)
        ).toBeInTheDocument();
        expect(sendMaintenanceNotification).not.toHaveBeenCalled();
        expect(showToast).not.toHaveBeenCalled();
    });

    it('envoie une date future formatée en français', async () => {
        sendMaintenanceNotification.mockResolvedValueOnce(undefined);
        render(<MaintenanceForm />);
        submitForm('2030-01-15T10:30');

        await waitFor(() => {
            expect(sendMaintenanceNotification).toHaveBeenCalledWith(
                '15 janvier 2030 à 10:30',
                '2 heures'
            );
        });
        expect(showToast).toHaveBeenCalledWith('Notification de maintenance envoyée', 'success');
    });

    it('valide que les deux champs sont renseignés', async () => {
        render(<MaintenanceForm />);
        fireEvent.submit(document.querySelector('form') as HTMLFormElement);

        expect(
            await screen.findByText(/veuillez renseigner la date et la durée/i)
        ).toBeInTheDocument();
        expect(sendMaintenanceNotification).not.toHaveBeenCalled();
    });
});
