#include "sqlrdd.ch"    && para trab. bd sql
#Include "Inkey.Ch"     && teclas
#Include "Ord.Ch"       && set_scope funcionar
#include "pgs.ch"       && abilita postgresql (usamos este)
#include "mysql.ch"     && abilita mySQL      (outro tipo de serv.)
#include "firebird.ch"  && abilita firebird   (outro tipo de serv.)
#include "wvtwin.ch"    && necessary to use pseudo-function RGB

Function main
Para Tamanho

LOCAL ScreenWidth := Wvw_GetScreenWidth(), ScreenHeight := Wvw_GetScreenHeight()
REQUEST DBFCDX
REQUEST SR_PGS
RddSetDefault('DBFCDX')
Wvw_Setcodepage(,255)

If Tamanho = Nil
   If ScreenWidth > 1024
      nHeight = Int(ScreenHeight / maxrow() * 0.85)
      nWidth  = Int(ScreenWidth / maxcol() -.5)
      wvw_setfont(,'Lucida Console', nHeight , nWidth )
   Elseif ScreenWidth >= 1024
      Temp = Wvw_Setfont(,'Lucida Console',28,12,500,5)
   Else
      Temp = Wvw_Setfont(,'Lucida Console',22,10,0,4)
   Endif
Else
   If Tamanho = '1'
      Temp = Wvw_Setfont(,'Lucida Console',28,14,0)
   ElseIf Tamanho = '2'
      Temp = Wvw_Setfont(,'Lucida Console',21,11,700)
   ElseIf Tamanho = '3'
      Temp = Wvw_Setfont(,'Courier New',28,12,500,5)
   Else
      Temp = Wvw_Setfont(,'Courier New',22,10,0,4)
   Endif
Endif
empresa = 'VIACAO RIODOCE LTDA'
Sr_SetBaseLang(2)                    && Para que as mensagens de erro do SQL sejam retornadas em portugues
Sr_ErrorOnGotoToInvalidRecord(.f.)   && Para qdo der um GO <Num> para um registro que naum existe naum exibir mensagem de erro
Sr_UseDeleteds(.f.)                  && Para qdo deletar um registro ele ser apagado definitivamente
Inicio()
empresa = 'VIACAO RIODOCE LTDA'
Private Tempsdbf :='X'+alltrim(str(seconds(),10,2))
Private TmpVet03 :={}
Aadd(TmpVet03,{'setor     ','C',03,0}) 
Aadd(TmpVet03,{'totalKms  ','N',12,2})
Aadd(TmpVet03,{'consumoD  ','N',12,2})
Aadd(TmpVet03,{'totalSai  ','N',12,2})
DbCreate(TempsDbf,TmpVet03,"DBFCDX")
Commit
Private xTmp  :=Left(TempsDbf,Len(TempsDbf)-3)
Sele 0
If !Net_Use(TempsDbf,.t.,10, , , , ,"DBFCDX")
   Msg('Arquivo temporario nao disponivel.')
   Return
Endif
select &xTmp
INDEX ON setor tag s01 To &xtmp
///////////////////////////////////////////////////////
///////////////////////////////////////////////////////
Private Tempsdbf :='T'+alltrim(str(seconds(),10,2))
Private TmpVet02 :={}
Aadd(TmpVet02,{'setor       ','C',3,0}) 
Aadd(TmpVet02,{'tEntraD     ','N',12,2})
Aadd(TmpVet02,{'tSaidaD     ','N',12,2})
Aadd(TmpVet02,{'tSaldoD     ','N',12,2})
Aadd(TmpVet02,{'tMediaD     ','N',6,2})
Aadd(TmpVet02,{'tEntraA     ','N',12,2})
Aadd(TmpVet02,{'tSaidaA     ','N',12,2})
Aadd(TmpVet02,{'tSaldoA     ','N',12,2})
Aadd(TmpVet02,{'tEntraM     ','N',12,2})
Aadd(TmpVet02,{'tSaidaM     ','N',12,2})
Aadd(TmpVet02,{'tSaldoM     ','N',12,2})
Aadd(TmpVet02,{'tEntraDf    ','N',12,2})
Aadd(TmpVet02,{'tSaidaDf    ','N',12,2})
Aadd(TmpVet02,{'tSaldoDf    ','N',12,2})
Aadd(TmpVet02,{'tEntraHi    ','N',12,2})
Aadd(TmpVet02,{'tSaidaHi    ','N',12,2})
Aadd(TmpVet02,{'tSaldoHi    ','N',12,2})
Aadd(TmpVet02,{'tEntraF     ','N',12,2})
Aadd(TmpVet02,{'tSaidaF     ','N',12,2})
Aadd(TmpVet02,{'tSaldoF     ','N',12,2})
Aadd(TmpVet02,{'tEntradG    ','N',12,2})
Aadd(TmpVet02,{'tSaidaG     ','N',12,2})
Aadd(TmpVet02,{'tSaldoG     ','N',12,2})
DbCreate(TempsDbf,TmpVet02,"DBFCDX")
Commit
Private tTemp  :=Left(TempsDbf,Len(TempsDbf)-3)
Sele 0
If !Net_Use(TempsDbf,.t.,10, , , , ,"DBFCDX")
   Msg('Arquivo temporario nao disponivel.')
   Return
Endif
select &tTemp
index on setor tag ind01 To &tTemp
///////////////////////////////////////////////////////
Private Tempsdbf :='S'+alltrim(str(seconds(),10,2))
Private TmpVet :={}
Aadd(TmpVet,{'mesAno    ','C',06,0}) 
Aadd(TmpVet,{'setor     ','C',03,0}) 
Aadd(TmpVet,{'nome      ','C',20,0}) 
Aadd(TmpVet,{'sdAntDie  ','N',12,2})
Aadd(TmpVet,{'sdAntA32  ','N',12,2})
Aadd(TmpVet,{'sdAntMtr  ','N',12,2})
Aadd(TmpVet,{'sdAntDif  ','N',12,2})
Aadd(TmpVet,{'sdAntHdr  ','N',12,2})
Aadd(TmpVet,{'sdAntFre  ','N',12,2})
Aadd(TmpVet,{'sdAntGra  ','N',12,2})
DbCreate(TempsDbf,TmpVet,"DBFCDX")
Commit
Private Tmp  :=Left(TempsDbf,Len(TempsDbf)-3)
Sele 0
If !Net_Use(TempsDbf,.t.,10, , , , ,"DBFCDX")
   Msg('Arquivo temporario nao disponivel.')
   Return
Endif
select &Tmp
INDEX ON setor tag s01 To &tmp
///////////////////////////////////////////////////////
///////////////////////////////////////////////////////
Private Tempsdbf :='M'+alltrim(str(seconds(),10,2))
Private TmpVet01 :={}
Aadd(TmpVet01,{'setor        ','C',3,0}) 
Aadd(TmpVet01,{'dia          ','C',2,0}) 
Aadd(TmpVet01,{'nrnota       ','C',6,0}) 
Aadd(TmpVet01,{'entradaD     ','N',12,2})
Aadd(TmpVet01,{'SaidaD       ','N',12,2})
Aadd(TmpVet01,{'saldoD       ','N',12,2})
Aadd(TmpVet01,{'mediaD       ','N',4,1})
Aadd(TmpVet01,{'entraAr3     ','N',12,2})
Aadd(TmpVet01,{'SaidaAr3     ','N',12,2})
Aadd(TmpVet01,{'saldoAr3     ','N',10,2})
Aadd(TmpVet01,{'entradaM     ','N',12,2})
Aadd(TmpVet01,{'SaidaM       ','N',12,2})
Aadd(TmpVet01,{'saldoM       ','N',12,2})
Aadd(TmpVet01,{'entradif     ','N',12,2})
Aadd(TmpVet01,{'SaidaDif     ','N',12,2})
Aadd(TmpVet01,{'saldoDif     ','N',12,2})
Aadd(TmpVet01,{'entraHi      ','N',12,2})
Aadd(TmpVet01,{'SaidaHi      ','N',12,2})
Aadd(TmpVet01,{'saldoHi      ','N',12,2})
Aadd(TmpVet01,{'entradaF     ','N',12,2})
Aadd(TmpVet01,{'SaidaF       ','N',12,2})
Aadd(TmpVet01,{'saldoF       ','N',12,2})
Aadd(TmpVet01,{'entradGr     ','N',12,2})
Aadd(TmpVet01,{'SaidaGr      ','N',12,2})
Aadd(TmpVet01,{'saldoGr      ','N',12,2})
DbCreate(TempsDbf,TmpVet01,"DBFCDX")
Commit
Private Temp  :=Left(TempsDbf,Len(TempsDbf)-3)
Sele 0
If !Net_Use(TempsDbf,.t.,10, , , , ,"DBFCDX")
   Msg('Arquivo temporario nao disponivel.')
   Return
Endif
select &Temp
index on dia   tag ind01 To &temp
index on setor tag ind02 To &temp

///////////////////////////////////////////////////////
Fd := Fopen('consumodiarioDieselLubrificantes.csv')
Buffer := ""
if fd < 1
   Alert("Arquivo Nao encontrado",,"11/8")
   return
endif
@ 23,05 Say 'Aguarde Inpor‡Æo de funcion rios...'
tmpVet[1]:='@@@@'
@ 23,01 clear to 23,79
do while .t. 
   if empty(tmpVet[1])
      exit
   endif   
   Do While .T.
      xRet = hb_freadline(fd , @buffer)
      If Empty(Buffer) .And. xRet = -1 .or. empty(tmpVet[1])
         Exit
      Endif
      tmpVet = mySplit(buffer+';')
      if empty(tmpvet[1])
         exit
      endif   
      select &tmp
      seek alltrim(tmpVet[2])
      if !found()
         Adireg(0)
      else
         reglock(0)
      endif      
      //@ 23,10 say tmpVet[1]
      //@ 23,20 say tmpVet[2]
      //@ 23,33 say tmpVet[3]
      replace mesano       with alltrim(tmpVet[1])
      replace setor        With alltrim(tmpVet[2])
      replace nome         With alltrim(tmpVet[3])
      replace sdAntDie     with if(right(alltrim(tmpvet[4]),1)='-',xw(tmpvet[4]),xww(tmpvet[4]))  
      replace sdAnta32     with if(right(alltrim(tmpvet[5]),1)='-',xw(tmpvet[5]),xww(tmpvet[5]))  
      replace sdAntMtr     with if(right(alltrim(tmpvet[6]),1)='-',xw(tmpvet[6]),xww(tmpvet[6]))  
      replace sdAntDif     with if(right(alltrim(tmpvet[7]),1)='-',xw(tmpvet[7]),xww(tmpvet[7]))  
      replace sdAntHdr     with if(right(alltrim(tmpvet[8]),1)='-',xw(tmpvet[8]),xww(tmpvet[8])) 
      replace sdAntFre     with if(right(alltrim(tmpvet[9]),1)='-',xw(tmpvet[9]),xww(tmpvet[9]))  
      replace sdAntGra     with if(right(alltrim(tmpvet[10]),1)='-',xw(tmpvet[10]),xww(tmpvet[10]))
      exit
   enddo   
   do while .t.   
      xRet = hb_freadline(fd , @buffer)
      If Empty(Buffer) .And. xRet = -1 
         Exit
      Endif
      tmpVet01 = mySplit(buffer+';')
      if len(tmpvet01[1])<=2 //Confere se terminou a linha dos movimentos emtradas e saidas 
         select &temp
         seek alltrim(tmpVet01[1])
         if !found()
            Adireg(0)
         else
            reglock(0)
         endif      
         //@ 23,10 say tmpVet01[1]
         //@ 23,10 say tmpVet01[2]
         //@ 23,11 say tmpVet01[3]
         xDia:=if(len(tmpvet01[1])>1,alltrim(tmpVet01[1]),strzero(val(tmpvet01[1]),2))
         replace setor                with alltrim(tmpvet[2])
         replace dia                  with xDia
         replace nrnota               with alltrim(tmpVet01[2])
         replace entradaD             with if(right(alltrim(tmpvet01[3]),1)='-',xw(tmpvet01[3]),xww(tmpvet01[3]))   
         replace saidaD               with if(right(alltrim(tmpvet01[4]),1)='-',xw(tmpvet01[4]),xww(tmpvet01[4]))   
         replace saldoD               with if(right(alltrim(tmpvet01[5]),1)='-',xw(tmpvet01[5]),xww(tmpvet01[5]))   
         replace mediaD               with if(right(alltrim(tmpvet01[6]),1)='-',xw(tmpvet01[6]),xww(tmpvet01[6]))
         replace entraAr3             with if(right(alltrim(tmpvet01[7]),1)='-',xw(tmpvet01[7]),xww(tmpvet01[7]))
         replace SaidaAr3             with if(right(alltrim(tmpvet01[8]),1)='-',xw(tmpvet01[8]),xww(tmpvet01[8]))
         replace saldoAr3             with if(right(alltrim(tmpvet01[9]),1)='-',xw(tmpvet01[9]),xww(tmpvet01[9]))
         replace entradaM             with if(right(alltrim(tmpvet01[10]),1)='-',xw(tmpvet01[10]),xww(tmpvet01[10]))   
         replace SaidaM               with if(right(alltrim(tmpvet01[11]),1)='-',xw(tmpvet01[11]),xww(tmpvet01[11])) 
         replace saldoM               with if(right(alltrim(tmpvet01[12]),1)='-',xw(tmpvet01[12]),xww(tmpvet01[12]))
         replace entradif             with if(right(alltrim(tmpvet01[13]),1)='-',xw(tmpvet01[13]),xww(tmpvet01[13]))   
         replace SaidaDif             with if(right(alltrim(tmpvet01[14]),1)='-',xw(tmpvet01[14]),xww(tmpvet01[14]))  
         replace saldoDif             with if(right(alltrim(tmpvet01[15]),1)='-',xw(tmpvet01[15]),xww(tmpvet01[15]))  
         replace entraHi              with if(right(alltrim(tmpvet01[16]),1)='-',xw(tmpvet01[16]),xww(tmpvet01[16])) 
         replace SaidaHi              with if(right(alltrim(tmpvet01[17]),1)='-',xw(tmpvet01[17]),xww(tmpvet01[17])) 
         replace saldoHi              with if(right(alltrim(tmpvet01[18]),1)='-',xw(tmpvet01[18]),xww(tmpvet01[18])) 
         replace entradaF             with if(right(alltrim(tmpvet01[19]),1)='-',xw(tmpvet01[19]),xww(tmpvet01[19]))  
         replace SaidaF               with if(right(alltrim(tmpvet01[20]),1)='-',xw(tmpvet01[20]),xww(tmpvet01[20]))  
         replace saldoF               with if(right(alltrim(tmpvet01[21]),1)='-',xw(tmpvet01[21]),xww(tmpvet01[21])) 
         replace entradGr             with if(right(alltrim(tmpvet01[22]),1)='-',xw(tmpvet01[22]),xww(tmpvet01[22]))
         replace SaidaGr              with if(right(alltrim(tmpvet01[23]),1)='-',xw(tmpvet01[23]),xww(tmpvet01[23]))
         replace saldoGr              with if(right(alltrim(tmpvet01[24]),1)='-',xw(tmpvet01[24]),xww(tmpvet01[24]))
      else
         //Confere se terminou a linha dos movimentos emtradas e saidas 
         tmpVet02 = mySplit(buffer+';')
         select &tTemp
         seek alltrim(tmpVet[2])
         if !found()
            Adireg(0)
         else
            reglock(0)
         endif  
         altd()
         xSetor:=alltrim(tmpvet[2])      
         replace setor     with xSetor
         replace tEntraD   with if(right(alltrim(tmpvet02[1]),1)='-',xw(tmpvet02[1]),xww(tmpvet02[1]))  
         replace tSaidaD   with if(right(alltrim(tmpvet02[2]),1)='-',xw(tmpvet02[2]),xww(tmpvet02[2])) 
         replace tSaldoD   with if(right(alltrim(tmpvet02[3]),1)='-',xw(tmpvet02[3]),xww(tmpvet02[3])) 
         replace tMediaD   with if(right(alltrim(tmpvet02[4]),1)='-',xw(tmpvet02[4]),xww(tmpvet02[4]))    
         replace tEntraA   with if(right(alltrim(tmpvet02[5]),1)='-',xw(tmpvet02[5]),xww(tmpvet02[5]))  
         replace tSaidaA   with if(right(alltrim(tmpvet02[6]),1)='-',xw(tmpvet02[6]),xww(tmpvet02[6]))  
         replace tSaldoA   with if(right(alltrim(tmpvet02[7]),1)='-',xw(tmpvet02[7]),xww(tmpvet02[7]))  
         replace tEntraM   with if(right(alltrim(tmpvet02[8]),1)='-',xw(tmpvet02[8]),xww(tmpvet02[8]))   
         replace tSaidaM   with if(right(alltrim(tmpvet02[9]),1)='-',xw(tmpvet02[9]),xww(tmpvet02[9]))   
         replace tSaldoM   with if(right(alltrim(tmpvet02[10]),1)='-',xw(tmpvet02[10]),xww(tmpvet02[10]))  
         replace tEntraDf  with if(right(alltrim(tmpvet02[11]),1)='-',xw(tmpvet02[11]),xww(tmpvet02[11]))
         replace tSaidaDf  with if(right(alltrim(tmpvet02[12]),1)='-',xw(tmpvet02[12]),xww(tmpvet02[12]))
         replace tSaldoDf  with if(right(alltrim(tmpvet02[13]),1)='-',xw(tmpvet02[13]),xww(tmpvet02[13]))
         replace tEntraHi  with if(right(alltrim(tmpvet02[14]),1)='-',xw(tmpvet02[14]),xww(tmpvet02[14]))
         replace tSaidaHi  with if(right(alltrim(tmpvet02[15]),1)='-',xw(tmpvet02[15]),xww(tmpvet02[15]))
         replace tSaldoHi  with if(right(alltrim(tmpvet02[16]),1)='-',xw(tmpvet02[16]),xww(tmpvet02[16]))
         replace tEntraF   with if(right(alltrim(tmpvet02[17]),1)='-',xw(tmpvet02[17]),xww(tmpvet02[17]))
         replace tSaidaF   with if(right(alltrim(tmpvet02[18]),1)='-',xw(tmpvet02[18]),xww(tmpvet02[18])) 
         replace tSaldoF   with if(right(alltrim(tmpvet02[19]),1)='-',xw(tmpvet02[19]),xww(tmpvet02[19]))
         replace tEntradG  with if(right(alltrim(tmpvet02[20]),1)='-',xw(tmpvet02[20]),xww(tmpvet02[20])) 
         replace tSaidaG   with if(right(alltrim(tmpvet02[21]),1)='-',xw(tmpvet02[21]),xww(tmpvet02[21])) 
         replace tSaldoG   with if(right(alltrim(tmpvet02[22]),1)='-',xw(tmpvet02[22]),xww(tmpvet02[22])) 
         xRet = hb_freadline(fd , @buffer)
         tmpVet03 = mySplit(buffer+';')
         select &xTmp
         seek alltrim(tmpVet[2])
         if !found()
            Adireg(0)
         else
            reglock(0)
         endif 
         xSetor:=alltrim(tmpvet[2])      
         replace setor     with xSetor
         replace totalKms  with if(right(alltrim(tmpvet03[1]),1)='-',xw(tmpvet03[1]),xww(tmpvet03[1])) 
         replace consumoD  with if(right(alltrim(tmpvet03[2]),1)='-',xw(tmpvet03[2]),xww(tmpvet03[2])) 
         xRet = hb_freadline(fd , @buffer)
         tmpVet04 = mySplit(buffer+';')
         replace totalSai with if(right(alltrim(tmpvet04[1]),1)='-',xw(tmpvet04[1]),xww(tmpvet04[1])) 
         exit
      endif 
   Enddo
   loop
enddo
commit
//Pausa("Importacao concluida.")
Programa  = Procname()  
Opcao     = 'CONSUMO DIARIO DE COMBUSTIVEL E LUBRIFICANTES:'
clin=61
cpag=0
//do while .t.
qSetor = space(3)
//@ 23,05 clear to 23,78
//@ 23,05 say 'Informe Setor:'
//@ 23,20 get qSetor pict '999' color "7/8,0/7"
//read
//if lastkey() = 27
//   return
//endif   
if !premissao(.t.)
   return
endif
?? dprint("Doze")
?? dprint("Condon")
select &Tmp
GO TOP
//if !empty(qSetor)
//   seek qSetor
//endif   
//altd()
do while !eof()
   if !empty(qSetor)
      oSetor = qSetor
   else 
      oSetor = setor 
   endif   
   if oSetor != setor
      skip 
      loop 
   endif     
   If clin >= 44
      cpag++
      If cpag # 1
         eject
      endif   
      @ 01,00  say  'Prodata'
      @ 01,82  say empresa
      @ 01,210 say 'Pag:'
      @ 01,214 say cpag pict '999'
      @ 02,00  say Programa
      @ 02,73  say Opcao
      @ 02,132 say left(mesAno,2)+'/'+right(mesano,4)
      @ 02,210 say 'Emissao:'
      @ 02,218 say date()
      @ 03,00  say 'ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿'
      @ 04,00  say '³                  O L E O  D I E S E L           ³         A R L A  32            ³     O L E O   M O T O R     ³       O L E O   D I F.      ³O L E O  H I D R A U L I C O ³ O L E O  F R E I O          ³     O L E O  G R A X A      ³'  
      @ 05,00  say '³DIA  NF      ENTRADA      SAIDA     SALDO   MEDIA³ENTRADA       SAIDA        SALDO³ENTRADA       SAIDA     SALDO³ENTRADA        SAIDA    SALDO³ENTRADA       SAIDA     SALDO³ENTRADA     SAIDA       SALDO³ENTRADA      SAIDA      SALDO³'                                        
      @ 06,00  say 'ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´'
      @ 07,00  say '³'
      @ 07,03  Say 'Setor: ' +oSetor+' '+ nome
      @ 07,50  say '³'
      @ 07,83  say '³'
      @ 07,113 say '³'
      @ 07,143 say '³'
      @ 07,173 say '³'
      @ 07,203 say '³'
      @ 07,233 say '³'
      @ 08,00  say '³'
      @ 08,03  say  'SALDO ANTERIOR-->'
      @ 08,34  say sdAntDie pict '@R 999,999.99'
      @ 08,50  say '³'
      @ 08,73  say sdAnta32 pict '@R 999,999.99'
      @ 08,83  say '³'
      @ 08,103 say sdAntMtr pict '@R 999,999.99' 
      @ 08,113 say '³'
      @ 08,133 say sdAntDif  pict '@R 999,999.99'
      @ 08,143 say '³'
      @ 08,163 say sdAntHdr  pict '@R 999,999.99'
      @ 08,173 say '³'
      @ 08,193 say sdAntFre  pict '@R 999,999.99'
      @ 08,203 say '³'
      @ 08,223 say sdAntGra  PICT '@R 999,999.99'
      @ 08,233 say '³'
      @ 09,00  say 'ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´'
      clin=10
   endif
   select &temp
   ordem(2)
   seek oSetor
   do while osetor = setor 
      if oSetor != setor
         skip  
         loop  
      endif   
      @ clin,00 say '³'
      @ clin,01 say dia      pict '99'
      @ clin,04 say nrnota   pict '999999' 
      @ clin,13 say entradaD pict '@R 99,999.99'
      @ clin,24 say SaidaD   pict '@R 99,999.99'
      @ clin,34 say saldoD   pict '@R 999,999.99'
      @ clin,44 say mediaD   pict '999.99' 
      @ clin,50 say '³' 
      store 99999.99 to x1,x2,x3
      @ clin,51 say entraAr3 pict '@R 999,999.99'
      @ clin,62 say SaidaAr3 pict '@R 999,999.99'
      @ clin,73 say saldoAr3 pict '@R 999,999.99'
      @ clin,83  say '³'
      @ clin,84  say entradaM pict '@R 99,999.99'
      @ clin,94  say saidaM   pict '@R 99,999.99'
      @ clin,104 say saldoM   pict '@R 99,999.99'
      @ clin,113 say '³'
      @ clin,114 say EntraDif  pict '@R 99,999.99'
      @ clin,124 say SaidaDif  pict '@R 99,999.99'
      @ clin,134 say saldoDif  pict '@R 99,999.99'
      @ clin,143 say '³'
      @ clin,144 say entraHi  pict '@R 99,999.99'
      @ clin,154 say SaidaHi  pict '@R 99,999.99'
      @ clin,164 say saldoHi  pict '@R 99,999.99'
      @ clin,173 say '³'
      @ clin,174 say entradaF pict '@R 99,999.99'
      @ clin,184 say SaidaF   pict '@R 99,999.99'
      @ clin,194 say saldoF   pict '@R 99,999.99'
      @ clin,203 say '³'
      @ clin,204 say entradGr pict '@R 99,999.99'
      @ clin,214 say SaidaGr  pict '@R 99,999.99'
      @ clin,224 Say saldoGr  pict '@R 99,999.99'
      @ clin,233 say '³'
      clin++
      skip  
   enddo
   altd()
   select &tTemp
   seek oSetor
   @ clin,00   say 'ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´'
   @ ++clin,00 say '³ Totais:'
   @ clin,12   say tEntraD  pict '@R 999,999.99'
   @ clin,23   say tSaidaD  pict '@R 999,999.99'
   @ clin,34   say tSaldoD  pict '@R 999,999.99'
   @ clin,44   say tMediaD  pict '999.99' 
   @ clin,50   say '³'
   store 999999.99 to x1,x2,x3
   @ clin,51   say tEntraA  pict '@R 999,999.99'
   @ clin,62   say tSaidaA  pict '@R 999,999.99'
   @ clin,73   say tSaldoA  pict '@R 999,999.99'
   @ clin,83   say '³'
   @ clin,84   say tEntraM  pict '@R 99,999.99'
   @ clin,94   say tSaidaM  pict '@R 99,999.99'
   @ clin,104  say tSaldoM  pict '@R 99,999.99'
   @ clin,113  say '³'
   @ clin,114  say tEntraDf  pict '@R 99,999.99'
   @ clin,124  say tSaidaDf  pict '@R 99,999.99'
   @ clin,134  say tsaldoDf  pict '@R 99,999.99'
   @ clin,143  say '³'
   @ clin,144  say tEntraHi  pict '@R 99,999.99'
   @ clin,154  say tSaidaHi  pict '@R 99,999.99'
   @ clin,164  say tSaldoHi  pict '@R 99,999.99'
   @ clin,173  say '³'
   @ clin,174  say tEntraF   pict '@R 99,999.99'
   @ clin,184  say tSaidaF   pict '@R 99,999.99'
   @ clin,194  say tSaldoF   pict '@R 99,999.99'
   @ clin,203  say '³'
   @ clin,204  say tEntradG  pict '@R 99,999.99'
   @ clin,214  say tSaidaG  pict '@R 99,999.99'
   @ clin,224  Say tSaldoG  pict '@R 99,999.99'
   @ clin,233  say '³'
   clin++
   @ clin,00   say 'ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ'
   clin++
   select &xTmp
   seek oSetor
   @ clin,00   say '³'
   @ clin,01   say 'Total de Kms por setor:'
   @ clin,28   say  totalKms pict '@E 999,999.99'
   @ clin,50   say '³'
   @ ++clin,00 say '³'
   @ clin,01   say 'Consumo de diesel sem quilometragem:'
   @ clin,39   say consumoD pict '@E 999,999.99'
   @ clin,50   say '³'
   @ ++clin,00 say '³'
   @ clin,01   say 'Total das saidas de diesel da Fazenda:'
   @ clin,39   say totalSai pict '@E 999,999.99'
   @ clin,50   say '³'
   @ ++clin,00 Say 'ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ'  
   //altd()
   clin++
   select &Tmp
   skip   
enddo    

eject  
?? Dprint('Condoff')+Dprint('Dez')
premissao(.F.,,"P")
Fclose(Fd)
//enddo
select &Temp
use
Close Data
Return 
/**/
/////////////////////////////
Func mySplit
/////////////////////////////
Para wLinha
Private wVet:={}, Posi
// tirando o primeiro pipe
Do While At(';',wLinha) > 0
   Posi =  At(';',wLinha)
   Aadd(wVet, Left(wLinha, Posi-1) )
   wLinha=Subs(wLinha,Posi+1,3000)
Enddo
Return wVet

///////////////////////
function xw
///////////////////////   
parame x1,x2   
vl1:=StrTran(x1,".","")
vl2:=StrTran(vl1,",",".")
return val(vl2)*-1      

/////////////////////////
function xww
/////////////////////////   
parame x1,x2   
vl1:=StrTran(x1,".","")
vl2:=StrTran(vl1,",",".")
return val(vl2)      


/*
     
vl1:=StrTran(tmpVet[4],".","")
vl2:=StrTran(vl1,",",".")
vl3:=StrTran(tmpVet[5],".","")
vl4:=StrTran(vl3,",",".")
vl5:=StrTran(tmpVet[6],".","")
vl6:=StrTran(vl5,",",".")
vl7:=StrTran(tmpVet[7],".","")
vl8:=StrTran(vl7,",",".")

vl9:=StrTran(tmpVet[8],".","")
vl10:=StrTran(vl9,",",".")
vl11:=StrTran(tmpVet[09],".","")
vl12:=StrTran(vl1,",",".")
vl13:=StrTran(tmpVet[10],".","")
vl14:=StrTran(vl13,",",".")
vl1:=StrTran(tmpVet01[3],".","")
vl2:=StrTran(vl1,",",".")
vl3:=StrTran(tmpVet01[4],".","")
vl4:=StrTran(vl3,",",".")
vl5:=StrTran(tmpVet01[5],".","")
vl6:=StrTran(vl5,",",".")
vl7:=StrTran(tmpVet01[6],".","")
vl8:=StrTran(vl7,",",".")
     
vl1:=StrTran(tmpVet01[7],".","")
vl2:=StrTran(vl1,",",".")
vl3:=StrTran(tmpVet01[8],".","")
vl4:=StrTran(vl3,",",".")
vl5:=StrTran(tmpVet01[9],".","")
vl6:=StrTran(vl5,",",".")

vl1:=StrTran(tmpVet01[10],".","")
vl2:=StrTran(vl1,",",".")
vl3:=StrTran(tmpVet01[11],".","")
vl4:=StrTran(vl3,",",".")
vl5:=StrTran(tmpVet01[12],".","")
vl6:=StrTran(vl5,",",".")

vl1:=StrTran(tmpVet01[13],".","")
vl2:=StrTran(vl1,",",".")
vl3:=StrTran(tmpVet01[14],".","")
vl4:=StrTran(vl3,",",".")
vl5:=StrTran(tmpVet01[15],".","")
vl6:=StrTran(vl5,",",".")

vl1:=StrTran(tmpVet01[16],".","")
vl2:=StrTran(vl1,",",".")
vl3:=StrTran(tmpVet01[17],".","")
vl4:=StrTran(vl3,",",".")
vl5:=StrTran(tmpVet01[18],".","")
vl6:=StrTran(vl5,",",".")

vl1:=StrTran(tmpVet01[19],".","")
vl2:=StrTran(vl1,",",".")
vl3:=StrTran(tmpVet01[20],".","")
vl4:=StrTran(vl3,",",".")
vl5:=StrTran(tmpVet01[21],".","")
vl6:=StrTran(vl5,",",".")

vl1:=StrTran(tmpVet01[22],".","")
vl2:=StrTran(vl1,",",".")
vl3:=StrTran(tmpVet01[23],".","")
vl4:=StrTran(vl3,",",".")
vl5:=StrTran(tmpVet01[24],".","")
vl6:=StrTran(vl5,",",".")


vl1:=StrTran(tmpVet01[1],".","")
vl2:=StrTran(vl1,",",".")
vl3:=StrTran(tmpVet01[2],".","")
vl4:=StrTran(vl3,",",".")
vl5:=StrTran(tmpVet01[3],".","")
vl6:=StrTran(vl5,",",".")
vl7:=StrTran(tmpVet01[4],".","")
vl8:=StrTran(vl7,",",".")

vl1:=StrTran(tmpVet01[5],".","")
vl2:=StrTran(vl1,",",".")
vl3:=StrTran(tmpVet01[6],".","")
vl4:=StrTran(vl3,",",".")
vl5:=StrTran(tmpVet01[7],".","")
vl6:=StrTran(vl5,",",".")

vl1:=StrTran(tmpVet01[8],".","")
vl2:=StrTran(vl1,",",".")
vl3:=StrTran(tmpVet01[9],".","")
vl4:=StrTran(vl3,",",".")
vl5:=StrTran(tmpVet01[10],".","")
vl6:=StrTran(vl5,",",".")
     
*/   