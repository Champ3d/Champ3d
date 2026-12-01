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
% See LICENSE and CREDITS files in champ3d root directory for more information.
% Huu-Kien.Bui@univ-nantes.fr
% IREENA Lab - UR 4642, Nantes Universite'
%--------------------------------------------------------------------------

classdef Litzwire < Xhandle
    properties
        nb_strand
        conductivite %S/m
        dwire
        facteur_de_remplissage
        freq
    end
    properties
        da=0;
        dstrand=0;
        Fr=0;
        Gr=0;
        effet_peau=0;
        Rdc=0;
        Klg=0;

        
    end
    
    methods
        function obj = Litzwire(args)
            arguments
              
                args.nb_strand =1;
                args.conductivite = 58e6;
                args.dwire=1e-6;
                args.facteur_de_remplissage=1;
                args.freq=1;

            end
            % ---
            obj@Xhandle;
            % ---
            obj <= args;
            % ---
        end
    end


    methods
      
        function calcul_properties(obj)

                            mu_0 = 4e-7*pi;
                            mu = mu_0;
                            omega = 2*pi*obj.freq;
                        
                            kappa = sqrt(-1i*omega*obj.conductivite*mu);
                        
                            obj.dstrand = obj.dwire * sqrt(obj.facteur_de_remplissage/obj.nb_strand);
                        
                            a = obj.dstrand/2;
                        
                            obj.effet_peau =  1/sqrt(pi*mu_0*obj.conductivite*obj.freq);
                        
                            obj.da = obj.dwire;
                        
                            obj.Rdc = 4/(obj.conductivite*pi*obj.dstrand^2);
                        
                            epsilon = obj.dstrand/(sqrt(2)*obj.effet_peau);
                        
                            z = epsilon*exp(1i*3*pi/4);
                        
                            ber0 = real(besselj(0,z));
                            bei0 = imag(besselj(0,z));
                            ber1 = real(besselj(1,z));
                            bei1 = imag(besselj(1,z));
                            ber2 = real(besselj(2,z));
                            bei2 = imag(besselj(2,z));
                        
                            obj.Gr = -((epsilon*pi^2*obj.dstrand^2)/sqrt(8)) *((ber2*ber1+ber2*bei1)/(ber0^2+bei0^2) + (bei2*bei1 - bei2*ber1)/(ber0^2+bei0^2));
                        
                            obj.Fr =(epsilon/sqrt(32))*((ber0*bei1 - ber0*ber1)/(ber1^2 + bei1^2) - (bei0*ber1 + bei0*bei1)/(ber1^2 + bei1^2));
                        
                            Klg_complexe = -2*pi*kappa*a*besselj(1,kappa*a)/(obj.conductivite*besselj(0,kappa*a));
                        
                            obj.Klg = real(Klg_complexe);

      end


        function setup(obj)

           obj.calcul_properties;

        end

  














    
end

end
