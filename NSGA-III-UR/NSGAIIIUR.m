classdef NSGAIIIUR < ALGORITHM
% <2025> <multi/many> <real/integer/label/binary/permutation> <constrained/none>
% NSGA-III with update when required
% start  ---  0.2 --- Start adaptation


%------------------------------- Reference --------------------------------
% 
% 
% 
% 
%------------------------------- Copyright --------------------------------
% Copyright (c) 2024 BIMK Group. You are free to use the PlatEMO for
% research purposes. All publications which use this platform or any code
% in the platform should acknowledge the use of "PlatEMO" and reference "Ye
% Tian, Ran Cheng, Xingyi Zhang, and Yaochu Jin, PlatEMO: A MATLAB platform
% for evolutionary multi-objective optimization [educational forum], IEEE
% Computational Intelligence Magazine, 2017, 12(4): 73-87".
%--------------------------------------------------------------------------

    methods
        function main(Algorithm,Problem)
			%% Parameter setting			
            [start] = Algorithm.ParameterSet(0.2); % Parameters from MOEA/D-UR
		
            %% Generate the reference points and random population
            % All the reference points
            [Z,Problem.N] = UniformPoint(Problem.N,Problem.M);
			Z = sortrows(Z);
            % Distance between two consecutive reference points for the adaption
            interval = Z(1,end) - Z(2,end);
            % Initial population
            Population = Problem.Initialization();
            % Ideal point
            Zmin = min(Population(all(Population.cons<=0,2)).objs,[],1); 
			
			%% Initialization for regularity detection
            WhenDoesItStart = floor(start*(Problem.maxFE/Problem.N));
			mode = 0; % starts using the NSGA-III
			
            %% Optimization
            while Algorithm.NotTerminated(Population)
                MatingPool = TournamentSelection(2,Problem.N,sum(max(0,Population.cons),2));
                Offspring  = OperatorGA(Problem,Population(MatingPool));
                Zmin       = min([Zmin;Offspring(all(Offspring.cons<=0,2)).objs],[],1);
                Population = EnvironmentalSelection([Population,Offspring],Problem.N,Z,Zmin);
				
				if floor(Problem.FE/Problem.N) == WhenDoesItStart			
                    X = unique(Population.objs,'rows');
                    X = X(NDSort(X,1)==1,:);
                    X = normalize(X,'norm');        % Normalizada da Pop via segunda norma
                    spreading_index = norm(X)/4;	% Norma L2 na Pop Normalizada

                    fun_threshold=[-1.989e-05;0.0002034;0.03376;0.2373];
                    threshold = polyval(fun_threshold,Problem.M);

                    if spreading_index<=threshold   % Regular MOP
                        mode = 0;
                    else % Irregular MOP
                        mode = 1;
                    end
                end
				
				if Problem.FE/Problem.N >= WhenDoesItStart && mode == 1   
						Z = Adaptive(Population.objs,Z,Problem.N,interval);
				end	
            end
        end
    end
end