// Question 3: Classes & Objects
class BankAccount {
  String accountNumber;
  String accountHolder;
  double balance;
  String accountType;

  BankAccount(this.accountNumber, this.accountHolder, this.accountType)
      : balance = 0.0;

  void deposit(double amount) {
    if (amount > 0) {
      balance += amount;
      print(
          "Deposited \$${amount.toStringAsFixed(2)} to account $accountNumber");
    } else {
      print("Invalid deposit amount");
    }
  }

  void withdraw(double amount) {
    if (amount > 0) {
      if (amount <= balance) {
        balance -= amount;
        print(
            "Withdrawn \$${amount.toStringAsFixed(2)} from account $accountNumber");
      } else {
        print(
            "Insufficient funds for withdrawal of \$${amount.toStringAsFixed(2)} from account $accountNumber");
      }
    } else {
      print("Invalid withdrawal amount");
    }
  }

  double getBalance() {
    return balance;
  }

  void displayAccountInfo() {
    print(
        "Account: $accountNumber, Holder: $accountHolder, Type: $accountType, Balance: \$${balance.toStringAsFixed(2)}");
  }
}

void main() {
  BankAccount account1 = BankAccount("12345", "Alice", "Savings");
  BankAccount account2 = BankAccount("67890", "Bob", "Checking");
  BankAccount account3 = BankAccount("11111", "Charlie", "Savings");

  print("=== Initial Deposits ===");
  account1.deposit(1500.0);
  account2.deposit(800.0);
  account3.deposit(2000.0);

  print("\n=== Withdrawals ===");
  account1.withdraw(300.0);
  account2.withdraw(200.0);

  print("\n=== Account Information ===");
  account1.displayAccountInfo();
  account2.displayAccountInfo();
  account3.displayAccountInfo();

  print("\n=== Insufficient Funds Test ===");
  account2.withdraw(1000.0);
}
