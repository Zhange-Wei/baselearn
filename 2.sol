// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract ControlStructures {
    // Custom error for AfterHours
    error AfterHours(uint256 timeProvided);

    function fizzBuzz(uint _number) public pure returns (string memory) {
        if (_number % 3 == 0 && _number % 5 == 0) {
            return "FizzBuzz";
        } else if (_number % 3 == 0) {
            return "Fizz";
        } else if (_number % 5 == 0) {
            return "Buzz";
        } else {
            return "Splat";
        }
    }

    function doNotDisturb(uint _time) public pure returns (string memory) {
        if (_time >= 2400) {
            // Panic: This will trigger a panic (division by zero is one way to do it)
            // A more direct way to panic in Solidity <0.8.0 would be via assert(false),
            // but in 0.8.0+, many conditions automatically panic.
            // For a deliberate panic, we can provoke an assertion failure.
            // However, the prompt specifically asks to trigger a panic, and
            // Solidity's default behavior for certain errors (like array out of bounds,
            // division by zero, etc.) is a panic. Since we're just checking _time,
            // there's no inherent operation that would panic here unless we force it.
            // Let's use an assert(false) for clear panic demonstration.
            assert(false); // This will cause a Panic(0x01)
        } else if (_time > 2200 || _time < 800) {
            revert AfterHours(_time);
        } else if (_time >= 1200 && _time <= 1259) {
            revert("At lunch!");
        } else if (_time >= 800 && _time <= 1199) {
            return "Morning!";
        } else if (_time >= 1300 && _time <= 1799) {
            return "Afternoon!";
        } else if (_time >= 1800 && _time <= 2200) {
            return "Evening!";
        }
        // This line should technically be unreachable if all conditions are covered,
        // but adding a default return to satisfy the compiler in case of incomplete logic.
        return "Unknown Time";
    }
}