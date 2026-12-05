clc;
clear;

%Graph with path costs
graph.A = {'B',1; 'C',2};
graph.B = {'D',2;  'E',3};
graph.C = {'E',2};
graph.D = {'G',3};
graph.E = {'G',2};
graph.G = {};	      % G has no neighbours

%Heuristic values
h.A = 6; h.B = 4; h.C = 5;
h.D = 2; h.E = 3; h.G = 0;

start = 'A';
goal = 'G';

open = {start};
gCost = containers.Map;  %g(n) ko map
parent =containers.Map;	 %h(n) ko map

gCost(start) = 0; % a sa a jane ki cost = 0
parent(start) = ''; % (initial state a ka koi parent nhi hai)

disp("A* Search Node Expansion:")

while ~isempty(open)

    % Compute f(n) = g(n) + h(n)
    fvals = cellfun(@(x) gCost(x) + h.(x) ,open); %Get heuristic values of Open List nodes
    [~,idx]=min(fvals);                 %Find position of minimum heuristic - ~ means not (0)
    current = open{idx}; 		%Select the best node
    open(idx) = [];			%Remove selected node from Open List			

    fprintf("Expanding Node %s: g=%d ,h=%d , f=%d\n", ...	% konsi hai n=node g=actual cost h=heuristic cost f=total of g+h
    	current,gCost(current),h.(current),gCost(current)+h.(current));

    if strcmp(current,goal)
    	disp("Goal Reached!")
        break;
    end

    %Expand neighbours what if neighbours are not match
    neighbors=graph.(current);
    for i=1:size(neighbors,1)
        child=neighbors{i,1};
    	cost=neighbors{i,2};

    	newG=gCost(current)+cost;

        if ~isKey(gCost,child)  %Comp.
    	    gCost(child)=newG;
            parent(child) = current; %Store its parent node
            open{end+1} = child;     %Add child to open List
        end
    end
end

%Display Optimal path

disp("Optimal Path From Start to Goal: ")

path = {}; %Create an empty cell array for storing the path  printing the path
s=goal;

while ~isempty(s)      %Continue until the start node is reached	
    path{end+1}=s;     %Store the current node in the path
    s=parent(s);       %Move to the parent node
end

for i=length(path):-1:1 %(a sa g) tak use to go for back (e to a) 
    disp(path{i})
end
