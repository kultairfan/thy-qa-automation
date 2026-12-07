@THY-52 @smoke
Feature: THY-52 BlazeDemo - Flight prices on the results page

Scenario: Verify each flight row shows a price
Given I open the BlazeDemo home page
When I search flights from "Paris" to "Rome"
Then I should see the heading "Flights from Paris to Rome:"
And I should see at least 1 flight
And each row should display "$"
