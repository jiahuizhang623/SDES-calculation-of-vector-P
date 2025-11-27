% 1. 定义状态转移映射 (Transition Map)

% 初始化结构体数组
transitionMap = struct('P', {}, 'Prob', {});

% 根据方程 (2) 逐个定义：
% P(M1) = 0.01 * P(M2) + 0.9 * P(M6) + 0.09 * P(M10)
transitionMap(1).P = [2, 6, 10];
transitionMap(1).Prob = [0.01, 0.9, 0.09];

% P(M12) = 0.5 * P(M12) + 0.5 * P(M13)
transitionMap(12).P = [12, 13];
transitionMap(12).Prob = [0.5, 0.5];

% P(M2) = P(M3) 
transitionMap(2).P = [3];
transitionMap(2).Prob = [1.0];

% P(M3) = P(M4) 
transitionMap(3).P = [4];
transitionMap(3).Prob = [1.0];

% P(M4) = P(M5) 
transitionMap(4).P = [5];
transitionMap(4).Prob = [1.0];

% P(M6) = P(M7) 
transitionMap(6).P = [7];
transitionMap(6).Prob = [1.0];

% P(M7) = P(M8) 
transitionMap(7).P = [8];
transitionMap(7).Prob = [1.0];

% P(M8) = P(M9) 
transitionMap(8).P = [9];
transitionMap(8).Prob = [1.0];

% P(M10) = P(M11) 
transitionMap(10).P = [11];
transitionMap(10).Prob = [1.0];

% P(M11) = P(M12) 
transitionMap(11).P = [12];
transitionMap(11).Prob = [1.0];

% 假设您已经通过并发组合构造得到了这些集合
absorbingStates = [5, 13];      % Q_c 中的状态
unreachableStates = [9];    % Z 中的状态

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
