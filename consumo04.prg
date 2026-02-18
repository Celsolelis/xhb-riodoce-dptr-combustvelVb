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
close all 
Sr_SetBaseLang(2)                    && Para que as mensagens de erro do SQL sejam retornadas em portugues
Sr_ErrorOnGotoToInvalidRecord(.f.)   && Para qdo der um GO <Num> para um registro que naum existe naum exibir mensagem de erro
Sr_UseDeleteds(.f.)                  && Para qdo deletar um registro ele ser apagado definitivamente
Inicio()
empresa = 'V I A C A O  R I O D O C E  L T D A'
Private Tempsdbf :='S'+alltrim(str(seconds(),10,2))
Private TmpVet01 :={}
Aadd(TmpVet01,{'setor     ','C',03,0}) 
Aadd(TmpVet01,{'descricao ','C',30,2})
Aadd(TmpVet01,{'mesAno    ','C',6,0})
DbCreate(TempsDbf,TmpVet01,"DBFCDX")
Commit
Private Tmp  :=Left(TempsDbf,Len(TempsDbf)-3)
Sele 0
If !Net_Use(TempsDbf,.t.,10, , , , ,"DBFCDX")
   Msg('Arquivo temporario nao disponivel.')
   Return
Endif
select &Tmp
INDEX ON setor+mesano tag set01 To &tmp
///////////////////////////////////////////////////////

///////////////////////////////////////////////////////
Private Tempsdbf :='D'+alltrim(str(seconds(),10,2))
Private TmpVet02 :={}
Aadd(TmpVet02,{'setor       ','C',3,0}) 
Aadd(TmpVet02,{'sdAntDie    ','N',12,2})
Aadd(TmpVet02,{'EntraD     ','N',12,2})
Aadd(TmpVet02,{'SaidaD     ','N',12,2})
Aadd(TmpVet02,{'SaldoD     ','N',12,2})
Aadd(TmpVet02,{'MediaD     ','N',6,2})

Aadd(TmpVet02,{'sdAntA32    ','N',12,2})
Aadd(TmpVet02,{'EntraA     ','N',12,2})
Aadd(TmpVet02,{'SaidaA     ','N',12,2})
Aadd(TmpVet02,{'SaldoA     ','N',12,2})

Aadd(TmpVet02,{'sdAntMtr    ','N',12,2})
Aadd(TmpVet02,{'EntraM     ','N',12,2})
Aadd(TmpVet02,{'SaidaM     ','N',12,2})
Aadd(TmpVet02,{'SaldoM     ','N',12,2})

Aadd(TmpVet02,{'sdAntDif    ','N',12,2})
Aadd(TmpVet02,{'EntraDf    ','N',12,2})
Aadd(TmpVet02,{'SaidaDf    ','N',12,2})
Aadd(TmpVet02,{'SaldoDf    ','N',12,2})

Aadd(TmpVet02,{'sdAntHdr    ','N',12,2})
Aadd(TmpVet02,{'EntraHi    ','N',12,2})
Aadd(TmpVet02,{'SaidaHi    ','N',12,2})
Aadd(TmpVet02,{'SaldoHi    ','N',12,2})

Aadd(TmpVet02,{'sdAntFre    ','N',12,2})
Aadd(TmpVet02,{'EntraF     ','N',12,2})
Aadd(TmpVet02,{'SaidaF     ','N',12,2})
Aadd(TmpVet02,{'SaldoF     ','N',12,2})

Aadd(TmpVet02,{'sdAntGra  ','N',12,2})
Aadd(TmpVet02,{'EntradG    ','N',12,2})
Aadd(TmpVet02,{'SaidaG     ','N',12,2})
Aadd(TmpVet02,{'SaldoG     ','N',12,2})
DbCreate(TempsDbf,TmpVet02,"DBFCDX")
Commit
Private tmp01  :=Left(TempsDbf,Len(TempsDbf)-3)
Sele 0
If !Net_Use(TempsDbf,.t.,10, , , , ,"DBFCDX")
   Msg('Arquivo temporario nao disponivel.')
   Return
Endif
select &tmp01
index on setor tag ind01 To &tmp01
///////////////////////////////////////////////////////
Private Tempsdbf :='T'+alltrim(str(seconds(),10,2))
Private TmpVet03 :={}
Aadd(TmpVet03,{'tSdAntD     ','N',12,2})
Aadd(TmpVet03,{'tEntraD     ','N',12,2})
Aadd(TmpVet03,{'tSaidaD     ','N',12,2})
Aadd(TmpVet03,{'tSaldoD     ','N',12,2})
Aadd(TmpVet03,{'tMediaD     ','N',6,2})

Aadd(TmpVet03,{'tsAntA32    ','N',12,2})
Aadd(TmpVet03,{'tEntraA     ','N',12,2})
Aadd(TmpVet03,{'tSaidaA     ','N',12,2})
Aadd(TmpVet03,{'tSaldoA     ','N',12,2})

Aadd(TmpVet03,{'tSAntMt    ','N',12,2})
Aadd(TmpVet03,{'tEntraM     ','N',12,2})
Aadd(TmpVet03,{'tSaidaM     ','N',12,2})
Aadd(TmpVet03,{'tSaldoM     ','N',12,2})

Aadd(TmpVet03,{'tSAntDif    ','N',12,2})
Aadd(TmpVet03,{'tEntraDf    ','N',12,2})
Aadd(TmpVet03,{'tSaidaDf    ','N',12,2})
Aadd(TmpVet03,{'tSaldoDf    ','N',12,2})

Aadd(TmpVet03,{'tSAntHdr    ','N',12,2})
Aadd(TmpVet03,{'tEntraHi    ','N',12,2})
Aadd(TmpVet03,{'tSaidaHi    ','N',12,2})
Aadd(TmpVet03,{'tSaldoHi    ','N',12,2})

Aadd(TmpVet03,{'tSAntFre    ','N',12,2})
Aadd(TmpVet03,{'tEntraF     ','N',12,2})
Aadd(TmpVet03,{'tSaidaF     ','N',12,2})
Aadd(TmpVet03,{'tSaldoF     ','N',12,2})

Aadd(TmpVet03,{'tSAntGra    ','N',12,2})
Aadd(TmpVet03,{'tEntradG    ','N',12,2})
Aadd(TmpVet03,{'tSaidaG     ','N',12,2})
Aadd(TmpVet03,{'tSaldoG     ','N',12,2})
DbCreate(TempsDbf,TmpVet03,"DBFCDX")
Commit
Private tTemp  :=Left(TempsDbf,Len(TempsDbf)-3)
Sele 0
If !Net_Use(TempsDbf,.t.,10, , , , ,"DBFCDX")
   Msg('Arquivo temporario nao disponivel.')
   Return
Endif
select &tTemp
//index on setor tag ind01 To &tTemp
///////////////////////////////////////////////////////
Fd := Fopen('folhamensaldiesellubrificantes.txt')
Buffer := ""
if fd < 1
   Alert("Arquivo Nao encontrado",,"11/8")
   return
endif
@ 23,05 Say 'Aguarde Inpor‡Æo de funcion rios...'
tmpVet01[1]:='@@@@'
altd()
@ 23,01 clear to 23,79
do while .t. 
   if empty(tmpVet01[1])
      exit
   endif   
   Do While .T.
      xRet = hb_freadline(fd , @buffer)
      If Empty(Buffer) .And. xRet = -1 .or. empty(tmpVet01[1])
         Exit
      Endif
      tmpVet01 = mySplit(buffer+';')
      if empty(tmpvet01[1])
         exit
      endif   
      gravandoTotais=.f.
      if len(tmpvet01[1])>6 //Confere se terminou a linha dos movimentos emtradas e saidas 
         gravandoTotais=.t.
         exit 
      endif   
      select &tmp
      seek alltrim(tmpVet01[2])
      if !found()
         Adireg(0)
      else
         reglock(0)
      endif      
      replace mesano       with alltrim(tmpVet01[1])
      replace setor        with alltrim(tmpVet01[2])
      replace descricao    with alltrim(tmpVet01[3])
      exit
   enddo   
   do while .t.   
      if gravandoTotais
         exit 
      endif   
      xRet = hb_freadline(fd , @buffer)
      If Empty(Buffer) .And. xRet = -1 
         Exit
      Endif
      //if alltrim(tmpvet01[2]) $ '010|012'
      //   pausa(tmpvet01[2])
      //endif 
      tmpVet02 = mySplit(buffer+';')
      select &tmp01
      seek alltrim(tmpVet01[2])
      if !found()
         Adireg(0)
      else
         reglock(0)
      endif      
      replace setor        with alltrim(tmpvet01[2])
      replace sdAntDie     with if(right(alltrim(tmpvet02[1]),1)='-',xw(tmpvet02[1]),xww(tmpvet02[1]))   
      replace EntraD       with if(right(alltrim(tmpvet02[2]),1)='-',xw(tmpvet02[2]),xww(tmpvet02[2]))   
      replace SaidaD       with if(right(alltrim(tmpvet02[3]),1)='-',xw(tmpvet02[3]),xww(tmpvet02[3]))
      replace SaldoD       with if(right(alltrim(tmpvet02[4]),1)='-',xw(tmpvet02[4]),xww(tmpvet02[4]))
      replace MediaD       with if(right(alltrim(tmpvet02[5]),1)='-',xw(tmpvet02[5]),xww(tmpvet02[5]))
      replace sdAntA32     with if(right(alltrim(tmpvet02[6]),1)='-',xw(tmpvet02[6]),xww(tmpvet02[6]))
      replace EntraA       with if(right(alltrim(tmpvet02[7]),1)='-',xw(tmpvet02[7]),xww(tmpvet02[7]))
      replace SaidaA       with if(right(alltrim(tmpvet02[8]),1)='-',xw(tmpvet02[8]),xww(tmpvet02[8]))
      replace SaldoA       with if(right(alltrim(tmpvet02[9]),1)='-',xw(tmpvet02[9]),xww(tmpvet02[9]))
      replace sdAntMtr     with if(right(alltrim(tmpvet02[10]),1)='-',xw(tmpvet02[10]),xww(tmpvet02[10]))
      replace EntraM       with if(right(alltrim(tmpvet02[11]),1)='-',xw(tmpvet02[11]),xww(tmpvet02[11]))
      replace SaidaM       with if(right(alltrim(tmpvet02[12]),1)='-',xw(tmpvet02[12]),xww(tmpvet02[12]))
      replace SaldoM       with if(right(alltrim(tmpvet02[13]),1)='-',xw(tmpvet02[13]),xww(tmpvet02[13]))
      replace sdAntDif     with if(right(alltrim(tmpvet02[14]),1)='-',xw(tmpvet02[14]),xww(tmpvet02[14]))
      replace EntraDf      with if(right(alltrim(tmpvet02[15]),1)='-',xw(tmpvet02[15]),xww(tmpvet02[15]))
      replace SaidaDf      with if(right(alltrim(tmpvet02[16]),1)='-',xw(tmpvet02[16]),xww(tmpvet02[16]))
      replace SaldoDf      with if(right(alltrim(tmpvet02[17]),1)='-',xw(tmpvet02[17]),xww(tmpvet02[17]))
      replace sdAntHdr     with if(right(alltrim(tmpvet02[18]),1)='-',xw(tmpvet02[18]),xww(tmpvet02[18]))
      replace EntraHi      with if(right(alltrim(tmpvet02[19]),1)='-',xw(tmpvet02[19]),xww(tmpvet02[19]))
      replace SaidaHi      with if(right(alltrim(tmpvet02[20]),1)='-',xw(tmpvet02[20]),xww(tmpvet02[20]))
      replace SaldoHi      with if(right(alltrim(tmpvet02[21]),1)='-',xw(tmpvet02[21]),xww(tmpvet02[21]))
      replace sdAntFre     with if(right(alltrim(tmpvet02[22]),1)='-',xw(tmpvet02[22]),xww(tmpvet02[22]))
      replace EntraF       with if(right(alltrim(tmpvet02[23]),1)='-',xw(tmpvet02[23]),xww(tmpvet02[23]))
      replace SaidaF       with if(right(alltrim(tmpvet02[24]),1)='-',xw(tmpvet02[24]),xww(tmpvet02[24]))
      replace SaldoF       with if(right(alltrim(tmpvet02[25]),1)='-',xw(tmpvet02[25]),xww(tmpvet02[25]))
      replace sdAntGra     with if(right(alltrim(tmpvet02[26]),1)='-',xw(tmpvet02[26]),xww(tmpvet02[26]))
      replace EntradG      with if(right(alltrim(tmpvet02[27]),1)='-',xw(tmpvet02[27]),xww(tmpvet02[27]))
      replace SaidaG       with if(right(alltrim(tmpvet02[28]),1)='-',xw(tmpvet02[28]),xww(tmpvet02[28]))
      replace SaldoG       with if(right(alltrim(tmpvet02[29]),1)='-',xw(tmpvet02[29]),xww(tmpvet02[29]))
      exit
   Enddo
   if !gravandoTotais
      loop
   else 
      exit   
   endif   
enddo
tmpVet03 = mySplit(buffer+';')
select &tTemp
Adireg(0)
replace tSdAntD   with if(right(alltrim(tmpvet03[1]),1)='-',xw(tmpvet03[1]),xww(tmpvet03[1]))  
replace tEntraD   with if(right(alltrim(tmpvet03[2]),1)='-',xw(tmpvet03[2]),xww(tmpvet03[2]))  
replace tSaidaD   with if(right(alltrim(tmpvet03[3]),1)='-',xw(tmpvet03[3]),xww(tmpvet03[3])) 
replace tSaldoD   with if(right(alltrim(tmpvet03[4]),1)='-',xw(tmpvet03[4]),xww(tmpvet03[4])) 
replace tMediaD   with if(right(alltrim(tmpvet03[5]),1)='-',xw(tmpvet03[5]),xww(tmpvet03[5]))    

replace tsAntA32  with if(right(alltrim(tmpvet03[6]),1)='-',xw(tmpvet03[6]),xww(tmpvet03[6]))  
replace tEntraA   with if(right(alltrim(tmpvet03[7]),1)='-',xw(tmpvet03[7]),xww(tmpvet03[7]))  
replace tSaidaA   with if(right(alltrim(tmpvet03[8]),1)='-',xw(tmpvet03[8]),xww(tmpvet03[8]))  
replace tSaldoA   with if(right(alltrim(tmpvet03[9]),1)='-',xw(tmpvet03[9]),xww(tmpvet03[9]))
  
replace tSAntMt   with if(right(alltrim(tmpvet03[10]),1)='-',xw(tmpvet03[10]),xww(tmpvet03[10]))   
replace tEntraM   with if(right(alltrim(tmpvet03[11]),1)='-',xw(tmpvet03[11]),xww(tmpvet03[11]))   
replace tSaidaM   with if(right(alltrim(tmpvet03[12]),1)='-',xw(tmpvet03[12]),xww(tmpvet03[12]))   
replace tSaldoM   with if(right(alltrim(tmpvet03[13]),1)='-',xw(tmpvet03[13]),xww(tmpvet03[13]))  

replace tSAntDif  with if(right(alltrim(tmpvet03[14]),1)='-',xw(tmpvet03[14]),xww(tmpvet03[14]))
replace tEntraDf  with if(right(alltrim(tmpvet03[15]),1)='-',xw(tmpvet03[15]),xww(tmpvet03[15]))
replace tSaidaDf  with if(right(alltrim(tmpvet03[16]),1)='-',xw(tmpvet03[16]),xww(tmpvet03[16]))
replace tSaldoDf  with if(right(alltrim(tmpvet03[17]),1)='-',xw(tmpvet03[17]),xww(tmpvet03[17]))

replace tSAntHdr  with if(right(alltrim(tmpvet03[18]),1)='-',xw(tmpvet03[18]),xww(tmpvet03[18]))
replace tEntraHi  with if(right(alltrim(tmpvet03[19]),1)='-',xw(tmpvet03[19]),xww(tmpvet03[19]))
replace tSaidaHi  with if(right(alltrim(tmpvet03[20]),1)='-',xw(tmpvet03[20]),xww(tmpvet03[20]))
replace tSaldoHi  with if(right(alltrim(tmpvet03[21]),1)='-',xw(tmpvet03[21]),xww(tmpvet03[21]))

replace tSAntFre  with if(right(alltrim(tmpvet03[22]),1)='-',xw(tmpvet03[22]),xww(tmpvet03[22]))
replace tEntraF   with if(right(alltrim(tmpvet03[23]),1)='-',xw(tmpvet03[23]),xww(tmpvet03[23]))
replace tSaidaF   with if(right(alltrim(tmpvet03[24]),1)='-',xw(tmpvet03[24]),xww(tmpvet03[24])) 
replace tSaldoF   with if(right(alltrim(tmpvet03[25]),1)='-',xw(tmpvet03[25]),xww(tmpvet03[25]))

replace tSAntGra with if(right(alltrim(tmpvet03[26]),1)='-',xw(tmpvet03[26]),xww(tmpvet03[26])) 
replace tEntradG  with if(right(alltrim(tmpvet03[27]),1)='-',xw(tmpvet03[27]),xww(tmpvet03[27])) 
replace tSaidaG   with if(right(alltrim(tmpvet03[28]),1)='-',xw(tmpvet03[28]),xww(tmpvet03[28])) 
replace tSaldoG   with if(right(alltrim(tmpvet03[29]),1)='-',xw(tmpvet03[29]),xww(tmpvet03[29])) 
unlock
commit
Programa  = Procname()  
Opcao     = 'F O L H A  M E N S A L  D E  C O M B U S T I V E L  E  L U B R I F I C A N T E S:'
clin=61
cpag=0
qSetor = space(3)
if !premi(.t.)
   return
endif
?? dprint("DOZE")
?? dprint("CONDON")
select &Tmp
go top
altd()
//?? CHR(27)+"s18H"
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
      @ 01,122  say empresa
      @ 01,290 say 'Pag:'
      @ 01,294 say cpag pict '999'
      @ 02,00  say Programa
      @ 02,102 say Opcao
      @ 02,190 say left(mesAno,2)+'/'+right(mesano,4)
      @ 02,290 say 'Emissao:'
      @ 02,299 say date()
      @ 03,00  say 'ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿'
      @ 04,00  say '³                  O L E O  D I E S E L            ³         A R L A  32                        ³       O L E O   M O T O R                  ³       O L E O   D I F E R E C I A L        ³      O L E O  H I D R A U L I C O          ³       O L E O  F R E I O                 ³         O L E O  G R A X A                ³'  
      @ 05,00  say '³SALDO .ANT.   ENTRADA     SAIDA     SALDO    MEDIA³SALDO ANT.    ENTRADA      SAIDA       SALDO³SALDO ANT.    ENTRADA      SAIDA       SALDO³SALDO ANT.    ENTRADA      SAIDA       SALDO³SALDO ANT.    ENTRADA       SAIDA      SALDO³SALDO  ANT.    ENTRADA     SAIDA     SALDO³SALDO ANT.    ENTRADA     SAIDA       SALDO³'                                        
      @ 06,00  say 'ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´'
      @ 07,00  say '³'
      @ 07,01  Say 'Setor: ' +oSetor+' '+ descricao
      @ 07,51  say '³'
      @ 07,96  say '³'
      @ 07,141 say '³'
      @ 07,186 say '³'
      @ 07,231 say '³'
      @ 07,274 say '³'
      @ 07,318 say '³'
      clin=08
   else
      @ clin,00 say '³'
      @ clin,01  Say 'Setor: ' +oSetor+' '+ descricao
      @ clin,51  say '³'
      @ clin,96  say '³'
      @ clin,141 say '³'
      @ clin,186 say '³'
      @ clin,231 say '³'
      @ clin,274 say '³'
      @ clin,318 say '³'
      clin++
   endif
   select &tmp01
   ordem(2)
   seek oSetor
   do while osetor = setor .and. !eof()
      @ clin,00 say '³'
      @ clin,01 say sdAntDie pict '@R 999,999.99'
      @ clin,12 say EntraD   pict '@R 999,999.99'
      @ clin,23 say SaidaD   pict '@R 999,999.99'
      @ clin,34 say saldoD   pict '@R 999,999.99'
      @ clin,46 say mediaD   pict '99.99' 
      @ clin,51 say '³' 

      @ clin,52 say sdAntA32 pict '@R 999,999.99'
      @ clin,64 say EntraA   pict '@R 99,999.99'
      @ clin,75 say SaidaA   pict '@R 99,999.99'
      @ clin,86 SAY SaldoA   pict '@R 999,999.99'
      @ clin,96  say '³'

      @ clin,97  say sdAntMtr pict '@R 999,999.99'
      @ clin,109 say EntraM   pict '@R 99,999.99'
      @ clin,120 say SaidaM   pict '@R 99,999.99'
      @ clin,131 say SaldoM   pict '@R 999,999.99'
      @ clin,141 say '³'
            
      @ clin,142 say sdAntDif pict '@R 999,999.99'
      @ clin,154 say EntraDf pict '@R 99,999.99'
      @ clin,165 say SaidaDf pict '@R 99,999.99'
      @ clin,176 say SaldoDf pict '@R 999,999.99'
      @ clin,186 say '³'
            
      @ clin,187 say sdAntHdr  pict '@R 999,999.99'
      @ clin,199 say EntraHi  pict '@R 99,999.99'
      @ clin,210 say SaidaHi  pict '@R 99,999.99'
      @ clin,221 say SaldoHi  pict '@R 999,999.99'
      @ clin,231 say '³'

      @ clin,232 say sdAntFre pict '@R 999,999.99'
      @ clin,243 say EntraF   pict '@R 99,999.99'
      @ clin,253 say SaidaF   pict '@R 99,999.99'
      @ clin,263 say SaldoF   pict '@R 999,999.99'
      @ clin,274 say '³'
                  
      @ clin,275 say sdAntGra pict '@R 999,999.99'
      @ clin,286 say EntradG  pict '@R 99,999.99'
      @ clin,296 Say SaidaG   pict '@R 99,999.99'
      @ clin,307 Say SaldoG   pict '@R 999,999.99'
      @ clin,318 say '³'
      clin++
      skip  
   enddo
   @ clin,00  Say 'ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´'
   clin++      
   select &Tmp
   skip
enddo   
select &tTemp
@ clin,00   say '³'
@ clin,01   say tSdAntD  pict '@R 999,999.99'
@ clin,12   say tEntraD  pict '@R 999,999.99'
@ clin,23   say tSaidaD  pict '@R 999,999.99'
@ clin,34   say tSaldoD  pict '@R 999,999.99'
@ clin,46   say tMediaD  pict '99.99' 
@ clin,51   say '³'

@ clin,52   say tsAntA32 pict '@R 999,999.99'
@ clin,64   say tEntraA  pict '@R 999,999.99'
@ clin,75   say tSaidaA  pict '@R 999,999.99'
@ clin,86   say tSaldoA  pict '@R 999,999.99'
@ clin,96   say '³'

@ clin,97   say tSAntMt  pict '@R 99,999.99'
@ clin,109  say tEntraM  pict '@R 99,999.99'
@ clin,120  say tSaidaM  pict '@R 99,999.99'
@ clin,131  say tSaldoM  pict '@R 999,999.99'
@ clin,141  say '³'

@ clin,142  say tSAntDif  pict '@R 999,999.99'
@ clin,154  say tEntraDf  pict '@R 99,999.99'
@ clin,165  say tSaidaDf  pict '@R 99,999.99'
@ clin,176  say tSaldoDf  pict '@R 999,999.99'
@ clin,186  say '³'

@ clin,187  say tSAntHdr  pict '@R 999,999.99'
@ clin,199  say tEntraHi  pict '@R 99,999.99'
@ clin,210  say tSaidaHi  pict '@R 99,999.99'
@ clin,221  say tSaldoHi  pict '@R 999,999.99'
@ clin,231  say '³'

@ clin,232  say tSAntFre  pict '@R 999,999.99'
@ clin,243  say tEntraF   pict '@R 99,999.99'
@ clin,253  say tSaidaF   pict '@R 99,999.99'
@ clin,264  say tSaldoF   pict '@R 999,999.99'
@ clin,274  say '³'

@ clin,275  say tSAntGra  pict '@R 999,999.99'
@ clin,286  say tEntradG  pict '@R 99,999.99'
@ clin,296  say tSaidaG   pict '@R 99,999.99'
@ clin,308  say tSaldoG   pict '@R 999,999.99'
@ clin,318  say '³'
@ clin,00 say 'ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ' 
  
select &Tmp
eject  
?? Dprint('CONDOFF')
?? Dprint('DEZ')
premi(.F.,,"P")
Fclose(Fd)
select &Tmp
use
Close Data
Return 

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




******************               // Versao 04/2015!
Function Premi              && .T. Ativa  Ou  .F. Desliga
   ******************               && Usa duas constantes definidas em cada
   Parame Dflag,Dcor,Dorien,DLineHeight     && programa Seqdestino e Pathdire
   Local Getlist:={}
   Private Tl,CorAnt:=Setcolor(),CurAnt, _Seg1
   Private VarLocaliza:=Space(40), vPrinter, sPrinter, __FMATRICIAL, __FWINPRINT, __vPrintMode
   
   Public Dnome, Ddestino, _OpInEnd, _OpcPremi := 0, _OpcForma := 0, tmpTela, SelPrinter, __Pconta:=0, _Telatoda
   
   dFlag := if( dFlag == nil , .t. , dFlag )
   
   If Dflag
      _Telatoda := Savescreen(0,0,24,79)
   Endif
   /////////////////////////////////////////////////////////////////////////////////////////
   // _OpInEnd = Variavel que contera a opcao que foi selecionada para no fechamento
   //            visualizar ou imprimir com winprint
   // 1 = Visualizar
   // 2 = WinPrint
   /////////////////////////////////////////////////////////////////////////////////////////
   
   ////////////////////////
   // formas de impressao 
   ////////////////////////
   __FMATRICIAL := 1
   __FWINPRINT  := 2
   __vPrintMode := {"Matricial","WinPrint"}
   ////////////////////////
   
   __Screenpsico(00,00,24,79,"0/8")
   
   If Type('Dnome') # 'C'
      Dnome := ''
   Endif
   Dorien := If(Dorien=Nil,'R',Upper(Dorien))
   Dflag  := If(Dflag=Nil,.T.,Dflag)
   Dcor   := If(Dcor=Nil,"15/1,1/15",Dcor)
   DLineHeight = If(DLineHeight=Nil,0,DLineHeight)
   CurAnt := Setcursor()
   Setcursor(.F.)
   *-*
   _Hcor := "3/7"
   _Tcor := "15/3"
   _Seg1 := .T.
   __RestTela := .T.
   Do While .T.
      If Dflag
         _OpInEnd = 0
         Tmptela = Savescreen(0,0,24,79)
         *-*
         Set Colo To 7/7
         @ 04,10 Clear To 21,68
         For Ii=4 To 21
             @ Ii,10 Say 'Û' Color _Hcor
             @ Ii,68 Say 'Û' Color _Hcor
         Next
         @ 04,11 Say Repl('Û',57) Color _Hcor
         @ 21,11 Say Repl('Û',57) Color _Hcor
         *-*
         @ 04,11 Say 'þ CAIXA DE IMPRESSAO'  Color _Tcor
         *-*
         __Segue := .F.
         Do While .T.
            @ 21,55 Say '[Esc] Cancela'  Color _Tcor
            Set Colo To 7/7
            Print_Box(05,11,09,67,.T.,.T.,'Destino')
            Print_Box(10,11,15,67,.T.,.F.,'Impressoras')
            Print_Box(16,11,20,67,.T.,.F.,'')
            Set Colo To 8/7
            *-*
            _OpcPremi := Menu3DPsico(06,12,{"  Impressora  ","  Visualizar  ","   Arquivo   "},,,,4,11)
            *-*
            If _OpcPremi = 0
               Exit
            Endif
            Print_Box(05,11,09,67,.F.,.F.,'Destino')
            @ 21,55 Say '  [Esc] Volta'  Color _Tcor
            Do Case
               Case _OpcPremi = 1
                    ////////////////////////////////////
                    // Pegando A Lista De Impressoras //
                    ////////////////////////////////////
                    vPrinter := GetSetPrts()
                    If Len(vPrinter) <= 0
                       Alert("Nenhuma impressora instalada.",{"Voltar"},"15/8")
                       Loop
                    Endif
                    *-*
                    ////////////////////////
                    // Escolhe Impressora //
                    ////////////////////////
                    Print_Box(10,11,15,67,.F.,.T.,'Impressoras')
                    Set Color to 8/7,15/9
                    sPrinter := achoice(11, 12, 14, 66, vPrinter,,'__UtListPrint')
                    _Row := Row()
                    Print_Box(10,11,15,67,.F.,.F.,'Impressoras')
                    If sPrinter = 0
                       Loop
                    Endif
                    @ _Row,12 Say Space(55) Color '9/9'
                    @ _Row,12 Say vPrinter[sPrinter] Color '15/9'
                    GetSetPrts(vPrinter[sPrinter])
   
                    ////////////////////////////////////
                    // escolhe o padrao de impressao  //
                    ////////////////////////////////////
                    Print_Box(16,11,20,67,.F.,.T.,'Padrao')
                    _OpcForma := Menu3DPsico(17,12,__vPrintMode,,,,4,11)
                    *-*
                    Print_Box(16,11,20,67,.F.,.F.,'Padrao')
                    If Lastkey() = 27 .Or. _OpcForma = 0
                       Loop
                    Endif
                    GetSetPrts( if(_OpcForma == __FMATRICIAL , 'M' , 'W' ) , 1 )
   
               Case _OpcPremi = 3
                    /////////////////////////////////
                    // Digitando O Nome Do Arquivo //
                    /////////////////////////////////
                    Print_Box(16,11,20,67,.T.,.T.,'Nome do Arquivo')
                    Menu3DPsico(17,12,{Space(49)},,,.F.,4,11)
                    dDestino = Space(49)
                    __Segue2 := .F.
                    Do While .T.
                       @ 18,14 Get dDestino pict '@!K' Valid !Empty(dDestino) Color "8/15,8/15"
                       Read
                       If Lastkey() = 27
                          Exit
                       Endif
                       __TempArq = Alltrim(dDestino)+'.ok'
                       __Arq = Fcreate(__TempArq)
                       If Ferror()#0
                          Alert('Nao ‚ possivel criar o arquivo.',{'Voltar'},"15/8")
                          Loop
                       Endif
                       Fclose(__Arq)
                       DeleteFile(__TempArq)
                       __Segue2 := .T.
                       Exit
                    Enddo
                    If !__Segue2
                       Loop
                    Endif
               Case _OpcPremi = 2
                    /////////////////////////////////////////
                    // Se Escolher Visualizar Passa Direto //
                    /////////////////////////////////////////
            Endcase
            __Segue := .T.
            Exit
         Enddo
         RestScreen( 0, 0, 24, 79, tmpTela )
         If !__Segue
            _Seg1 := .F.
            Exit
         Endif
         *-*-*
         tmpTela=Savescreen(0,0,24,79)
         __MsgPremissao('Aguarde emissao...  ')
         *-*-*
         //altd()
         Do Case
            Case _OpcPremi = 1  // Se tiver escolhido impressora
                 *-*
                 If _OpcForma = __FMATRICIAL // Se tiver escolhido Matricial
                    Dnome := 'EPSON'
                    *-*-*
                    Set Device To Print
                    Set Print On
                    Set Print To ( vPrinter[sPrinter] )   // setando a impressora selecionada na lista
                    ?? Chr(27)+Chr(115)+Chr(48)      && Acelera Impr.
                 Else   // Se tiver escolhido WinPrint
                    Public _ImpNaTela := .T.
                    Ddestino='A'+Alltrim(str(seconds(),10,2))
                    _OpInEnd = 2   // definindo que fechamento da funcao e pra imprimir com winprint
                    SelPrinter = vPrinter[sPrinter]   // Definindo a impressora pra passar para a funcao de impressao
                    *-*-*
                    Set Device To Print
                    Set Print On
                    Set Print To &Ddestino
                 Endif
                 *-*-*
            Case _OpcPremi = 2  // Se tiver escolhido visualizar
                 Public _ImpNaTela := .T.
                 Ddestino='A'+Alltrim(str(seconds(),10,2))
                 _OpInEnd = 1   // definindo que fechamento da funcao e pra visualizar
                 *-*-*
                 Set Device To Print
                 Set Print On
                 Set Print To &Ddestino
                 *-*-*
            Case _OpcPremi = 3 // Se tiver escolhido arquivo
                 Ddestino=Alltrim(Ddestino)
                 If Type('PATHDIRE')#'U'   // Variavel publica que se exisir com um caminho os arquivos serao gerados neste caminho
                    Ddestino = Alltrim(PATHDIRE)+Ddestino
                 Endif
                 Dnome:='NENHUM' // Ao gerar arquivo agora sera sempre sem formatacao
                 *-*-*
                 Set Device To Print
                 Set Print On
                 Set Print To &Ddestino
         Endcase
         __RestTela := .F.
         *-*-*
      Else
         *-*-*
         Set Print Off
         Set Device To Screen
         Set Print To
         *-*-*
         Restscreen(0,0,24,79,tmpTela)
         Do Case
            Case _OpInEnd = 1 .And. File(Ddestino) .And. ('.' $ Ddestino)   // Visualizacao do arquivo
                 tmpTela=Savescreen(0,0,24,79)
                 *-*-*
                 __MsgPremissao('Aguarde, preparando visualizacao...',15)
                 *-*-*
                 Vetcampos:={{"cam0","C",20,0},{"cam1","C",20,0},{"cam2","C",20,0},{"cam3","C",20,0},{"cam4","C",20,0},{"cam5","C",20,0},{"cam6","C",20,0},{"cam7","C",20,0},{"cam8","C",20,0},{"cam9","C",20,0},{"camA","C",20,0},{"camB","C",20,0},{"camC","C",20,0}}
                 Darquivo='D'+Alltrim(str(seconds(),10,2))
                 Dbcreate(Darquivo , Vetcampos , "DBFNTX")
                 Anter=Select()
                 Sele 0
                 Use &Darquivo Via "DBFNTX"
                 TotaldePaginas = 0
                 *-*-*
                 __ImpoArq(Ddestino)
                 *-*-*
                 Totreg=Reccount()
                 @ 24,00 Say Repl('Û',80) Color "7/7"
                 @ 24,00 say " [CTRL+L] Localiza ³ [CTRL+P] Imprime ³ [Esc] Sai ³ " color "0/7"
                 Go top
                 Otab := TBrowseDB(00,00,23,79)
                 Otab:Colsep := ""  // CHR(219)+" "
                 Otab:Headsep:= 'Ä' // CHR(205)+CHR(203)+CHR(205)
                 Otab:Colsep := ''  // CHR(032)+CHR(186)+CHR(032)
                 Otab:Footsep:= 'Ä' // CHR(205)+CHR(202)+CHR(205)
                 If Type("GlobalWhite")=="U"
                    Otab:ColorSpec:="15/0,0/7"
                 Else
                    Otab:ColorSpec:="0/15,15/8"
                 Endif
                 For I = 1 To Fcount()
                     Otab:Addcolumn(Tbcolumnnew("", Fieldwblock(Fieldname(i),Sele())))
                 Next
                 Do While .T.
                    Do While !OTab:Stabilize()
                    Enddo
                    Otab:ColorRect({Otab:Rowpos,1,Otab:Rowpos,Otab:Colcount},{2,2})
                    @ 23,00 say repl('Ä',80)
                    perc = int((((recno()-1))*100/(totreg-1))*80/100)
                    perc = if(perc>76,76,perc)
                    @ 23,perc say alltrim(str(int((recno()-1)*100/(totreg-1))))+'%'
                    @ 24,56 Say 'Linha: '+Alltrim(Str(Recno()))+'/'+Alltrim(Str(Totreg))+Space(10) Color "0/7"
                    NKey := Inkey(0)
   
                    // Parte que verifica se a Tecla Pressionada naum foi definida num SetKey()
                    If !( ( __Block := Setkey( Nkey ) ) == NIL )
                       Eval(__Block)
                       Otab:RefreshCurrent()
                       Loop
                    Endif
                    // Termina Aqui
   
                    If nKey == K_UP             ; oTab:UP()
                    Elseif nKey == K_DOWN       ; oTab:DOWN()
                    Elseif nKey == K_LEFT       ; oTab:PANLEFT()
                    Elseif nKey == K_CTRL_LEFT  ; oTab:PANLEFT()
                    Elseif nKey == K_RIGHT      ; oTab:PANRIGHT()
                    Elseif nKey == K_CTRL_RIGHT ; oTab:PANRIGHT()
                    Elseif nKey == K_PGUP       ; oTab:PAGEUP()
                    Elseif nKey == K_CTRL_PGUP  ; oTab:GOTOP()
                    Elseif nKey == K_PGDN       ; oTab:PAGEDOWN()
                    Elseif nKey == K_CTRL_PGDN  ; oTab:GOBOTTOM()
                    Elseif nKey == K_CTRL_HOME  ; oTab:PANHOME()
                    Elseif nKey == K_CTRL_END   ; oTab:PANEND()
                    Elseif nKey == K_CTRL_P     ; _ImpNaTela:=.f.;__ImpArq(Ddestino)
                    ElseIf nKey == K_CTRL_L     ; _Localiza();Otab:Panhome();Otab:Refreshall()
                    Elseif nKey == K_ESC        ; EXIT
                    Else
                       Otab:Panhome()
                       Otab:Refreshall()
                    Endif
                    Otab:RefreshCurrent()
                 Enddo
                 Use
                 Select(Anter)
                 FileDelete(Darquivo)
                 FileDelete(Ddestino)
                 Setcolor(CorAnt)
                 Restscreen(0,0,24,79,tmpTela)
                 Release Ddestino
                 Release _ImpnaTela
   
            Case _OpInEnd = 2   // Impressao com winprint
                 Private PAGI
                 __ImpArqWin(Ddestino , SelPrinter)
                 FileDelete(Ddestino)
                 Release _ImpnaTela
         Endcase
         Ddestino:=''
      Endif
      Exit
   Enddo
   If __RestTela
      Restscreen(0,0,24,79,_Telatoda)
   Endif   
   Setcursor(CurAnt)
   Setcolor(CorAnt)
   Retur _Seg1
   

***********
Func Dprint
   ***********
   Parame Dcomando,Dexecutar
   If Pcount() < 1
      Retur ''
   Endif
   if Type("Dexecutar")=="U"
      Dexecutar=.f.
   endif
   If Type('_ImpNaTela') == 'U'
      _ImpNaTela = .f.
   Endif
   *if type("Ddestino")#"U" .And. !_ImpNaTela
   *   if !empty(Ddestino) .And. !Dexecutar
   *      Retur ''
   *   endif
   *Endif
   If Type("Dnome")#"U" .And. Dnome='NENHUM'
      Retur ''
   Endif
   If Type('Dnome') == 'U'
      Dnome='EPSON'
   Endif
   If Valtype(Dnome) # "C"
      Dnome = "EPSON"
   Endif
   Dnome    = Upper(Dnome)
   DComando = Upper(Alltrim(Dcomando))
   Do Case
      Case Dcomando = 'BS'                        && BACKSPACE
           Return(CHR(8))
      Case Dcomando = 'SUBON'                     && SUBLINHA ON
           If _ImpNatela
              Return('#>1')
           Else
              Return(CHR(27)+CHR(45)+'1')
           Endif
      Case Dcomando = 'SUBOFF'                    && SUBLINHA OFF
           If _ImpNatela
              Return('#<1')
           Else
              Return(CHR(27)+CHR(45)+'0')
           Endif
      Case Dcomando = 'ITAON'                     && ITALICO ON
           If _ImpNatela
              Return('#>2')
           Else
              Return(CHR(27)+CHR(52))
           Endif
      Case Dcomando = 'ITAOFF'                    && ITALICO OFF
           If _ImpNatela
              Return('#<2')
           Else
              Return(Chr(27)+Chr(53))
           Endif
      Case Dcomando = 'RESET'                     && RESET
           Return(CHR(27)+CHR(64))
      Case Dcomando = 'NEGON'                     && NEGRITO ON
           If _ImpNatela
              Return('#>3')
           Else
              Do Case
                 Case Dnome = 'HP'
                      Return(Chr(27)+"(s3B")
                 Othe
                      Return(CHR(27)+CHR(71))
              Endcase
           Endif
      Case Dcomando = 'NEGOFF'                    && NEGRITO OFF
           If _ImpNatela
              Return('#<3')
           Else
              Do Case
                 Case Dnome = 'HP'
                      Return(Chr(27)+"(s0B")
                 Othe
                      Return(Chr(27)+CHR(72))
              Endcase
           Endif
      Case Dcomando = 'EXON'                      && EXPANDIDO ON
           If _ImpNatela
              Return('#>4')
           Else
              Do Case
                 Case Dnome = 'HP'
                      Return(CHR(27)+"(s5H")
                 Othe
                      Return(CHR(27)+CHR(87)+'1')
              Endcase
           Endif
      Case Dcomando = 'EXOFF'                     && EXPANDIDO OFF
           If _ImpNatela
              Return('#<4')
           Else
              Do Case
                 Case Dnome = 'HP'
                      Return(CHR(27)+"(s10H")
                 Othe
                      Return(CHR(27)+CHR(87)+'0')
              Endcase
           Endif
      Case Dcomando = 'ENFON'                     && ENFATIZADO ON
           If _ImpNatela
              Return('#>5')
           Else
              Do Case
                 Case Dnome = 'HP'
                      Return(CHR(27)+"(s3B")
                 Othe
                      Return(CHR(27)+CHR(69))
              Endcase
           Endif
      Case Dcomando = 'ENFOFF'                    && ENFATIZADO OFF
           If _ImpNatela
              Return('#<5')
           Else
              Do Case
                 Case Dnome = 'HP'
                      Return(Chr(27)+"(s0B")
                 Othe
                      Return(Chr(27)+Chr(70))
              Endcase
           Endif
        
      Case Dcomando == 'DOZE'  
         //altd()                    && DOZE CPI
           If _ImpNatela
              Return('#>6')
           Else
              Do Case
                
                 Case Dnome = 'HP'
                      Retur(CHR(27)+"(s18H")
                 Othe
                      Retur(CHR(27)+CHR(77))
              Endcase
           Endif
      Case Dcomando == 'DEZ'                       && DEZ CPI
           If _ImpNatela
              Return('#<6')
           Else
              Do Case
                 Case Dnome = 'HP'
                      Return(CHR(27)+"(s10H")
                 Othe
                      Return(CHR(27)+CHR(80))
              Endcase
           Endif
      Case Dcomando = 'CARTAON'                   && CARTA ON
           If _ImpNatela
              Return('#>7')
           Else
              Return(CHR(27)+CHR(120)+'1')
           Endif
      Case Dcomando = 'CARTAOFF'                  && CARTA OFF
           If _ImpNatela
              Return('#<7')
           Else
              Return(CHR(27)+CHR(120)+'0')
           Endif
      Case Dcomando = 'CONDON'                    && CONDENSADO ON
           If _ImpNatela
              Return('#>8')
           Else
              Do Case
                 Case Dnome = 'HP'
                      Return(CHR(27)+"(s17H")
                 Othe
                      Return(CHR(15))
              Endcase
           Endif
      Case Dcomando = 'CONDOFF'                   && CONDENSADO OFF
           If _ImpNatela
              Return('#<8')
           Else
              Do Case
                 Case Dnome = 'HP'
                      Return(CHR(27)+"(s10H")
                 Othe
                      Return(CHR(18))
              Endcase
           Endif
      Case Dcomando = '8LPPON'
           Return(chr(27)+"0")
      Case Dcomando = '8LPPOFF'
           Return(chr(27)+"2")
   Endcase
   Retur('')
   



   *******************    && Processa linha a linha do arquivo e joga p/
Func __ImpLinhasWin    && a impressora
   *******************
   Para TempVar
   Private TLug,Tlin,_Comando,VetF1,VetF2,Imp_PgInFIM
   Private Buffer,TempText,Posi1,Posi2,Posi,_xComando,_xImprimiu
   
   VetF1 := {"fntSub := .t.","fntIta := .t.","fntBold:=700","fntTama:=If(fntTama = 11,{2,-11},{2,-15})","fntBold:=700","fntTama:=13","Nil","fntTama:=If(fntTama = 11 , 18 , 21)"}
   VetF2 := {"fntSub := .f.","fntIta := .f.","fntBold:=0  ","fntTama:=11                             ","fntBold:=0  ","fntTama:=11","Nil","fntTama:=If(fntTama = 21 , 13 , 11)"}
   Imp_PgInFIM := If(PagI=Nil,.f.,.t.)
   _xImprimiu = .t.
   //altd()
   Do While At(Chr(13),TempVar)>0
      TLug = At(Chr(13),TempVar)
      TLin = Left(TempVar,If(Tlug>0,TLug-1,Len(TempVar)) )
      Buffer = Tlin
      If Imp_PgInFIM
           If !(PagAtu >= PagI .And. PagAtu <= PagF)
               If At(Chr(12),Tlin) > 0
                   PagAtu++
                   TempVar=Right(TempVar,Len(TempVar)-TLug)
                   Loop
               Endif
           Endif
      Endif
      Buffer = StrTran(Buffer,Chr(12), '') && Removendo o caracter do eject
   
      ///////////////////////////////////////////////////////////////////
      // Aqui eu imprimo a linha verificando se tem alteracao
      // na fonte
      ///////////////////////////////////////////////////////////////////
      _xImprimiu = .f.
   
      Do While Len(Buffer) > 0
         Do While Left(Buffer,2) == '#>' .Or. Left(Buffer,2) == '#<'
            _Comando = Left(Buffer,3)
            Buffer = Subs(Buffer,4,1000)
            If Subs(_Comando,2,1) = '>'
               _xComando = VetF1[Val(Right(_Comando,1))]
            Else
               _xComando = VetF2[Val(Right(_Comando,1))]
            Endif
            &_xComando
            If Imp_PgInFIM
               If PagAtu >= PagI .And. PagAtu <= PagF
                  oPrinter:SetFont('Courier New', , 28 , fntBold , fntSub , fntIta ,255)   //Celso 
               Endif
            Else
               oPrinter:SetFont('Courier New', , 28 , fntBold , fntSub , fntIta ,255)
            Endif
         Enddo
         Posi  := 0
         Posi1 := At('#>',Buffer)
         Posi2 := At('#<',Buffer)
         If Posi1 > 0 .And. Posi2 > 0
            Posi := If(Posi1 < Posi2 , Posi1 , Posi2) - 1
         Else
            Posi := If(Posi1 > 0 , Posi1 , Posi2 ) - 1
         Endif
         If Posi <= 0
            Posi := Len(Buffer)
         Endif
   
         TempText = Left(Buffer, Posi)
   
         Buffer := Subs(Buffer, Posi+1 , 1000)
   
         If _NovaPagina
            oPrinter:NewPage()
            oPrinter:NewLine()
            oPrinter:NewLine()
            _NovaPagina = .f.
         Endif
   
         If Len(TempText) > 0
            If Imp_PgInFIM
               If PagAtu >= PagI .And. PagAtu <= PagF
                  _xImprimiu = .t.
            //      oPrinter:TextOut( Alltrim(TempText) , .f.)   && Imprime o texto e passa para a proxima linha
                  oPrinter:TextOut( TempText, .f.)   && Imprime o texto e passa para a proxima linha
               Endif
            Else
               _xImprimiu = .t.
               oPrinter:TextOut( TempText , .f.)   && Imprime o texto e passa para a proxima linha
            Endif
         Endif
      Enddo
   
      If _xImprimiu .Or. Tlug = 1    && Tlug = 1 quando tiver saltando uma linha em branco
         If _NovaPagina
            oPrinter:NewPage()
            oPrinter:NewLine()
            oPrinter:NewLine()
            _NovaPagina = .f.
         Endif
         If _xImprimiu
            oPrinter:NewLine()
         ElseIf !ImpridaTela
            oPrinter:NewLine()
         Endif
      Endif
   
      If At(Chr(12),Tlin) > 0
         If Imp_PgInFIM
            If PagAtu >= PagI .And. PagAtu <= PagF
               _NovaPagina = .t.
            Endif
         ElseIf ImpridaTela
            _NovaPagina = .f.
         Else
            _NovaPagina = .t.
         Endif
         PagAtu++
      Endif
      TempVar=Right(TempVar,Len(TempVar)-TLug)
   Endd
   Return .t.
   
   ********************************
   Func __UtListPrint(Modo,Ele,Row)
   ********************************
   Do Case
      Case Modo = 3   // Teclas De Excessao
           Do Case
              Case Lastkey() = 27   // Esc
                   Retur 0
              Case Lastkey() = 13   // Enter
                   Retur 1
           Endcase
   Endcase
   Retur 2
   