function ppp1
Public Snome,Auser
Auser:='4'
Wwwnome := 'Prodata'
Public Funcao := ''
Opcao    = " Menu Geral do Sistema Integrado "
Programa = 'Ce_sql'
Chavek=.T.

Funcao = Space(03)
Opcao = '** Cadastros **'
Kcondicoes=''
//If Alert('Confirma Importacao',{'SIM','NAO'},"8/15") # 1
//   Return
//Endif
//Inicio()

Vet_M1:={{' Consumo Diario de combustiveis e Lubrificantes',(Auser $ '1253E4'),"" },;  
         {' Controlede consumo de Lubrificantes               ',(Auser $ 'EXEXE4'),"Ppp10a"},;
         {' Controle consumo de Diesel                    ',(Auser $ '1234'),""}}
Ace_01 := .T.
Do While .T.
   Corppp(1)
   Diz(' Tecle [Esc] para Sair',1)
   Set Color to 15/1,1/15
   Rodamenu(.T.)
   prg_abr:=''
   __Menupsic('Op01',Vet_M1,6,2,4,16,1,"4,10",.F.)
   Rodamenu(.F.)
   T_Ppp1=Savescreen(0,0,24,79)
   Do Case
      Case Op01 = 0 .Or. !Ace_01
           Exit
      Case Op01 = 1  .Or. !Ace_01
           consumo01() 
           //Restscreen(0,0,24,79,T_Ppp1)
   Endcase
   Restscreen(0,0,24,79,T_Ppp1)
   Close All
Enddo
Close All
Retur
