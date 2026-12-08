import { Then } from './fixtures';

Then('no booking should be created', async ({ paymentPage }) => {
  await paymentPage.verifyNoBookingCreated();
});
