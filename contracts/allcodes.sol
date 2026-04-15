Code 1
This program demonstrates a basic blockchain implementation using SHA-256 hashing
and Proof
of Work, showing how any data tampering invalidates the blockchain.
CODE (Explained using comments)-
// Import SHA-256 hashing function from crypto-js library
const SHA256 = require('crypto-js/sha256');
// Block class represents a single block in the blockchain
class Block {
// Constructor initializes block properties
constructor(index, timestamp, data, previousHash = ') {
this.index = index; // Position of block in the chain
this.timestamp = timestamp; // Time when block is created
this.data = data; // Data stored in the block
this.previousHash = previousHash; // Hash of the previous block
this.nonce = 0; // Nonce used for mining (Proof of Work)
this.hash = this.calculateHash(); // Hash of the current block
}
// Calculates the hash of the block using its contents
calculateHash() {
return SHA256(
this.index +
this.timestamp +
JSON.stringify(this.data) +
this.previousHash +
this.nonce
).toString();
}
// Mines the block by finding a hash that satisfies the difficulty level
mineBlock(difficulty) {
// Keep changing nonce until hash starts with required number of zeros
while (this.hash.substring(0, difficulty) !== Array(difficulty + 1).join("0")) {
this.nonce++;
this.hash = this.calculateHash();
}
}
}
// Blockchain class manages the entire blockchain
class Blockchain {
// Constructor initializes blockchain with genesis block
constructor() {
this.chain = [this.createGenesisBlock()]; // Blockchain starts with genesis block
this.difficulty = 3; // Mining difficulty
}
// Creates the first block of the blockchain
createGenesisBlock() {
return new Block(0, "16/06/2024", "This is Genesis Block", "0");
}
// Returns the most recent block in the blockchain
getLatestBlock() {
return this.chain[this.chain.length - 1];
}
// Adds a new block to the blockchain
addBlock(newBlock) {
newBlock.previousHash = this.getLatestBlock().hash; // Link to previous block
newBlock.mineBlock(this.difficulty); // Mine the new block
this.chain.push(newBlock); // Add block to chain
}
// Validates the integrity of the blockchain
isChainValid() {
for (let i = 1; i < this.chain.length; i++) {
const currentBlock = this.chain[i];
const previousBlock = this.chain[i - 1];
// Check if current block hash is correct
if (currentBlock.hash !== currentBlock.calculateHash()) {
return false;
}
// Check if current block is properly linked to previous block
if (currentBlock.previousHash !== previousBlock.hash) {
return false;
}
}
return true; // Blockchain is valid
}
}
// Create a blockchain object
let myCoin = new Blockchain();
console.log("Genesis Block created ....");
// Add first block to blockchain
console.log("Mining Block 1 ....");
myCoin.addBlock(new Block(1, "17/06/2024", "this is block 1"));
// Add second block to blockchain
console.log("Mining Block 2 ....");
myCoin.addBlock(new Block(2, "18/06/2024", "this is block 2"));
// Print the entire blockchain in readable JSON format
console.log("Blockchain:");console.log(JSON.stringify(myCoin, nul, 4));
// Tamper with block data to demonstrate immutability
myCoin.chain[1].data = { amount: 100 };
myCoin.chain[1].hash = myCoin.chain[1].calculateHash();
// Check whether blockchain is stil valid after tampering
console.log("is Chain Valid? " + myCoin.isChainValid());
// Run it in terminal – node file.js
Code 2 – HeloWorld.sol
// SPDX-License-Identifier: MIT
pragma solidity >=0.7.0 <0.9.0;
contract HeloWorld {
string public greet = "Helo World!";
}
Program #3: a simple contract that you can get, increment and decrement the count store
in this contract.
Contract.sol
// SPDX-License-Identifier: MIT
pragma solidity >=0.7.0 <0.9.0;
contract Counter {
uint public count;
// Function to get current count
function get() public view returns (uint) {
return count;
}
// Function to increment count by 1
function inc() public {
count += 1;
}
// Function to decrement count by 1
function dec() public {
count -= 1;
}
}
Program #4: 3 types of variables
code-
// SPDX-License-Identifier: MIT
pragma solidity >=0.7.0 <0.9.0;
contract Variables {
// State variables (stored on blockchain)
string public text = "Helo";
uint public num = 123;
function doSomething() public {
// Local variable (not stored on blockchain)
uint i = 456;
// Global variables
uint timestamp = block.timestamp;
address sender = msg.sender;
}
}
//output
num shows 123
text shows Helo
do something executes with no output
Program #5: Reading and Writing to a State Variable
// SPDX-License-Identifier: MIT
pragma solidity >=0.7.0 <0.9.0;
contract SimpleStorage {
// State variable
uint public num;
// Function to store a number
function set(uint _num) public {
num = _num;
}
// Function to retrieve the stored number
function get() public view returns (uint) {
return num;
}
}
Program #6: Program for twitter
Code-
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;
contract Twitter {
// Struct definition
struct Tweet {
address author;
string content;
uint256 timestamp;
uint256 likes;
}
// Mapping: Each address has an array of Tweets
mapping(address => Tweet[]) public tweets;
// Create a new tweet
function createTweet(string memory _tweet) public {
Tweet memory newTweet = Tweet({
author: msg.sender,
content: _tweet,
timestamp: block.timestamp,
likes: 0
});
tweets[msg.sender].push(newTweet);
}
// Get specific tweet of a user
function getTweet(address _owner, uint _i) public view returns (Tweet memory) {
return tweets[_owner][_i];
}
// Get al tweets of a user
function getAlTweets(address _owner) public view returns (Tweet[] memory) {
return tweets[_owner];
}
}
Program #7: Simple Walet
code-
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;
contract Bank {
mapping(address => uint) public balance;
address public owner;
// Constructor runs only once during deployment
constructor() {
owner = msg.sender;
}
// Add balance (only owner can cal)
function addBalance(uint _toAdd) public returns(uint) {
require(msg.sender == owner, "Only owner can add balance");
balance[msg.sender] += _toAdd;
return balance[msg.sender];
}
// Check balance
function getBalance() public view returns(uint) {Kushagra Dixit 23BKT0121
return balance[msg.sender];
}
// Transfer balance to another address
function transfer(address recipient, uint amount) public {
require(balance[msg.sender] >= amount, "Insufficient Balance");
require(msg.sender != recipient, "Cannot send to yourself");
_transfer(msg.sender, recipient, amount);
}
// Internal transfer function
function _transfer(address from, address to, uint amount) private {
balance[from] -= amount;
balance[to] += amount;
}
}
8. code for a decentralized application where the owner can create a contract (with a
tenant) which can be replicated to al nodes.
RentalFactory.sol
code
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;
import "./RentalAgreement.sol";
contract RentalFactory {
address public owner;
RentalAgreement[] public rentedHouses;
event ContractCreated(address indexed owner, address indexed tenant, address
contractAddress);
constructor() {
owner = msg.sender;
}
modifier onlyOwner() {
require(msg.sender == owner, "Only the owner can create a rental contract");
_;
}
function createRentalContract(address _tenant, uint256 _depositAmount) external
onlyOwner {
RentalAgreement newContract = new RentalAgreement(msg.sender, _tenant,
_depositAmount);
rentedHouses.push(newContract);
emit ContractCreated(msg.sender, _tenant, address(newContract));
}
function getRentedHouses() external view returns (RentalAgreement[] memory) {
return rentedHouses;
}
}
Q9. In a rented house setup with the owner and the tenants, the tenant can submit a
deposit and the
contract’s state changes on al the decentralized nodes.
RentalAgreemen.sol
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;
contract RentalAgreement {
address public owner;
address public tenant;
uint256 public depositAmount;
bool public depositPaid;
event DepositPaid(address indexed tenant, uint256 amount);
event AgreementCreated(address indexed owner, address indexed tenant, uint256
depositAmount);
constructor(address _owner, address _tenant, uint256 _depositAmount) {
owner = _owner;
tenant = _tenant;
depositAmount = _depositAmount;
depositPaid = false;
emit AgreementCreated(owner, tenant, depositAmount);
}
modifier onlyOwner() {
require(msg.sender == owner, "Only the owner can perform this action");
_;
}
modifier onlyTenant() {
require(msg.sender == tenant, "Only the tenant can perform this action");
_;
}
function payDeposit() external payable onlyTenant {
require(!depositPaid, "Deposit has already been paid");
require(msg.value == depositAmount, "Incorrect deposit amount submitted");
depositPaid = true;
emit DepositPaid(msg.sender, msg.value);
}
function withdrawDeposit() external onlyOwner {
require(depositPaid, "Deposit has not been paid yet");
depositPaid = false;
(bool success, ) = payable(owner).cal{value: address(this).balance}("");
require(success, "Transfer failed");
}
function returnDeposit() external onlyOwner {
require(depositPaid, "Deposit has not been paid yet");
depositPaid = false;
(bool success, ) = payable(tenant).cal{value: address(this).balance}("");
require(success, "Transfer failed");
}
}
10. smart contract to store and retrieve student information.
Code
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;
contract StudentInfo {
string private studentName;
uint private rolNumber;
uint private marks;
function setStudent(string memory _name, uint _rolNumber, uint _marks) public {
studentName = _name;
rolNumber = _rolNumber;
marks = _marks;
}
function getStudent() public view returns (string memory, uint, uint) {
return (studentName, rolNumber, marks);
}
}
11. contract to check whether a person is eligible to vote.
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;
contract VotingEligibility {
function checkEligibility(uint _age) public pure returns (string memory) {
if (_age >= 18) {
return "Eligible to vote";
} else {
return "Not eligible";
}
}
}
12. contract that simulates a basic bank deposit system.
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;
contract BankDeposit {
mapping(address => uint) private balances;
function deposit() public payable {
require(msg.value > 0, "Must send some Ether");
balances[msg.sender] += msg.value;
}
function getBalance() public view returns (uint) {
return balances[msg.sender];
}
}
13. smart contract to manage employee salary information.
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;
contract EmployeeManager {
struct Employee {
uint employeeID;
string employeeName;
uint salary;
}
mapping(uint => Employee) private employees;
function addEmployee(uint _id, string memory _name, uint _salary) public {
employees[_id] = Employee(_id, _name, _salary);
}
function getEmployee(uint _id) public view returns (uint, string memory, uint) {
Employee memory emp = employees[_id];
return (emp.employeeID, emp.employeeName, emp.salary);
}
}
Extra codes
Solidity Examples
Program #1: Heloworld
// SPDX-License-Identifier: MIT
pragma solidity >=0.7.0 <0.9.0;
contract HeloWorld {
string public greet = "Helo World!";
}
in
this contract.
pragma solidity >=0.7.0 <0.9.0;
contract Counter {
uint public count;
// Function to get the current count
function get() public view returns (uint) {
return count;
}
// Function to increment count by 1
function inc() public {
count += 1;
}
// Function to decrement count by 1
function dec() public {
count -= 1;
}
Program #2: a simple contract that you can get, increment and decrement the count store
}
Program #3: 3 types of variables
pragma solidity >=0.7.0 <0.9.0;
contract Variables {
// State variables are stored on the blockchain.
string public text = "Helo";
uint public num = 123;
function doSomething() public {
// Local variables are not saved to the blockchain.
uint i = 456;
// Here are some global variables
uint timestamp = block.timestamp; // Current block timestamp
address sender = msg.sender; // address of the caler
}
}
Program #4: Reading and Writing to a State Variable
pragma solidity >=0.7.0 <0.9.0;
contract SimpleStorage {
// State variable to store a number
uint public num;
// You need to send a transaction to write to a state variable.
function set(uint _num) public {
num = _num;
}
// You can read from a state variable without sending a transaction.
function get() public view returns (uint) {
return num;
}
}
Program #5: Program for twiter
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;
// Define a Tweet Struct with author, content, timestamp, likes1️⃣
// Add the struct to array2️⃣
// Test Tweets3️⃣
contract Twitter {
// define our struct
struct Tweet {
address author;
string content;
uint256 timestamp;
uint256 likes;
}
// add our code
mapping(address => Tweet[] ) public tweets;
function createTweet(string memory _tweet) public {
Tweet memory newTweet = Tweet({
author: msg.sender,
content: _tweet,
timestamp: block.timestamp,
likes: 0
});
tweets[msg.sender].push(newTweet);
}
function getTweet(address _owner, uint _i) public view returns (Tweet
memory) {
return tweets[_owner][_i];
}
function getAlTweets(address _owner) public view returns (Tweet[] memory
){
return tweets[_owner];
}
}
Program #6: Simple Walet
contract Bank {
mapping(address => uint) balance;
address owner;
constructor() {
owner = msg.sender; // address that deploys contract wil be the
owner
}
function addBalance(uint _toAdd) public returns(uint) {
require(msg.sender == owner);
balance[msg.sender] += _toAdd;
return balance[msg.sender];
}
function getBalance() public view returns(uint) {
return balance[msg.sender];
}
function transfer(address recipient, uint amount) public {
require(balance[msg.sender]>=amount, "Insufficient Balance");
require(msg.sender != recipient, "You can't send money to
yourself!");
_transfer(msg.sender, recipient, amount);
}
function _transfer(address from, address to, uint amount) private {
balance[from] -= amount;
balance[to] += amount;
}
}
Program #7 : Academic Certificate Verification
// SPDX-License-Identifier: GPL-3.0
pragma solidity ^0.8.13;
contract Certification {
struct Certificate {
string uid;
string candidate_name;
string course_name;
string org_name;
string ipfs_hash;
}
mapping(string => Certificate) public certificates;
event certificateGenerated(string certificate_id);
function generateCertificate(
string memory _certificate_id,
string memory _uid,
string memory _candidate_name,
string memory _course_name,
string memory _org_name,
string memory _ipfs_hash
) public {
// Check if certificate with the given ID already exists
require(
bytes(certificates[_certificate_id].ipfs_hash).length == 0,
"Certificate with this ID already exists"
);
// Create the certificate
Certificate memory cert = Certificate({
uid: _uid,
candidate_name: _candidate_name,
course_name: _course_name,
org_name: _org_name,
ipfs_hash: _ipfs_hash
});
// Store the certificate in the mapping
certificates[_certificate_id] = cert;
// Emit an event
emit certificateGenerated(_certificate_id);
}
function getCertificate(
string memory _certificate_id
)
public
view
returns (
string memory _uid,
string memory _candidate_name,
string memory _course_name,
string memory _org_name,
string memory _ipfs_hash
)
{
Certificate memory cert = certificates[_certificate_id];
// Check if the certificate with the given ID exists
require(
bytes(certificates[_certificate_id].ipfs_hash).length != 0,
"Certificate with this ID does not exist"
);
// Return the values from the certificate
return (
cert.uid,
cert.candidate_name,
cert.course_name,
cert.org_name,
cert.ipfs_hash
);
}
function isVerified(
string memory _certificate_id
) public view returns (bool) {
return bytes(certificates[_certificate_id].ipfs_hash).length != 0;
}
}
Program #8 : Land Registration – Real Estate
// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.9;
contract LandRegistry {
struct Land {
address payable owner;
string location;
string parcelID;
uint256 price;
// Uncomment this if you want to include a flag indicating whether a
// parcel of land is registered or not.
// bool isRegistered;
}
mapping (string => Land) public lands;
mapping (address => string[]) public ownerToLands;
event LandRegistered(
address indexed owner,
string parcelID
);
event LandTransferred(
address indexed oldOwner,
address indexed newOwner,
string parcelID
);
modifier onlyLandOwner(
string memory _parcelID
) {
require(
lands[_parcelID].owner == msg.sender,
"Only the current owner can perform this operation."
);
_;
}
function registerLand(
string memory _location,
string memory _parcelID,
uint256 _price
) public {
// Check if the land parcel is already registered
require(
lands[_parcelID].owner == address(0),
"This land parcel is already registered."
);
// Create a new Land struct and store it in the lands mapping
lands[_parcelID] = Land(
payable(msg.sender),
_location,
_parcelID,
_price
);
// Add the parcelID to the list of lands owned by the sender
ownerToLands[msg.sender].push(_parcelID);
// Emit the event
emit LandRegistered(
msg.sender,
_parcelID
);
}
function transferLand(
address payable _newOwner,
string memory _parcelID
) public onlyLandOwner(_parcelID) {
// Transfer the land to the new owner
address oldOwner = lands[_parcelID].owner;
lands[_parcelID].owner = _newOwner;
// Emit the event
emit LandTransferred(oldOwner, _newOwner, _parcelID);
}
function selLand(
address payable _buyer,
string memory _parcelID
) public onlyLandOwner(_parcelID) {
// Transfer the land to the new owner
address oldOwner = lands[_parcelID].owner;
lands[_parcelID].owner = _buyer;
// Transfer the funds to the previous owner
lands[_parcelID].owner.transfer(lands[_parcelID].price);
// Emit the event
emit LandTransferred(oldOwner, _buyer, _parcelID);
}
function verifyLand(
string memory _parcelID
) public view returns (
address,
string memory,
string memory,
uint256
) {
// Check if the land parcel is registered
require(
lands[_parcelID].owner != address(0),
"This land parcel is not registered."
);
// Return the land details
return (
lands[_parcelID].owner,
lands[_parcelID].location,
lands[_parcelID].parcelID,
lands[_parcelID].price
);
}
function listLandsByOwner(
address _owner
) public view returns (
string[] memory
) {
return ownerToLands[_owner];
}
}
MORNING SLOT
question 1. Simulate a simple Blockchain using JavaScript. Perform the folowing
functions:
a. b. c. Create genesis block and display the content of the blockchain
Add two subsequent blocks and display the content of the blockchain
Modify the data in any one block and check whether the blockchain is valid
or not.
d. Implement Proof of Work
code -
const crypto = require('crypto');
// Block class
class Block {
constructor(index, data, previousHash = ') {
this.index = index;
this.timestamp = new Date().toISOString();
this.data = data;
this.previousHash = previousHash;
this.nonce = 0;
this.hash = this.calculateHash();
}
calculateHash() {
return crypto.createHash('sha256')
.update(this.index + this.timestamp + JSON.stringify(this.data) + this.previousHash
+ this.nonce)
.digest('hex');
}
mineBlock(difficulty) {
while (this.hash.substring(0, difficulty) !== '0'.repeat(difficulty)) {
this.nonce++;
this.hash = this.calculateHash();
}
console.log("Block mined:", this.hash);
}
}
// Blockchain class
class Blockchain {
constructor() {
this.chain = [this.createGenesisBlock()];
this.difficulty = 2;
}
}
}
createGenesisBlock() {
return new Block(0, "Genesis Block", "0");
getLatestBlock() {
return this.chain[this.chain.length - 1];
addBlock(newBlock) {
newBlock.previousHash = this.getLatestBlock().hash;
newBlock.mineBlock(this.difficulty);
this.chain.push(newBlock);
}
isChainValid() {
for (let i = 1; i < this.chain.length; i++) {
let current = this.chain[i];
let previous = this.chain[i - 1];
if (current.hash !== current.calculateHash()) {
return false;
}
if (current.previousHash !== previous.hash) {
return false;
}
}
return true;
}
}
// ---------------- MAIN ----------------
// a. Create blockchain with genesis block
let myBlockchain = new Blockchain();
console.log("Genesis Block:");
console.log(myBlockchain.chain);
// b. Add two blocks
myBlockchain.addBlock(new Block(1, { amount: 100 }));
myBlockchain.addBlock(new Block(2, { amount: 200 }));
console.log("\nBlockchain after adding blocks:");
console.log(JSON.stringify(myBlockchain.chain, nul, 2));
// c. Modify data
myBlockchain.chain[1].data = { amount: 999 };
console.log("\nBlockchain valid after tampering?");
console.log(myBlockchain.isChainValid());
//save as blockchain.js
//run as node blockchain.js
question 2
a. b. 2. Set up Ethereum network:
By using Geth command line interface
Transfer ethers from one account to another on an Ethereum testnet
Code-
Part A: Setup Ethereum Network using Geth
1.Instal Geth and verify:
geth version
2.Create account:
geth account new
3.Create genesis.json file:
{
"config": {
"chainId": 1234,
"homesteadBlock": 0
},
"difficulty": "1",
"gasLimit": "8000000",
"aloc": {}
}
4.Initialize blockchain:
geth init genesis.json
5.Start node:
geth --http --http.api personal,eth,net,web3 --alow-insecure-unlock
6.Open console:
geth attach
7.Check accounts:
eth.accounts
8.Start mining:
miner.start()
Part B: Transfer Ether
1.Unlock account:
personal.unlockAccount(eth.accounts[0])
2.Send Ether:
eth.sendTransaction({
from: eth.accounts[0],
to: eth.accounts[1],
value: web3.toWei(1, "ether")
})
3.Check balances:
eth.getBalance(eth.accounts[0])
eth.getBalance(eth.accounts[1])
4.Mine to confirm:
miner.start()
Short Version
geth account new
geth init genesis.json
geth --http --http.api personal,eth,net,web3 --alow-insecure-unlock
geth attach
eth.accounts
miner.start()
personal.unlockAccount(eth.accounts[0])
eth.sendTransaction({from: eth.accounts[0], to: eth.accounts[1], value:
web3.toWei(1,"ether")})
eth.getBalance(eth.accounts[0])
eth.getBalance(eth.accounts[1])
miner.start()
question 3.
3. Construct Solidity smart contract code using Remix
a. A decentralized application where the owner can create a contracts (with a tenant)
which can be replicated to al nodes.
b. In a rented house setup with the owner and the tenants, the tenant can submit a
deposit and the contracts’s state changes on al the decentralized nodes.
c. The owner should be able to check the balance of the contracts from any one of the
nodes.
Solidity Smart Contract using Remix
Steps to use Remix:
1. Open https://remix.ethereum.org
2. Create a new file → RentalContract.sol
3.Paste the folowing code
4.Compile → Deploy → Interact
Smart Contract Code
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;
contract RentalContract {
address public owner;
address public tenant;
uint public deposit;
bool public isActive;
constructor() {
owner = msg.sender;
}
// a. Owner creates contract with tenant
function createContract(address _tenant) public {
require(msg.sender == owner, "Only owner can create contract");
tenant = _tenant;
isActive = true;
}
// b. Tenant submits deposit
function submitDeposit() public payable {
require(msg.sender == tenant, "Only tenant can deposit");
require(isActive == true, "Contract not active");
deposit += msg.value;
// c. Owner checks contract balance
function getBalance() public view returns(uint) {
return address(this).balance;
}
}
}
How to Test in Remix
1.Deploy contract → owner = your account
2. Cal createContract(tenant_address)
3.Switch account to tenant
4. Cal submitDeposit() with value (e.g., 1 Ether)
5. Cal getBalance() → shows deposited Ether
question 4. Use remix for writing the smart contract for Withdrawing funds from a contracts
to a restricted account, preferably the owner’s, with different levels of security restrictions.
code
SecureWithdraw.sol
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;
contract SecureWithdraw {
address public owner;
uint public withdrawLimit = 1 ether;
bool public isLocked;
constructor() {
owner = msg.sender;
}
function deposit() public payable {}
modifier onlyOwner() {
require(msg.sender == owner);
_;
}
modifier notLocked() {
require(!isLocked);
_;
}
function withdraw(uint amount) public onlyOwner notLocked {
require(amount <= withdrawLimit);
payable(owner).transfer(amount);
function setLock(bool _lock) public onlyOwner {
isLocked = _lock;
function getBalance() public view returns(uint) {
return address(this).balance;
}
}
}
}
Steps in Remix
1.Create file → SecureWithdraw.sol
2.Paste code
3.Compile
4.Deploy
5. Cal deposit() with value
6. Cal withdraw(amount)
7. Cal getBalance()
question 5. Design a smart contract using truffle and Deploy the contract on an external
blockchain by using Ganache.
Truffle + Ganache Smart Contract Deployment
1. Instal tools
npm instal -g truffle
Download and open Ganache GUI
2. Create project
mkdir MyProject
cd MyProject
truffle init
3. Create contract file
Create file → contracts/SimpleStorage.sol
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;
contract SimpleStorage {
uint public data;
function set(uint _data) public {
data = _data;
}
function get() public view returns(uint) {
return data;
}
}
4. Create migration file
Create file → migrations/2_deploy.js
const SimpleStorage = artifacts.require("SimpleStorage");
module.exports = function(deployer) {
deployer.deploy(SimpleStorage);
};
5. Configure network
Open truffle-config.js and add:
networks: {
development: {
host: "127.0.0.1",
port: 7545,
network_id: "*"
}
}
6. Start Ganache
Open Ganache → copy RPC server (127.0.0.1:7545)
7. Compile contract
truffle compile
8. Deploy contract
truffle migrate
9. Interact with contract
truffle console
let instance = await SimpleStorage.deployed()
await instance.set(10)
let value = await instance.get()
value.toString()
Short Version
truffle init
truffle compile
truffle migrate
truffle console