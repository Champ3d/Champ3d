%--------------------------------------------------------------------------
% This code is written by: H-K. Bui, 2025
% as a contribution to Champ3d code.
%--------------------------------------------------------------------------
% Champ3d is copyright (c) 2023-2025 H-K. Bui.
% This program is free software: you can redistribute it and/or modify
% it under the terms of the GNU General Public License as published by
% the Free Software Foundation, either version 3 of the License, or
% (at your option) any later version.
% This program is distributed in the hope that it will be useful,
% but WITHOUT ANY WARRANTY; without even the implied warranty of
% MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
% GNU General Public License for more details.
% See LICENSE and CREDITS files for more information.
% Huu-Kien.Bui@univ-nantes.fr
% IREENA Lab - UR 4642, Nantes Universite'
%--------------------------------------------------------------------------

classdef TensorArray < Array
    properties
        parent_dom
        value
        type
    end
    % --- Contructor
    methods
        function obj = TensorArray(value,args)
            arguments
                value = []
                args.parent_dom {mustBeA(args.parent_dom,{'PhysicalDom','MeshDom'})}
            end
            % ---
            obj = obj@Array;
            % ---
            if nargin > 0
                obj.value = value;
                if isfield(args,'parent_dom')
                    obj.parent_dom = args.parent_dom;
                end
            end
            % ---
        end
    end
    % --- usage
    % tao = tao0; --> same obj, tao as ref
    % tao = tao0(); --> give an identical copy
    % tao = tao0([1 3 2]); --> give a copy using sub array
    % tao = tao1 +-*/ tao2;
    % field = field +-*/ tao;
    % numval = tao.value
    % numval =+ tao0();
    % numval =+ tao0([1 3 2]);
    % numval =+ tao1 +-*/ tao2;
    % numval = obj(lindex).value
    % --- obj's methods - ([...])
    methods
        %-------------------------------------------------------------------
        function taout = subsref(obj,gidstruct)
            % ---
            % taobj([...]) --> give a copy using sub array
            % taobj()      --> give an identical copy
            % ---
            switch gidstruct(1).type
                case '()'
                    if isempty(gidstruct(1).subs)
                        gindex = 1:size(obj.value,1);
                    else
                        gindex = gidstruct(1).subs{1};
                    end
                    % ---
                    if isempty(gindex)
                        val = [];
                    else
                        if numel(obj.value) == 1
                            val = obj.value;
                        else
                            val = obj.value(gindex,:,:);
                        end
                    end
                    % ---
                    taout = obj';
                    taout.value = val;
                    % ---
                otherwise
                    % builtin behavior
                    try
                        taout = builtin('subsref', obj, gidstruct);
                    catch
                        builtin('subsref', obj, gidstruct);
                    end
            end
        end
    end

    % --- set/get
    methods
        %-------------------------------------------------------------------
        function set.value(obj,val)
            [obj.value, obj.type] = Array.tensor(val);
        end
        %-------------------------------------------------------------------
        function gindex = gindex(obj)
            gindex = obj.parent_dom.gindex;
        end
        %-------------------------------------------------------------------
        % get : value = obj(lindex).value
        %-------------------------------------------------------------------
        function value = uplus(obj)
            value = obj.value;
        end
        %-------------------------------------------------------------------
    end

    % --- obj's operators
    methods
        %-------------------------------------------------------------------
        function objout = uminus(obj)
            objout = TensorArray(- obj.value);
        end
        %-------------------------------------------------------------------
        function objout = inverse(obj)
            objout = TensorArray(Array.inverse(obj.value));
        end
        %-------------------------------------------------------------------
        function objout = conj(obj)
            objout = TensorArray(conj(obj.value));
        end
        %-------------------------------------------------------------------
        function objout = real(obj)
            objout = TensorArray(real(obj.value));
        end
        %-------------------------------------------------------------------
        function objout = imag(obj)
            objout = TensorArray(imag(obj.value));
        end
        %-------------------------------------------------------------------
        function objout = plus(obj1,obj2)
            objout = TensorArray(obj1.value + obj2.value);
        end
        %-------------------------------------------------------------------
        function objout = minus(obj1,obj2)
            objout = TensorArray(obj1.value - obj2.value);
        end
        %-------------------------------------------------------------------
    end
end