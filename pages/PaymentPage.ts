import { expect, type Page } from '@playwright/test';

export class PaymentPage {
  constructor(readonly page: Page) {}

  async verifyNoBookingCreated() {
    await expect(this.page).not.toHaveURL(/confirmation/);
  }
}
