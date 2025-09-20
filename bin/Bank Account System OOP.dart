class BankAccount{
  late int accountNumber;
  late double balance;

  BankAccount({required this.accountNumber, required this.balance});

  void deposit(double amount){
if(amount > 0){
  balance += amount;
  print("Deposited Amount: $amount");
}
  }
  void withdraw(double amount){
if(amount <= balance){
  balance -= amount;
  print("Withdrew Amount: $amount");
}
  }
  void display(){
    print("Account Number:  $accountNumber");
    print("Account Balance: $balance");
  }
}
class SavingsAccount extends BankAccount {
  late double minimumBalance;

  SavingsAccount({required int accountNumber,
    required double balance,
    required this.minimumBalance})
      :super(accountNumber: accountNumber, balance: balance);

  @override
  void withdraw(double amount) {
    if (amount > 0 && (balance - amount) >= minimumBalance) {
      super.withdraw(amount);
    }
    else {
    print("Can't Withdraw. Minimum balance limit reached!");  }
  }
}

void main(){
  print("**************Bank Account***************");
BankAccount account1 = BankAccount(accountNumber: 1001, balance: 20000);
print("Before Withdraw");
account1.display();
account1.withdraw(10000);
print("After Withdraw");
account1.display();
account1.deposit(5000);
print("After Deposit");
account1.display();

  print("\n**************Savings Account***************");
  SavingsAccount account2 = SavingsAccount(accountNumber: 1002, balance: 50000,
      minimumBalance: 1000);
  print("Before Withdraw");
  account2.display();
  account2.withdraw(49500);
  print("After Withdraw");
  account2.display();
}