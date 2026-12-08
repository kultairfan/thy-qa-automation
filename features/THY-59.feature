@THY-59 @smoke
Feature: THY-59 BlazeDemo - Invalid card number is rejected

  Scenario: Invalid card number is rejected
    Given I open the BlazeDemo home page
    When I search flights from "Paris" to "London"
    Then I should see the heading "Flights from Paris to London:"
    Then I should see at least 1 flight
    Then every flight should have a "Choose This Flight" button
    When I choose flight number 1 from the list
    When I fill the "name" field with "Test Passenger"
    When I fill the "address" field with "123 Test St"
    When I fill the "city" field with "Test City"
    When I fill the "state" field with "Test State"
    When I fill the "zip code" field with "12345"
    When I fill the "name on card" field with "Test Passenger"
    When I fill the "card number" field with "1234"
    When I purchase the flight
    Then I should see the text "Invalid card number"
    Then no booking should be created
