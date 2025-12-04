pragma solidity ^0.8.0;

contract Bank {
    mapping(address => uint256) private balances;  // Track user balances
    address public owner;

    event Deposit(address indexed user, uint256 amount);
    event Withdraw(address indexed user, uint256 amount);
    event OwnerWithdraw(uint256 amount);

    modifier onlyOwner() {
        require(msg.sender == owner, "Not owner");
        _;
    }

    constructor() {
        owner = msg.sender;
    }

    // Deposit ETH into the bank
    function deposit() public payable {
        require(msg.value > 0, "Deposit must be > 0");
        balances[msg.sender] += msg.value;

        emit Deposit(msg.sender, msg.value);
    }

    // Withdraw your own balance
    function withdraw(uint256 amount) public {
        require(balances[msg.sender] >= amount, "Insufficient balance");

        balances[msg.sender] -= amount;

        // transfer ETH safely
        payable(msg.sender).transfer(amount);

        emit Withdraw(msg.sender, amount);
    }

    // Check your balance
    function getBalance() public view returns (uint256) {
        return balances[msg.sender];
    }

    // View any account balance (optional visibility)
    function balanceOf(address user) public view returns (uint256) {
        return balances[user];
    }

    // Owner can withdraw ETH stored in the contract (not from user balances)
    function ownerWithdraw(uint256 amount) public onlyOwner {
        require(address(this).balance >= amount, "Insufficient contract balance");

        payable(owner).transfer(amount);
        
        emit OwnerWithdraw(amount);
    }

    // Total ETH inside the contract
    function totalBankBalance() public view returns (uint256) {
        return address(this).balance;
    }
}
