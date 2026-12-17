# Week 7 Lab – Dart Fundamentals

NAME: James Benedict C. Marte

SECTION: BSIT 3.7

## Files
- campus_brew_receipt.dart – Campus Brew order receipt (Parts 2–8)
- print_shop.dart – Campus Print Shop bill (Part 10)

## How to run
Copy a file's code into https://dartpad.dev and click Run.

## Checkpoint 3

1. price1 uses double because prices can contain decimal values.

2. qty1 uses int because the quantity is a whole number.

3. isPickup uses bool because bool only stores true or false.

## Checkpoint 7

1. Ana got the student voucher because she is a student and her subtotal is at least PHP 250.

2. Delivery was not free because she chose delivery instead of pickup, and her total after the voucher did not reach PHP 300.

3. We use ~/ because it only returns the whole number when dividing, which is needed to calculate the reward points.

## Checkpoint 8

| Order                    | Student voucher | Delivery  | TOTAL      | Change     | Points |
| :----------------------- | :-------------- | :-------- | :--------- | :--------- | :----- |
| A — Ana                  | -PHP 15.50      | PHP 29.50 | PHP 310.75 | PHP 89.25  | 6      |
| A with isStudent = false | Not eligible    | PHP 29.50 | PHP 326.25 | PHP 73.75  | 6      |
| B — Ben                  | Not eligible    | FREE      | PHP 295.75 | PHP 4.25   | 5      |
| C — Carla                | -PHP 15.50      | FREE      | PHP 321.00 | PHP 179.00 | 6      |

5. Carla got free delivery because her total after applying the student voucher is PHP 321.00, which is more than PHP 300 minimum for free delivery.

## Checkpoint 9

| Bug | What DartPad said (or printed)                                                                                                                          | What was wrong                                          | Your fixed line                                      |
| :-- | :------------------------------------------------------------------------------------------------------------------------------------------------------ | :------------------------------------------------------ | :--------------------------------------------------- |
| 1  | Expected to find ';'. | Missing semicolon at the end of the String declaration. | String drink = 'Iced Coffee'; |
| 2  | A value of type 'double' can't be assigned to a variable of type 'int'. | int cannot store decimal numbers. | double price = 65.25; |
| 3  | The final variable 'shop' can only be set once. Try making 'shop' non-final. | A final variable cannot be reassigned. | var shop = 'Campus Brew'; |
| 4  | Total: 25.5 * 3 | The code printed the expression instead of the total. | print('Total: ${(price * qty).toStringAsFixed(2)}'); |
| 5  | A value of type 'double' can't be assigned to a variable of type 'int'. Try changing the type of the variable, or casting the right-hand type to 'int'. | / returns a double, but boxes needs an int. | int boxes = cups ~/ 6; |

## Checkpoint 10

| Test | Student Name | Black Pages | Color Pages | Is Member | Wants Binding | Member Discount | TOTAL      | Minutes |
| :--- | :----------- | :---------- | :---------- | :-------- | :------------ | :-------------- | :--------- | :------ |
| 1 | Ana Reyes | 24 | 6 | true | true | -PHP 5.25 | PHP 140.00 | 3 |
| 2 | Ben Cruz | 14 | 2 | false | false | Not eligible | PHP 51.50 | 2 |
| 3 | Carla Santos | 30 | 1 | true | false | Not eligible | PHP 83.25 | 3 |

1. Carla does not get the discount because her subtotal is below the PHP 100 minimum, even though she is a member.

## Reflection

1. I had a bit of a problem with the overall calculations, especially when computing the subtotal and final total. I sometimes had to go back and check if I added or subtracted the correct amounts. I learned that breaking the calculations into smaller steps makes it easier to understand and avoid mistakes.

2. I think final would be better for values that should not change while the program is running. For example, the prices of the printing services should stay the same because they are already set by the shop. Using final would prevent these values from being changed accidentally.

3. In a real Flutter app, the INPUT values would come from the user through the app instead of being written directly in the code. For example, users could enter their name, the number of pages they want to print, and whether they want binding. The app would use these values to calculate their total bill.
