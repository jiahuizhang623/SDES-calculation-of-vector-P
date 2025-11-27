% 1. 定义状态转移映射 (Transition Map)

% 初始化结构体数组
transitionMap = struct('P', {}, 'Prob', {});

% 根据方程 (1) 逐个定义：
% P(M1) = 0.9 * P(M2) + 0.1 * P(M4)
transitionMap(1).P = [2, 4];
transitionMap(1).Prob = [0.9, 0.1];

% P(M2) = 0.1 * P(M3) + 0.9 * P(M5)
transitionMap(2).P = [3, 5];
transitionMap(2).Prob = [0.1, 0.9];

% P(M3) = 1.0 -> 这是一个吸收状态

% P(M4) = 0.9 * P(M5) + 0.1 * P(M8)
transitionMap(4).P = [5, 8];
transitionMap(4).Prob = [0.9, 0.1];

% P(M5) = P(M5) -> 这是一个自环。对于最小解，我们希望P(M5)=0。
% 由于没有明确定义 transitionMap(5)，代码会保持其初始值0，这正是我们想要的。

% P(M6) = 1.0 -> 吸收状态

% P(M7) = 0.9 * P(M5) + 0.1 * P(M8) 
transitionMap(7).P = [5, 8];
transitionMap(7).Prob = [0.9, 0.1];

% P(M8) = 1.0 -> 吸收状态

% 假设您已经通过并发组合构造得到了这些集合
absorbingStates = [3, 6, 8];      % Q_c 中的状态
unreachableStates = [5];    % Z 中的状态

% 调用函数
P = solveAbsorptionProbability(transitionMap, absorbingStates, unreachableStates, 1e-12);

% 5. 调用函数并计时
tic; % 开始计时
P_solution = solveAbsorptionProbability(transitionMap, absorbingStates, unreachableStates, 1e-12);
elapsedTime = toc; % 结束计时并获取时间

fprintf('求解完成！总耗时: %.4f 秒\n', elapsedTime);

% 6. 显示结果 (保持不变)
fprintf('\n最终吸收概率解：\n');
for i = 1:length(P_solution)
    fprintf('P(M%d) = %.6f\n', i, P_solution(i));
end
