function P = solveAbsorptionProbability(transitionMap, absorbingStates, unreachableStates, tolerance)
% 求解吸收概率的最小非负解（值迭代法）
%
% 输入参数:
%   transitionMap: 一个结构体，表示状态转移方程。
%                  例如：transitionMap(1).P = [2, 4]; transitionMap(1).Prob = [0.9, 0.1];
%                  表示 P(M1) = 0.9 * P(M2) + 0.1 * P(M4)
%   absorbingStates: 一个向量，明确指定哪些是吸收状态。
%   tolerance: 迭代收敛的容差 (默认 1e-10)
%
% 输出参数:
%   P: 一个向量，P(i) 对应状态 Mi 的吸收概率。

%% 参数检查和初始化
if nargin < 3
    tolerance = 1e-10; % 默认容差
end

% 确定总状态数 (根据transitionMap中的最大状态ID)
allStateIds = [];
for i = 1:length(transitionMap)
    if ~isempty(transitionMap(i).P)
        allStateIds = [allStateIds, i, transitionMap(i).P];
    end
end
if ~isempty(allStateIds)
    numStates = max(allStateIds);
else
    error('Transition map is empty.');
end
%% ==== 基于输入定义三类状态 ====
isAbsorbing = false(numStates, 1);
isAbsorbing(absorbingStates) = true;

isUnreachable = false(numStates, 1);  
isUnreachable(unreachableStates) = true;

% 可达瞬态状态 = 既不是吸收状态也不是不可达状态的状态
isReachableTransient = ~isAbsorbing & ~isUnreachable;

fprintf('状态统计: 吸收状态=%d, 不可达状态=%d, 可达瞬态状态=%d\n', ...
        sum(isAbsorbing), sum(isUnreachable), sum(isReachableTransient));

%% 初始化概率向量
P = zeros(numStates, 1);
P(isAbsorbing) = 1.0;      % 吸收状态固定为1
P(isUnreachable) = 0.0;    % 不可达状态固定为0
% 可达瞬态状态保持为0，参与迭代

%% 值迭代主循环 (注意迭代范围)
fprintf('开始值迭代...\n');
iterationCount = 0;
maxIterations = 10000;

while true
    iterationCount = iterationCount + 1;
    P_old = P;
    
    % ==== 只更新可达瞬态状态 ====
    for state = find(isReachableTransient)'  % 只遍历可达瞬态状态
        if state <= length(transitionMap) && ~isempty(transitionMap(state).P)
            targetStates = transitionMap(state).P;
            probs = transitionMap(state).Prob;
            
            newProb = 0;
            for j = 1:length(targetStates)
                newProb = newProb + P_old(targetStates(j)) * probs(j);
            end
            P(state) = newProb;
        end
    end
    
    % ==== 微调：只检查可达瞬态状态的收敛性 ====
    delta = max(abs(P(isReachableTransient) - P_old(isReachableTransient)));
    
    if delta < tolerance
        fprintf('在 %d 次迭代后收敛。最大误差: %e\n', iterationCount, delta);
        break;
    end
    
    if iterationCount >= maxIterations
        warning('达到最大迭代次数 (%d) 但未收敛。当前误差: %e\n', maxIterations, delta);
        break;
    end
end