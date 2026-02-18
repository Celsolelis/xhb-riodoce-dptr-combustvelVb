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
///////////////////////////////////////////////////////
Private Tempsdbf :='T'+alltrim(str(seconds(),10,2))
Private TmpVet4 :={}
Aadd(TmpVet4,{'setor      ','C',3,0}) 
Aadd(TmpVet4,{'tOleMot    ','N',12,2}) 
Aadd(TmpVet4,{'tOleGraxa  ','N',12,2}) 
Aadd(TmpVet4,{'qtdOleMot  ','N',6,0}) 
Aadd(TmpVet4,{'tTrocas    ','N',6,0}) 
DbCreate(TempsDbf,TmpVet4,"DBFCDX")
Commit
Private tTotos  :=Left(TempsDbf,Len(TempsDbf)-3)
Sele 0
If !Net_Use(TempsDbf,.t.,10, , , , ,"DBFCDX")
   Msg('Arquivo temporario nao disponivel.')
   Return
Endif
select &tTotos
index on setor  tag  tTodos01 To &tTotos
//////////////////////////////////////////////////////////////////////////////////////////////////////////////
///////////////////////////////////////////////////////
Private Tempsdbf :='D'+alltrim(str(seconds(),10,2))
Private TmpVet1 :={}
Aadd(TmpVet1,{'dia1       ','C',2,0}) 
Aadd(TmpVet1,{'dia2       ','C',2,0}) 
Aadd(TmpVet1,{'dia3       ','C',2,0}) 
Aadd(TmpVet1,{'dia4       ','C',2,0}) 
Aadd(TmpVet1,{'dia5       ','C',2,0}) 
Aadd(TmpVet1,{'dia6       ','C',2,0}) 
Aadd(TmpVet1,{'dia7       ','C',2,0}) 
Aadd(TmpVet1,{'dia8       ','C',2,0}) 
Aadd(TmpVet1,{'dia9       ','C',2,0}) 
Aadd(TmpVet1,{'dia10      ','C',2,0}) 
Aadd(TmpVet1,{'dia11      ','C',2,0}) 
Aadd(TmpVet1,{'dia12      ','C',2,0}) 
Aadd(TmpVet1,{'dia13      ','C',2,0}) 
Aadd(TmpVet1,{'dia14      ','C',2,0}) 
Aadd(TmpVet1,{'dia15      ','C',2,0}) 
Aadd(TmpVet1,{'dia16      ','C',2,0}) 
Aadd(TmpVet1,{'dia17      ','C',2,0}) 
Aadd(TmpVet1,{'dia18      ','C',2,0}) 
Aadd(TmpVet1,{'dia19      ','C',2,0}) 
Aadd(TmpVet1,{'dia20      ','C',2,0}) 
Aadd(TmpVet1,{'dia21      ','C',2,0}) 
Aadd(TmpVet1,{'dia22      ','C',2,0}) 
Aadd(TmpVet1,{'dia23      ','C',2,0}) 
Aadd(TmpVet1,{'dia24      ','C',2,0}) 
Aadd(TmpVet1,{'dia25      ','C',2,0}) 
Aadd(TmpVet1,{'dia26      ','C',2,0}) 
Aadd(TmpVet1,{'dia27      ','C',2,0}) 
Aadd(TmpVet1,{'dia28      ','C',2,0}) 
Aadd(TmpVet1,{'dia29      ','C',2,0}) 
Aadd(TmpVet1,{'dia30      ','C',2,0}) 
Aadd(TmpVet1,{'dia31      ','C',2,0}) 
DbCreate(TempsDbf,TmpVet1,"DBFCDX")
Commit
Private Temp  :=Left(TempsDbf,Len(TempsDbf)-3)
Sele 0
If !Net_Use(TempsDbf,.t.,10, , , , ,"DBFCDX")
   Msg('Arquivo temporario nao disponivel.')
   Return
Endif
select &Temp
index on dia1  tag  tempdias01 To &temp
//////////////////////////////////////////////////////////////////////////////////////////////////////////////
Private Tempsdbf :='S'+alltrim(str(seconds(),10,2))
Private TmpVet2 :={}
Aadd(TmpVet2,{'setor        ','C',3,0}) 
Aadd(TmpVet2,{'descricao    ','C',20,0})
Aadd(TmpVet2,{'mesano       ','C',6,0}) 
DbCreate(TempsDbf,TmpVet2,"DBFCDX")
Commit
Private Tmp  :=Left(TempsDbf,Len(TempsDbf)-3)
Sele 0
If !Net_Use(TempsDbf,.t.,10, , , , ,"DBFCDX")
   Msg('Arquivo temporario nao disponivel.')
   Return
Endif
select &Tmp
index on setor   tag set01 To &tmp
///////////////////////////////////////////////////////////////////////////////////////////////////////////////////
Private Tempsdbf :='V'+alltrim(str(seconds(),10,2))
Private TmpVet3 :={}
Aadd(TmpVet3,{'SETOR        ','C',3,0}) 
Aadd(TmpVet3,{'carro        ','C',6,0}) 
Aadd(TmpVet3,{'pLinha1      ','N',8,1}) 
Aadd(TmpVet3,{'pLinha2      ','N',8,1}) 
Aadd(TmpVet3,{'pLinha3      ','N',8,1}) 
Aadd(TmpVet3,{'pLinha4      ','N',8,1}) 
Aadd(TmpVet3,{'pLinha5      ','N',8,1}) 
Aadd(TmpVet3,{'pLinha6      ','N',8,1}) 
Aadd(TmpVet3,{'pLinha7      ','N',8,1}) 
Aadd(TmpVet3,{'pLinha8      ','N',8,1}) 
Aadd(TmpVet3,{'pLinha9      ','N',8,1}) 
Aadd(TmpVet3,{'pLinha10     ','N',8,1}) 
Aadd(TmpVet3,{'pLinha11     ','N',8,1}) 
Aadd(TmpVet3,{'pLinha12     ','N',8,1}) 
Aadd(TmpVet3,{'pLinha13     ','N',8,1}) 
Aadd(TmpVet3,{'pLinha14     ','N',8,1}) 
Aadd(TmpVet3,{'pLinha15     ','N',8,1}) 
Aadd(TmpVet3,{'pLinha16     ','N',8,1}) 
Aadd(TmpVet3,{'pLinha17     ','N',8,1}) 
Aadd(TmpVet3,{'plinha18     ','N',8,1}) 
Aadd(TmpVet3,{'plinha19     ','N',8,1}) 
Aadd(TmpVet3,{'pLinha20     ','N',8,1}) 
Aadd(TmpVet3,{'pLinha21     ','N',8,1}) 
Aadd(TmpVet3,{'pLinha22     ','N',8,1}) 
Aadd(TmpVet3,{'pLinha23     ','N',8,1}) 
Aadd(TmpVet3,{'pLinha24     ','N',8,1}) 
Aadd(TmpVet3,{'pLinha25     ','N',8,1}) 
Aadd(TmpVet3,{'pLinha26     ','N',8,1}) 
Aadd(TmpVet3,{'pLinha27     ','N',8,1}) 
Aadd(TmpVet3,{'pLinha28     ','N',8,1}) 
Aadd(TmpVet3,{'pLinha29     ','N',8,1}) 
Aadd(TmpVet3,{'pLinha30     ','N',8,1}) 
Aadd(TmpVet3,{'pLinha31     ','N',8,1}) 
Aadd(TmpVet3,{'pLinha32     ','N',8,1}) 
Aadd(TmpVet3,{'pLinha33     ','N',8,1}) 
Aadd(TmpVet3,{'sLinha1      ','N',8,1}) 
Aadd(TmpVet3,{'sLinha2      ','N',8,1}) 
Aadd(TmpVet3,{'sLinha3      ','N',8,1}) 
Aadd(TmpVet3,{'sLinha4      ','N',8,1}) 
Aadd(TmpVet3,{'sLinha5      ','N',8,1}) 
Aadd(TmpVet3,{'sLinha6      ','N',8,1}) 
Aadd(TmpVet3,{'sLinha7      ','N',8,1}) 
Aadd(TmpVet3,{'sLinha8      ','N',8,1}) 
Aadd(TmpVet3,{'sLinha9      ','N',8,1}) 
Aadd(TmpVet3,{'sLinha10     ','N',8,1}) 
Aadd(TmpVet3,{'sLinha11     ','N',8,1}) 
Aadd(TmpVet3,{'sLinha12     ','N',8,1}) 
Aadd(TmpVet3,{'sLinha13     ','N',8,1}) 
Aadd(TmpVet3,{'sLinha14     ','N',8,1}) 
Aadd(TmpVet3,{'sLinha15     ','N',8,1}) 
Aadd(TmpVet3,{'sLinha16     ','N',8,1}) 
Aadd(TmpVet3,{'sLinha17     ','N',8,1}) 
Aadd(TmpVet3,{'sLinha18     ','N',8,1}) 
Aadd(TmpVet3,{'sLinha19     ','N',8,1}) 
Aadd(TmpVet3,{'sLinha20     ','N',8,1}) 
Aadd(TmpVet3,{'sLinha21     ','N',8,1}) 
Aadd(TmpVet3,{'sLinha22     ','N',8,1}) 
Aadd(TmpVet3,{'sLinha23     ','N',8,1}) 
Aadd(TmpVet3,{'sLinha24     ','N',8,1}) 
Aadd(TmpVet3,{'sLinha25     ','N',8,1}) 
Aadd(TmpVet3,{'sLinha26     ','N',8,1}) 
Aadd(TmpVet3,{'sLinha27     ','N',8,1}) 
Aadd(TmpVet3,{'sLinha28     ','N',8,1}) 
Aadd(TmpVet3,{'sLinha29     ','N',8,1}) 
Aadd(TmpVet3,{'sLinha30     ','N',8,1}) 
Aadd(TmpVet3,{'sLinha31     ','N',8,1}) 
Aadd(TmpVet3,{'sLinha32     ','N',8,1}) 
Aadd(TmpVet3,{'media        ','N',8,1})
DbCreate(TempsDbf,TmpVet3,"DBFCDX")
Commit
Private movTemp  :=Left(TempsDbf,Len(TempsDbf)-3)
Sele 0
If !Net_Use(TempsDbf,.t.,10, , , , ,"DBFCDX")
   Msg('Arquivo temporario nao disponivel.')
   Return
Endif
select &movTemp
index on setor+carro  tag  movTemp01 To &movTemp
///////////////////////////////////////////////////////
altd()
Fd := Fopen('consumodiariolubrificantes.txt')
Buffer := ""
if fd < 1
   Alert("Arquivo Nao encontrado")
   return
endif
@ 23,05 Say 'Aguarde Inpor‡Æo de funcion rios...'
tmpVet1[1]:='@@@@'
@ 23,01 clear to 23,79
altd()
Do While .T.
   xRet = hb_freadline(fd , @buffer)
   If Empty(Buffer) .And. xRet = -1 .or. empty(tmpVet1[1])
      Exit
   Endif
   tmpVet1 = mySplit(buffer+';')
   if empty(tmpvet1[1])
      exit
   endif   
   select &temp
   seek alltrim(tmpVet1[1])
   if !found()
      Adireg(0)
   else
      reglock(0)
   endif    
   for gDia = 1 to len(tmpVet1)  
      if empt(tmpVet1[gDia])
         exit
      endif   
      d = "dia"+alltrim(str(gDia))
      xDias:=if(len(tmpvet1[gDia])>1,alltrim(tmpVet1[Gdia]),strzero(val(tmpvet1[Gdia]),2))
      replace &d  with xdias
   next 
   exit
enddo   
do while .t.   
   if empty(tmpVet1[1]) .or. xret = -1
      exit
   endif   
   Do While .T.
      xRet = hb_freadline(fd , @buffer)
      If Empty(Buffer) .And. xRet = -1 .or. empty(tmpVet2[1])
         Exit
      Endif
      tmpVet2 = mySplit(buffer+';')
      if empty(tmpvet2[1])
         exit
      endif   
      select &tmp
      seek alltrim(tmpVet2[1])
      if !found()
         Adireg(0)
      else
         reglock(0)
      endif    
      replace mesAno    with tmpvet2[1]
      replace setor     with tmpvet2[2]
      replace descricao with tmpvet2[3]
      tmpvetSetor:=TmpVet2[2]
      exit
   enddo   
   do while .t.   
      xRet = hb_freadline(fd , @buffer)
      If Empty(Buffer) .And. xRet = -1 
         Exit
      Endif
      tmpVet3 = mySplit(buffer+';')
      if len(tmpVet3)=32
         xRet = hb_freadline(fd , @buffer)
         tmpVet3 = mySplit(buffer+';')
      endif   
      if len(tmpvet3) = 3
         exit
      endif
      ///////////////////////////////Gravar Novo Setor
      do while .t. 
         if len(tmpvet3) = 4
            select &tmp
            seek alltrim(tmpVet3[2])
            if !found()
               Adireg(0)
            else
               reglock(0)
            endif    
            replace mesAno    with tmpvet3[1]
            replace setor     with tmpvet3[2]
            replace descricao with tmpvet3[3]
            tmpvetSetor:=TmpVet3[2]
            unlock
            xRet = hb_freadline(fd , @buffer)
            If Empty(Buffer) .And. xRet = -1 
               Exit
            endif
            tmpVet3 = mySplit(buffer+';')
         else 
            exit   
         Endif
      enddo            
      if len(tmpvet3) = 3
         exit
      endif
      ///////////////////////////////////////////////
      select &movTemp
      seek alltrim(tmpVet3[1])
      if !found()
         Adireg(0)
      else
         reglock(0)
      endif      
      replace setor with tmpvetSetor
      replace carro with tmpvet3[1]
      for pLinha = 2 to len(tmpVet3)  
         if empt(tmpVet3[pLInha])
            exit
         endif   
         v = "pLinha"+alltrim(str(pLInha))
         replace &v  with if(right(alltrim(tmpvet3[pLinha]),1)='-',xw(TmpVet3[pLinha]),xww(tmpVet3[pLinha]))
      next
      xRet = hb_freadline(fd , @buffer)
      tmpVet4 = mySplit(buffer+';')
      for sLinha = 1 to len(tmpVet4)  
         if empt(tmpVet4[sLInha])
            exit
         endif   
         v = "sLInha"+alltrim(str(sLinha))
         replace &v  with if(right(alltrim(tmpvet4[sLInha]),1)='-',xw(TmpVet4[sLInha]),xww(tmpVet4[sLinha]))
      next
      xRet = hb_freadline(fd , @buffer)
      tmpVet5 = mySplit(buffer+';')
      replace Media  with if(right(alltrim(tmpvet5[1]),1)='-',xw(TmpVet5[1]),xww(tmpVet5[1]))
   Enddo
   If Empty(Buffer) .And. xRet = -1 
      Exit
   Endif
   altd()
   select &tTotos
   seek tmpvet2[2]
   if !found()
      adireg(0)
   else 
      reglock(0)
   endif
   replace setor      with tmpvet2[2]
   replace tOleMot    with if(right(alltrim(tmpvet3[1]),1)='-',xw(TmpVet3[1]),xww(tmpVet3[1]))
   replace tOleGraxa  with if(right(alltrim(tmpvet3[2]),1)='-',xw(TmpVet3[2]),xww(tmpVet3[2]))
   xRet = hb_freadline(fd , @buffer)
   tmpVet6 = mySplit(buffer+';')
   replace qtdOleMot  with val(tmpVet6[1]) 
   replace tTrocas    with val(tmpVet6[2])
   unlock
   loop
enddo
commit
select &movTemp
index on setor+carro  tag indMov01 to &movTemp
go top
Programa  = Procname()  
Opcao     = 'CONTROLE DE CONSUMO DE LUBRIFICANTES:'
clin=61
cpag=0
qSetor = space(3)
if !premissao(.t.)
   return
endif
?? dprint("Doze")
?? dprint("Condon")
select &Tmp
go top
do while !eof()
   imprimeSetor = .f.
   oSetor = setor
   cabe02()
   @ clin,00 say '³'
   @ clin,02  say 'SETOR: ' +oSetor+' '+ &Tmp->descricao+space(195)+'³'
   clin++
   select &movTemp
   ordem(1)
   seek oSetor
   do while osetor = setor 
      cabe02()
      if imprimeSetor
         @ clin,00 say '³'
         @ clin,02  say 'SETOR: ' +oSetor+' '+ &Tmp->descricao+space(195)+'³'
         imprimeSetor = .f.
         clin++
      endif   
      @ clin,00 say '³'
      @ clin,02 say 'Carro Nr:'
      @ clin,12 say carro pict '999999'
      store 1 to coluna1,coluna2
      @ clin,228 say '³'
      clin++
      @ clin,00 say '³'
      for montaLinha1 = 2 to 32
         linha1 = "pLinha"+alltrim(str(montalinha1))
         @ clin,coluna1   say &linha1 pict '@E 99.9'  
         coluna1+=7
      next   
      linha1 = "pLinha"+alltrim(str(montalinha1))
      @ clin,coluna1+2   say &linha1 pict '@E 99.9'  
      @ clin,coluna1+10 say '³'
      clin++
      @ clin,00 say '³'
      for montaLinha2 = 1 to 31
         linha2 = "sLinha"+alltrim(str(montalinha2))
         @ clin,coluna2 say &linha2 pict '@E 99.9'
         coluna2+=7
     next
     linha2 = "sLinha"+alltrim(str(montalinha2))
     @ clin,coluna2+2 say &linha2 pict '@E 99.9'
     @ clin,coluna2+10 say '³'
     @ ++clin,00 say '³'
     @ clin,coluna2+2 say media pict '@E 99.9'
     @ clin,coluna2+10 say '³'
     clin++
     skip  
     if clin>=45
        imprimeSetor:=.t.
        @ clin,00 Say 'ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ'  
        clin++
     endif 
   enddo
   select &Tmp
   skip
enddo    
@ clin,00 Say 'ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ'  
select &tTotos
@ clin,160 say 'TOTAL OLEO MOTOR:        ====>'
@ clin,193 say tOleMot pict '@E 999,999.99'
@ ++CLIN,160 SAY 'TOTAL GRAXA:             ====>'
@ clin,193 say tOleGraxa pict '@E 999,999.99'
@ ++clin,160 SAY 'QTD TROCAS OLEO MOTOR:   ====>'
@ clin,193 say qtdOleMot pict '999999999'
@ ++clin,160 SAY 'TOTAL DE TROCAS:         ====>'
@ clin,193 say tTrocas pict '999999999'
eject  
?? Dprint('Condoff')+Dprint('Dez')
premissao(.F.,,"P")
Fclose(Fd)
select &Temp
use
Close Data
Return 

function cabe02
If clin >= 45
   cpag++
   If cpag # 1
      eject
   endif 
   select &Tmp  
   @ 01,00  say  'Prodata'
   @ 01,82  say empresa
   @ 01,175 say 'Pag:'
   @ 01,180 say cpag pict '999'
   @ 01,203 say '1¦ LInha = Oleo Motor'
   @ 02,00  say Programa
   @ 02,73  say Opcao
   @ 02,117 say left(mesAno,2)+'/'+right(mesano,4)
   @ 02,175 say 'Emissao:'
   @ 02,184 say date()
   @ 02,203 say '2¦ LInha = Graxa'
   
   coluna = 2
   select &Temp
   aLinha:=""
   for montaDia = 1 to 31
       d = "dia"+alltrim(str(montaDia))
       xDias:= if(len(tmpvet1[montaDia])>1,alltrim(tmpVet1[montaDia]),strzero(val(tmpvet1[montaDia]),2))
       aLinha+=xDias+space(5.977)  
   next
   @ 03,00  say 'ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿'
   @ 04,00  say '³  '+alinha+space(1)+' Total ³'                                                                                                                                                                                                                  
   @ 05,00  say 'ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´'
   clin=6
   select &movTemp
endif
return
   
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