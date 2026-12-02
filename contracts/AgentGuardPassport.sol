// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

interface IAgentID {
    function balanceOf(address owner) external view returns (uint256);
}

/// @title AgentGuardPassport
/// @notice Learning-completion records for Agent ID holders.
/// @dev No owner, no admin, no upgrade, no token, no asset handling.
///      Records are not transferable. The quiz proves completion only, not proficiency,
///      and its answer hashes are public, so it is not a security mechanism.
contract AgentGuardPassport {
    IAgentID public immutable agentId;
    uint8 public immutable lessonCount;

    bytes32[] private answerHashes;
    mapping(address => mapping(uint8 => uint64)) private completedAt;
    mapping(address => uint8) private completedCount;
    mapping(address => bool) private graduated;

    uint256 public totalCompletions;
    uint256 public totalGraduates;

    event LessonCompleted(address indexed learner, uint8 indexed lessonId, uint64 timestamp);
    event Graduated(address indexed learner, uint64 timestamp);

    error NotAgentIdHolder();
    error InvalidLesson();
    error AlreadyCompleted();
    error WrongAnswers();

    constructor(address agentIdContract, bytes32[] memory hashes) {
        require(hashes.length > 0 && hashes.length <= 10, "bad lesson count");
        agentId = IAgentID(agentIdContract);
        answerHashes = hashes;
        lessonCount = uint8(hashes.length);
    }

    function completeLesson(uint8 lessonId, string calldata answers) external {
        if (agentId.balanceOf(msg.sender) == 0) revert NotAgentIdHolder();
        if (lessonId >= lessonCount) revert InvalidLesson();
        if (completedAt[msg.sender][lessonId] != 0) revert AlreadyCompleted();
        if (keccak256(bytes(answers)) != answerHashes[lessonId]) revert WrongAnswers();

        completedAt[msg.sender][lessonId] = uint64(block.timestamp);
        completedCount[msg.sender] += 1;
        totalCompletions += 1;
        emit LessonCompleted(msg.sender, lessonId, uint64(block.timestamp));

        if (completedCount[msg.sender] == lessonCount && !graduated[msg.sender]) {
            graduated[msg.sender] = true;
            totalGraduates += 1;
            emit Graduated(msg.sender, uint64(block.timestamp));
        }
    }

    /// @notice True if `user` has completed every lesson.
    /// @dev Other contracts may use this as a condition. It only means the quiz
    ///      was completed; it is not a security guarantee about the holder.
    function isGraduated(address user) external view returns (bool) {
        return graduated[user];
    }

    function isEligible(address user) external view returns (bool) {
        return agentId.balanceOf(user) > 0;
    }

    function status(address user) external view returns (uint8 done, bool grad, bool[] memory flags) {
        flags = new bool[](lessonCount);
        for (uint8 i = 0; i < lessonCount; i++) {
            flags[i] = completedAt[user][i] != 0;
        }
        return (completedCount[user], graduated[user], flags);
    }
}
