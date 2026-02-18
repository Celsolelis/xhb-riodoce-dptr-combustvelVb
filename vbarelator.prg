////////////////////////////////////////////////////////////////////////////
#include "sqlrdd.ch"    && para trab. bd sql
#Include "Inkey.Ch"     && teclas
#Include "Ord.Ch"       && set_scope funcionar
#include "pgs.ch"       && abilita postgresql (usamos este)
#include "mysql.ch"     && abilita mySQL      (outro tipo de serv.)
#include "firebird.ch"  && abilita firebird   (outro tipo de serv.)
#include "wvtwin.ch"    && necessary to use pseudo-function RGB


Function main
/************/
Para Tamanho

LOCAL ScreenWidth := Wvw_GetScreenWidth(), ScreenHeight := Wvw_GetScreenHeight()
*-*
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
*-*
// Abertura De Servidor E Banco De Dados
If !Fnc_Serv(.f.)
   Clear
   Retur nil
Endif
*-*
Sr_SetBaseLang(2)                    && Para que as mensagens de erro do SQL sejam retornadas em portugues
Sr_ErrorOnGotoToInvalidRecord(.f.)   && Para qdo der um GO <Num> para um registro que naum existe naum exibir mensagem de erro
Sr_UseDeleteds(.f.)                  && Para qdo deletar um registro ele ser apagado definitivamente
*-*
@ 22,00 clear to 22,78 
@ 22,00 say space(78) color '0/7'
Do While .T.
   Diz('Mensagens',1)
   //Set Colo To 15/1
   //@ 03,52 Say Trim(snome)
   @ 04,00 Say Space(80) Color '15/15'
   Set Colo To 1/15,15/1  &&8
   @ 04,01 Prompt ' Gerar Relat¢rios '
   @ 04,32 Prompt ' Outras Op‡äes '
   Menu To Opl
   Tela00L = Savescreen(0,0,24,79)
   Do Case
      Case Opl = 0
           return
      Case Opl = 1
           Ppp1()
   Endcase
   Restscreen(0,0,24,79,Tela00L)
Enddo
Close All
Set Color To
Clear
Retur

****************
Func __MenuPsic
   ****************
   Para __Wvar,Wmenu,Wlini,Wcini,WTipBox,Wlinf,Wexib,__WcorLet,__wRolMenu, _wBar, _wCBar
   
   //  Funcao que substitui a MENU TO com mais recursos (he, he, he...)
   // __Wvar     =  A variavel que recebera o retorno da funcao,
   //               deve ser passada entre aspas
   // Wmenu      = Vetor com os campos a serem exibidos no formato:
   //              {{' Inclusao ',.t.},;
   //               {' Consulta ',.f.}}
   //              .t. para exibir  .f. nao exibir
   // Wlini      = Linha inicial para exibicao do menu
   // Wcini      = Coluna inicial para exibicao do menu
   // WtipBox    = Tipo do Box para o menu. Opcoes:
   //              1 = Box Simples sem Sombra
   //              2 = Box Duplo sem Sombra
   //              3 = Box Simples com Sombra
   //              4 = Box Duplo com Sombra
   // Wlinf      = Linha final do menu no caso de menu com rolagem
   // Wexib      = Tipo de exibicao do menu. Opcoes:
   //              0 = Exibe menu como e passado no vetor
   //              1 = Exibe menu com autonumeraÎ“Ã‡Ã­ao 1 ate 99
   //              2 = Exibe menu com autonumeraÎ“Ã‡Ã­ao 1 ate Z
   // __WcorLet  = Cor das letras em destaques para selecao.
   //              EX: "10,4" 10 p/ opcao selecionada 4 para nao selecionada
   // __wRolMenu = Se .t. o menu rola (qdo chega no ultimo item volta ao primeiro)
   // _wBar      = Se .t. exibe uma scrolbar na margem direita do menu;
   // _wCBar     = Cor da scrolbar;
   
   Private TempW,__PosiAchou,__Wquantos,__PosiIni,__Block
   Private PosiAtu:=1
   Private CorSel,CorNsel,__Wli,__Wci,__TempNada,PcorSel,PcorNsel
   Private CursoAnt:=SetCursor()
   Private CorAtu:=SetColor()
   Private TamMax := 0
   Private __VetAtl:={},__VetAux:={}
   Private WachouPosiAtu:=.f.
   
   If Type('WTipBox') == 'U' .Or. ValType(WTipBox) # 'N' .Or. WTipBox < 1 .Or. WtipBox > 4
      WTipBox = 1
   Endif
   If Type('Wlinf') == 'U'
      Wlinf = 0
   Endif
   __wRolMenu := If(__wRolMenu = Nil , .f. , __wRolMenu )
   If Type(__Wvar) == 'U'
      Public &__Wvar
   Else
      PosiAtu = &__Wvar
      Posiatu = If(PosiAtu=0, 1 , PosiAtu)
   Endif
   
   /////////////////////////////////////////////////////
   // Verifica se exite alguma opcao habilitada no menu,
   // caso nao exista retorna -1
   /////////////////////////////////////////////////////
   if ascan(Wmenu, {|tmpMenu| tmpMenu[2]= .t. }) = 0 .Or. Len( Wmenu ) <= 0
      &__Wvar := -1
      Return .t.
   endif
   ///////////////////////////////////////////////////////////////
   // Verifica se o parametro de exibcao da scrollbar foi passado
   // caso nao tenha sido atribui falso para a variavel.
   ///////////////////////////////////////////////////////////////
   if _wBar = NIL .OR. ValType(_wBar)#'L'
      _wBar = .f.
   endif
   
   If Type('Wexib') == 'U'
      Wexib = 0
   Endif
   
   __Wquantos = If(Wlinf>0,(Wlinf-Wlini)+1,200)
   Set Cursor Off
   CorNsel = Left(CorAtu,At(',',CorAtu)-1 )
   CorAtu=Subs(CorAtu,At(',',CorAtu)+1,100)
   CorSel = Left(CorAtu,At(',',CorAtu)-1 )
   If Type('__WCorLet') == 'U'
      PcorSel = CorSel
      PcorNsel = CorNsel
   Else
      PcorSel  = Left(__WcorLet,At(',',__WcorLet)-1)+'/'+Subs(CorSel,At('/',CorSel)+1,100)
      PcorNsel = Subs(__WcorLet,At(',',__WcorLet)+1,100)+'/'+Subs(CorNSel,At('/',CorNSel)+1,100)
   Endif
   
   Aeval(Wmenu, {|ItemVet,Posicao| If(ItemVet[2],Aadd(__VetAux,{ItemVet[1],Posicao}),.t.) })
   TamMax:=Len(__VetAux)
   
   If TamMax <= 0
      Return .t.
   Endif
   
   For TempW = 1 to Len(__VetAux)
       If PosiAtu = __VetAux[TempW,2]
          PosiAtu = TempW
          WachouPosiAtu = .t.
       Endif
       __PosiAchou = At('$',__VetAux[TempW,1])
       If __PosiAchou > 0
          Aadd(__VetAtl,Upper(Subs(__VetAux[TempW,1],__PosiAchou+1,1)))
       Else
          If Wexib = 1
             Aadd(__VetAtl,Alltrim(Str(TempW,2,0)))
          ElseIf Wexib = 2
             Aadd(__VetAtl,{'1','2','3','4','5','6','7','8','9','A','B','C','D','E','F','G','H','I','J','K','L','M','N','O','P','Q','R','S','T','U','V','W','X','Y','Z'}[TempW])
          Else
             Aadd(__VetAtl,'')
          Endif
       Endif
       If Wexib = 1
          __VetAux[TempW,1] = Repl(' ',3-Len(Alltrim(Str(TempW,2,0))))+Alltrim(Str(TempW,2,0))+'.'+__VetAux[TempW,1]
       ElseIf Wexib = 2
          __VetAux[TempW,1] = {' 1.',' 2.',' 3.',' 4.',' 5.',' 6.',' 7.',' 8.',' 9.',' A.',' B.',' C.',' D.',' E.',' F.',' G.',' H.',' I.',' J.',' K.',' L.',' M.',' N.',' O.',' P.',' Q.',' R.',' S.',' T.',' U.',' V.',' W.',' X.',' Y.',' Z.'}[TempW]+__VetAux[TempW,1]
       Endif
   Next
   If !WachouPosiAtu
      PosiAtu = 1
   Endif
   __PosiIni = 1
   If PosiAtu > __Wquantos .And. (PosiAtu - __PosiIni) >= __Wquantos
      __PosiIni = (PosiAtu - __Wquantos) + 1
   ElseIf PosiAtu < __PosiIni
      __PosiIni = PosiAtu
   Endif
   
   Do While .t.
      __Wli = Wlini
      __Wci = Wcini
      //clear
      //@ 03,54 to 09,58 
      //@ 04,55 Prompt ' 1 '
      //@ 05,55 Prompt ' 2 '
      //@ 06,55 Prompt ' 3 '
      //@ 07,55 Prompt ' 4 '
      //@ 08,55 Prompt ' 5 '
      //Menu To Opl
      //if opl = 1
      //   @ 04,71 say "esta funcioanando"
      ///inkey(0)
      //endif   
   
      DispBegin()
      Aeval(__VetAux, {|ItemVet,Posicao| __MosVet(ItemVet[1],Posicao,PosiAtu) }, __PosiIni, __wQuantos)
      DispBox(Wlini-1,Wcini-1,__Wli,(Wcini+Len(__VetAux[1,1]))-If(At('$',__VetAux[1,1])>0,1,0),If(WtipBox>2,WtipBox-2,WtipBox) )
      If WtipBox > 2
         Sombra2(Wlini-1,Wcini-1,__Wli,(Wcini+Len(__VetAux[1,1]))-If(At('$',__VetAux[1,1])>0,1,0))
      Endif
   
      // Exibe a scrollbar na margem direita do menu;
      if _wBar
         wcfin := (Wcini+Len(__VetAux[1,1]))-If(At('$',__VetAux[1,1])>0,1,0)
         __ScrollBarPsico(Wlini,__Wli-1,wcfin,PosiAtu,TamMax,_wCBar)
      endif
      DispEnd()
      Inkey(0)
   
      && Parte que verifica se a Tecla Pressionada naum foi definida num SetKey()
      If !( ( __Block := Setkey( Lastkey() ) ) == NIL )
         Eval(__Block)
         Loop
      Endif
      && Termina Aqui
   
      Do Case
         Case Lastkey() = 5 .Or. Lastkey() = 19 .Or. Lastkey() = 1004 
              PosiAtu--
              If PosiAtu < 1
                 PosiAtu = If(__wRolMenu , TamMax , 1 )
              Endif
            //__ScrollBarPsico(Wlini-1,__Wli,wcfin,PosiAtu,TamMax)
         Case Lastkey() = 4 .Or. Lastkey() = 24 .Or. Lastkey() = 1004 
              PosiAtu++
              If PosiAtu > TamMax
                 PosiAtu = If(__wRolMenu , 1 , TamMax )
              Endif
              //__ScrollBarPsico(Wlini-1,__Wli,wcfin,PosiAtu,TamMax)
         Case Lastkey() = 1
              PosiAtu = 1
         Case Lastkey() = 6
              PosiAtu = TamMax
              //__ScrollBarPsico(Wlini-1,__Wli,wcfin,PosiAtu,1)
         Case Lastkey() = 27
              PosiAtu = 0
              Exit
         Case Lastkey() = 13 .Or. Lastkey() = 18 .Or. Lastkey() = 3 .OR. lastkey() = 1002
              Exit
         Othe
              TempW = Upper(Chr(Lastkey()))
              __PosiAchou = Ascan(__VetAtl,TempW)
              If __PosiAchou > 0
                 PosiAtu = __PosiAchou
                 If PosiAtu > __Wquantos .And. (PosiAtu - __PosiIni) >= __Wquantos
                    __PosiIni = (PosiAtu - __Wquantos) + 1
                 ElseIf PosiAtu < __PosiIni
                    __PosiIni = PosiAtu
                 Endif
                 __Wli = Wlini
                 __Wci = Wcini
   
                 DispBegin()
                 Aeval(__VetAux, {|ItemVet,Posicao| __MosVet(ItemVet[1],Posicao,PosiAtu) }, __PosiIni, __wQuantos)
                 // Exibe a scrollbar na margem direita do menu;
                 if _wBar
                    __ScrollBarPsico(Wlini,__Wli-1,wcfin,PosiAtu,TamMax,_wCBar)
                 endif
                 DispEnd()
   
                 Exit
              Endif
      EndCase
      If PosiAtu > __Wquantos .And. (PosiAtu - __PosiIni) >= __Wquantos
         __PosiIni = (PosiAtu - __Wquantos) + 1
      ElseIf PosiAtu < __PosiIni
         __PosiIni = PosiAtu
      Endif
   Endd
   Setcursor(CursoAnt)
   &__Wvar = If(PosiAtu=0,0,__VetAux[PosiAtu,2])
   Return .t.
   
   
   *************************
   Function __ScrollBarPsico
   *************************
   Parame _wLinIni, _wLinFin, _wCol, _wPosiAtu, _wTotReg, _sColor
   
   ///////////////////////////////////////////////////////////////////////////
   // Exibe uma barra de rolagem na tela
   ///////////////////////////////////////////////////////////////////////////
   // Parametros:
   //
   // _wLinIni     (1) Linha inicial para exibicao
   // _wLinFin     (1) Linha Final para exibicao;
   // _wCol        (1) Colunha onde sera exibida a scrollbar;
   // _wPosiAtu    (1) Posicao do ponteiro para o calculo;
   // _wTotReg     (1) Quantidade total de registro para o calculo
   // _sColor      (0) Cor para exibicao no formato '15/1,1/15'
   //
   // Obs: (1) Parametro obrigatorio, (2) Parametro Opcional
   ///////////////////////////////////////////////////////////////////////////
   private _aColor:={}
   
   if _wTotReg <= (_wLinFin-_wLinIni+1)
      Return NIL
   endif
   
   // Pegando a cor para desenhar a scrollbar;
   _sColor := if(_sColor=NIL,SetColor(),_sColor)
   _aColor := __splitPsico(_sColor, ',')
   
   w_cora=setcolor()
   
   Wwl = _wLinIni+(_wPosiAtu*((_wLinFin-_wLinIni+1)/_wTotReg))
   @ _wLinIni,_wCol,_wLinFin,_wCol BOX REPL('±',9) Color If(Len(_aColor)>=1,_aColor[1],"7/0")
   Wwl = If(Wwl<_wLinIni,_wLinIni,IF(Wwl>_wLinFin,_wLinFin,Wwl))
   @ Wwl,_wCol SAY '±' Color If(Len(_aColor)= 2,_aColor[2],"15/15")
   @ 100,100 Say "" // Gambiarra para esconder o cursor;
   setcolor(w_cora)
   Return NIL
   
   
   *************
   Func __MosVet
   *************
   Para Wconteudo,Posicao,WposAtu
   Private __PosiAchou
   __PosiAchou = At('$',Wconteudo)
   @ __Wli++,__Wci Say Left(Wconteudo,__PosiAchou-1)+Subs(Wconteudo,__PosiAchou+1,100) Color If(Posicao=WposAtu,CorSel,CorNsel)
   If __PosiAchou > 0
      @ __Wli-1,__Wci+__PosiAchou-1 Say Subs(Wconteudo,__PosiAchou+1,1) Color If(Posicao=WposAtu,PCorSel,PCorNsel)
   Endif
   Return .t.
   
   
   ******************
   Func __ChoicePsico
   ******************
   Para _wLi,_wCi,_wLf,_wCf,_wVet,_wVet2,_wFun,_wPosI,_wVcor, _wBar, _wCBar
   //***********************************************************************
   // Funcao que substitui o ACHOICE com mais recursos (he, he, he...)
   // 01- (1) _wLi       = Linha Inicial para Exibicao                ,
   // 02- (1) _wCi       = Coluna Inicial para Exibicao
   // 03- (1) _wLf       = Linha Final para Exibicao
   // 04- (1) _wCi       = Coluna Inicial para Exibicao
   // 05- (1) _wVet      = Vetor com os campos a serem exibidos
   // 06- (0) _wVet2     = Vetor com os .t. ou .f. para saber se o campo pode
   //                    ser selecionado ou nao
   // 07- (0) _wFun      = Funcao de Controle da Funcao
   // 08- (0) _wPosi     = Posicao inicial de escolha
   // 09- (0) _wVcor     = Vetor com cor alternativa para exibicao, as posicoes
   //                   que houver necessidade de ter cor diferente devem
   //                   ser preenchidas com as cores no padrao "xx/xx,xx/xx"
   //                   sendo a primeira cor para o item nao selecionado
   //                   e a segunda para o item qdo selecionado
   // 10- (0) _wBar      = Exibe uma scrolbar na coluna final da choice
   // 11- (0) _wCBar     = Cor para a montagem da scrolbar
   // 10- Os parametros (1) sao obrigatorios
   //***********************************************************************
   Private _wRet := 0,_curAnt := SetCursor(),_corAnt := Setcolor()
   Private _CorSel, _CorNSel,PosiAtu := 1, TamMax
   Private _wQuantos,_PosIni,_wQtdCol,_nModo,_RetFun,_UltPos,ww,_UltLin
   
   // Testando os campos obrigatorios
   If _wLi = Nil .Or. _wCi = Nil .or. _wLf = Nil .Or. _wVet = Nil
      Return 0
   Endif
   
   // Teste basico das variaveis de coordenadas
   If _wLf < _wLi .Or. _wCf < _wCi
      Alert("ERRO NA PASSAGEM DOS PARAMETROS DE COORDENADA.")
      Return 0
   Endif
   
   // Pegando e Validando o Tamanho do Vetor
   TamMax:=Len(_wVet)
   If TamMax <= 0
      Return 0
   Endif
   
   // Verificando o vetor de cores alternativas e definindo o mesmo
   If _wVcor = Nil
      _wVcor = {}
   Endif
   
   // Validando o tamanho dos dois vetores pra ficar igual
   If TamMax # Len(_wVcor)
      Asize(_wVcor , TamMax)
   Endif
   
   // Verificando se e pra exibir a barra de rolagem ou nao;
   if _wBar = NIL .Or. !ValType(_wBar)=='L'
      _wBar = .f.
   endif
   
   ///////////////////////////////////
   // Validando o Vetor de Bloqueio
   ///////////////////////////////////
   If _wVet2 = Nil
      _wVet2 := {}
      Asize(_wVet2 , TamMax )
      Afill(_wVet2 , .t. )
   ElseIf ValType(_wVet2) == 'L'
      If _wVet2
         _wVet2 := {}
         Asize(_wVet2 , TamMax )
         Afill(_wVet2 , .t. )
      Else
         Return 0
      Endif
   Endif
   
   // Checando se tem pelo menos 1 posicao valida
   ww := 0
   Aeval(_wVet2 , {|x| ww += If(x,1,0) } )
   If ww <= 0            && nao existe nenhuma posicao disponivel
      Return 0
   Endif
   ///////////////////////////////////
   
   // Posicao inicial foi definida
   If _wPosI # Nil .And. _wPosi <= TamMax
      PosiAtu = _wPosI
   Endif
   
   // Pegando a Quantidade de itens por Pagina
   _wQuantos = (_wLf-_wLi)+1
   
   // Se a quantidade de elementos for menor do que o
   // que cabe numa pagina, a quantidade de elementos
   // por pagina tem que ser o maximo de elementos do vetor
   If _wQuantos > TamMax
      _wQuantos = TamMax
   Endif
   
   // Pegando a Quantidade de colunas por linha
   _wQtdCol = (_wCf-_wCi)+1
   
   // Pegando as cores do itens selecionado e nao selecionado do setcolor
   _CorNsel = Left(_CorAnt,At(',',_CorAnt)-1 )
   _CorSel=Subs(_CorAnt,At(',',_CorAnt)+1,100)
   _CorSel = Left(_CorSel,At(',',_CorSel)-1 )
   //////////////////////////////////////////////////////////////////
   // _UltPos = PosiAtu
   // PosiAtu = _CheckPos(PosiAtu , 'D' ,_wVet2 , _UltPos)
   
   Set Cursor Off
   _PosiIni = PosiAtu
   If TamMax - _PosiIni < _wQuantos
      _PosiIni = (TamMax - _wQuantos) + 1
   Endif
   
   _UltPos = PosiAtu
   PosiAtu = _CheckPos(PosiAtu , 'D' ,_wVet2 , _UltPos)
   If PosiAtu > (_PosiIni+_wQuantos) - 1
      _PosiIni = (PosiAtu - _wQuantos) + 1
   Endif
   
   _RefrTela()
   //__ScrollBarPsico( _wLi,_wLf, _wCf+1 ,PosiAtu, TamMax)
   
   Do While .T.
      Inkey(0)
   
      && Parte que verifica se a Tecla Pressionada naum foi definida num SetKey()
      If !( ( __Block := Setkey( Lastkey() ) ) == NIL )
         Eval(__Block)
         Loop
      Endif
      && Termina Aqui
   
      _nModo = 0
      Do Case
         ////////////////////////////////////////////
         // Seta acima ou a esquerda sobe
         ////////////////////////////////////////////
         Case Lastkey() = 5 .Or. Lastkey() = 19
              _UltPos = PosiAtu
              PosiAtu--
              If PosiAtu < 1
                 _nModo = 1
                 PosiAtu = 1
              Endif
              PosiAtu = _CheckPos(PosiAtu , 'U' ,_wVet2 , _UltPos)
         ////////////////////////////////////////////
         // Seta abaixo ou a direita desce
         ////////////////////////////////////////////
         Case Lastkey() = 4 .Or. Lastkey() = 24
              _UltPos = PosiAtu
              PosiAtu++
              If PosiAtu > TamMax
                 _nModo = 2
                 PosiAtu = TamMax
              Endif
              PosiAtu = _CheckPos(PosiAtu , 'D' ,_wVet2 , _UltPos)
         ////////////////////////////////////////////
         // PgUP move o cursor uma pagina para cima
         ////////////////////////////////////////////
         Case Lastkey() = 18
              _UltPos = PosiAtu
              PosiAtu-=_wQuantos
              If PosiAtu < 1
                 _nModo = 1
                 PosiAtu = 1
              Endif
              PosiAtu = _CheckPos(PosiAtu , 'U' ,_wVet2 , _UltPos)
         ////////////////////////////////////////////
         // PgDN move o cursor uma pagina para baixo
         ////////////////////////////////////////////
         Case Lastkey() = 3
              _UltPos = PosiAtu
              PosiAtu+=_wQuantos
              If PosiAtu > TamMax
                 _nModo = 2
                 PosiAtu = TamMax
              Endif
              PosiAtu = _CheckPos(PosiAtu , 'D' ,_wVet2 , _UltPos)
         //////////////////////////////////////////////////////////
         // Home ou Ctrl+PGUp move o cursor para o primeiro item
         /////////////////////////////////////////////////////////
         Case Lastkey() = 1 .Or. Lastkey() = 31
              _UltPos = PosiAtu
              PosiAtu = 1
              PosiAtu = _CheckPos(PosiAtu , 'D' ,_wVet2 , _UltPos)
         //////////////////////////////////////////////////////////
         // End ou Ctrl+PGDn move o cursor para o ultimo item
         /////////////////////////////////////////////////////////
         Case Lastkey() = 6 .Or. Lastkey() = 30
              _UltPos = PosiAtu
              PosiAtu = TamMax
              PosiAtu = _CheckPos(PosiAtu , 'U' ,_wVet2 , _UltPos)
         Case Lastkey() = 27
              If _wFun = Nil
                 PosiAtu = 0
                 Exit
              Else
                 _nModo = 3
              Endif
         Case Lastkey() = 13
              If _wFun = Nil
                 Exit
              Else
                 _nModo = 3
              Endif
         Other
              _nModo = 3
      EndCase
      If PosiAtu > _wQuantos .And. (PosiAtu - _PosiIni) >= _wQuantos
         If Lastkey() # 3
            _PosiIni = (PosiAtu - _Wquantos) + 1
         Else
            If Lastkey() = 3
               _PosiIni += _wQuantos
               If _PosiIni >= TamMax .Or. (TamMax - _PosiIni) < _wQuantos
                  _PosiIni = (TamMax-_wQuantos)+1
                  PosiAtu = _PosiIni
               Endif
            Endif
         Endif
      ElseIf PosiAtu < _PosiIni
         If Lastkey() # 18
            _PosiIni = PosiAtu
         Else
            If Lastkey() = 18
               _PosiIni = (PosiAtu-_wQuantos)+1
               If _PosiIni < 1
                  _PosiIni = 1
                  PosiAtu = _wQuantos
               Endif
            Endif
         Endif
      Endif
   
      _RefrTela()
   //   __ScrollBarPsico( _wLi,_wLf, _wCf+1 ,PosiAtu, TamMax)
   
      ////////////////////////////////////////////////////////
      // Aqui se foi definida uma funcao vai ser executada
      ////////////////////////////////////////////////////////
      If _wFun # Nil
         _RetFun = &_wFun(_nModo , PosiAtu, _UltLin)
         Do Case
            Case _RetFun = 0
                 PosiAtu = 0
                 Exit
            Case _RetFun = 1
                 Exit
            Case _RetFun = 2
                 _RefrTela()
         EndCase
      Endif
   
   Endd
   Setcursor(_CurAnt)
   Return PosiAtu
   
   **************
   Func _RefrTela
   **************
   DispBegin()
   __Wli = _wLi
   __Wci = _wCi
   
   Aeval(_wVet, {|ItemVet,Posicao| _MosVetCH(ItemVet,Posicao,PosiAtu,_wVcor[Posicao]) }, _PosiIni, _wQuantos)
   if _wBar
      __ScrollBarPsico( _wLi,_wLf, _wCf+1 ,PosiAtu, TamMax, _wCBar)
   endif
   
   DispEnd()
   Return .t.
   
   **************
   Func _MosVetCH
   **************
   Para Wconteudo,Posicao,WposAtu,WcorPosi
   Private _MCorSel,_MCorNSel
   ////////////////////////////////////////////////////////////
   // Pegando a linha que vai ser impresso o item selecionado
   ////////////////////////////////////////////////////////////
   If Posicao = WposAtu
      _UltLin = __Wli
   Endif
   
   If WcorPosi = Nil
      @ __Wli++,__Wci Say Padr(Wconteudo,_wQtdCol) Color If(Posicao=WposAtu,_CorSel,_CorNsel)
   Else
   
      /////////////////////////////////////////////
      // Pegando as cores do item que sera exibido
      // neste caso ha uma cor especifica pra ele
      /////////////////////////////////////////////
      _MCorNsel = Left(WCorPosi,At(',',WCorPosi)-1 )
      _MCorSel=Subs(WCorPosi,At(',',WCorPosi)+1,100)
   
      @ __Wli++,__Wci Say Padr(Wconteudo,_wQtdCol) Color If(Posicao=WposAtu,_MCorSel,_MCorNsel)
   Endif
   
   Return .t.
   
   **************
   Func _CheckPos
   **************
   Para wPos,wDire,wVetC,wUpos
   Local wNewPos := wUpos
   Do While .t.
      If wVetC[wPos]
         wNewPos = wPos
         Exit
      Endif
      Do Case
         Case wDire = 'D'   && Down ta descendo
              wPos ++
              If wPos > TamMax
                 wDire = 'U'
                 wPos --
              Endif
         Case wDire = 'U'   && Up ta subindo
              wPos --
              If wPos < 1
                 wDire = 'D'
                 wPos ++
              Endif
      EndCase
   Enddo
   Return wNewPos
   
   
   *****************
   Func __ComboPsico
   *****************
   Parame _Ve1,_Ve2,_Var,_Lin,_Cin,_Tli,_Tit,_Wli,_Wco,_Cor,_Ve3
   // --------------------------------------------------------------------------------------------
   // _Ve1 = Vetor Com As OpÎ“Ã‡Ã­â”œÃ±es Para O Combo                      [Obrigatogatorio]
   // _Ve2 = vetor com os valores para atrib. a variavel desejada. [Obrigatorio se usado em valid]
   // _Var = Variavel Para Receber O Conteudo Escolhido De _Ve2    [Obrigatorio se usado em valid]
   // _Lin = Linha Inicial Para A Janela                           [Nao Obrigatorio]
   // _Cin = Colun Inicial Para A Janela                           [Nao Obrigatorio]
   // _Tli = Quantidade de linhas de opÎ“Ã‡Ã­â”œÃ±es no achoice             [Nao Obrigatorio]
   // _Tit = Titulo para a janela do combo                         [Nao Obrigatorio]
   // _Wli = Linha Para Exibir O Conteudo Escolhido De _Ve1        [Nao Obrigatorio]
   // _Wco = Colun Para Exibir O Conteudo Escolhido De _Ve1        [Nao Obrigatorio]
   // _Cor = Cor Para A Janela                                     [Nao Obrigatorio]
   // _Ve3 = Vetor Com As Opcaos Do Combo Para Exibir No Retorno   [Nao Obrigatorio]
   //        Se Nao For Passado, Sera Exibido O Conteudo De _Ve1
   // --------------------------------------------------------------------------------------------
   // OBS: Se for usar esta funcao como valid de um get, obrigatorio
   //      Informar Os Parametros _Ve2 E _Var
   // --------------------------------------------------------------
   Private _Tan,_Can,_Res,_Ind,_Lfi,_Cfi,_Tam
   *-*
   If _Var # Nil .And. !Empty(_Var)
      _Ind := Ascan(_Ve2,_Var)
      If _Ind > 0
         If _Wli # Nil
            If _Ve3 = Nil
               @ _Wli,_Wco Say Alltrim(_Ve1[_Ind]) // Foi criado o _Ve3 porque pode acontecer de o _V1 ter a opcao na
            Else                                   // lista do compo por exemplo "Cancelado" mas quando escolher esta
               @ _Wli,_Wco Say _Ve3[_Ind]          // opcao, so da para exibir na frente do get, a palavra "Canc."
            Endif
         Endif
         Retur .T.
      Endif
   Endif
   *-*
   _Cor := If(_Cor=Nil,"15/1,1/15",_Cor)
   If _Lin = Nil
      _Lin := 06
      _Cin := 02
      _Lfi := 18
      _Cfi := 77
   Else
      //
      // Definindo A Linha Final Da Janela
      //
      _Tli := If(_Tli=Nil,Len(_Ve1),_Tli)
      If _Tit # Nil
         _Tli += 2
      Endif
      _Lfi := If(_Lin+_Tli+1<=24,_Lin+_Tli+1,24)
      //
      // Definindo A Coluna Final Da Janela
      //
      _Tam := If(_Tit=Nil,0,Len(_Tit)+2)
      For _I = 1 To Len(_Ve1)
          _Tam := If(Len(_Ve1[_I])>_Tam,Len(_Ve1[_I]),_Tam)
      Next
      _Cfi := If(_Cin+_Tam+1<=79,_Cin+_Tam+1,79)
   Endif
   *-*
   _Tan := Savescreen(0,0,24,79)
   _Can := Setcolor()
   Set Colo To &_Cor
   Sombra2(_Lin,_Cin,_Lfi,_Cfi)
   Janela(_Lin,_Cin,_Lfi,_Cfi,.F.)
   If _Tit # Nil
      @ _Lin+1,_Cin+1 Say Repl(' ',(_Cfi-_Cin)-1)
      @ _Lin+1,_Cin+1 Say ' '+Alltrim(_Tit)
      @ _Lin+2,_Cin+1 Say Repl('Ä',(_Cfi-_Cin)-1)
   Else
      _Lin -= 2
   Endif
   *-*
   _Res := Achoice(_Lin+3,_Cin+1,_Lfi-1,_Cfi-1,_Ve1)
   Setcolor(_Can)
   Restscreen(0,0,24,79,_Tan)
   *-*
   If _Var # Nil    // chamada por valid de um get
      If _Res > 0
         _Var := _Ve2[_Res]  // atualiza a variavel do get
         If _Wli # Nil
            If _Ve3 = Nil
               @ _Wli,_Wco Say Alltrim(_Ve1[_Res]) // Foi criado o _Ve3 porque pode acontecer de o _V1 ter a opcao na
            Else                                   // lista do compo por exemplo "Cancelado" mas quando escolher esta
               @ _Wli,_Wco Say _Ve3[_Res]          // opcao, so da para exibir na frente do get, a palavra "Canc."
            Endif
         Endif
         Retur .T.
      Else
         Retur .F.
      Endif
   Else
      If _Res > 0 .And. _Wli # Nil
         If _Ve3 = Nil
            @ _Wli,_Wco Say Alltrim(_Ve1[_Res]) // Foi criado o _Ve3 porque pode acontecer de o _V1 ter a opcao na
         Else                                   // lista do compo por exemplo "Cancelado" mas quando escolher esta
            @ _Wli,_Wco Say _Ve3[_Res]          // opcao, so da para exibir na frente do get, a palavra "Canc."
         Endif
      Endif
   Endif
   Retur _Res
   
   
   
   //////////////////////
   Function __FWritePsico
   //////////////////////
   Parame _wVet, _wArq, _wChr
   
   //////////////////////////////////////////////////////////////////////////////////
   //        Parametros a Ausencia de Parametros Implica no Atributo NIL           //
   //////////////////////////////////////////////////////////////////////////////////
   // Ord. Obr. Param.           Descricao                                         //
   //------------------------------------------------------------------------------//
   // 01   (1)  _wVet            Vetor Com Os Registros a Ser Gravado no Arquivo.  //
   //                            Valor Padrao NIL (Funcao nao executa nada)        //
   //------------------------------------------------------------------------------//
   // 02   (0)  _wArq            Nome Do Arquivo Que Sera Gerado.                  //
   //                            Valor Padrao TEMP+<Numero Randomico>.             //
   //------------------------------------------------------------------------------//
   // 03   (0)  _wChr            Marcador de Fim de linha.                         //
   //                            Valor Padrao <Chr(13)+Chr(10)>                    //
   //////////////////////////////////////////////////////////////////////////////////
   // Parametros Com (1) Sao Obrigatorios. (0) Opcional                            //
   //                                                                              //
   // Exemplo 1:  __FwritePsico(Vetor)                                             //
   // Exemplo 2:  __FwritePsico(Vetor,"Wendel.txt")                                //
   // Exemplo 3:  __FwritePsico(Vetor,"Wendel.txt",Chr(179))                       //
   //////////////////////////////////////////////////////////////////////////////////
   
   
   ////////////////////////////////////////////
   // Testa De O Vetor De Linhas Foi Passado //
   ////////////////////////////////////////////
   If _wVet =NIL
      Alert("Falta Parametro Obrigatorio. __fWritePsico()")
      Return .F.
   Endif
   /////
   
   
   ////////////////////////////////////////////
   // Testa de o Parametro _wArq Foi Passado //
   ////////////////////////////////////////////
   If _wArq = NIL
      _wArq := "TMP"+Alltrim(StrTran(Str(Second()),".",""))+".txt"
   Endif
   /////
   
   
   // Cria o Arquivo Para Escrever
   _wArq := Fcreate(_wArq)
   
   
   //////////////////////////////////
   // Testa se o _wChr Foi Passado //
   //////////////////////////////////
   If _wChr = NIL
      _wChr:= Chr(13)+Chr(10)
   Endif
   /////
   
   
   // Executa um Code block Para Gravacao. Mais rapido que o "FOR"
   Aeval( _wVet, {|_wReg| Fwrite(_wArq, _wReg+_wChr, Len(_wReg)+Len(_wChr) ) } )
   
   
   // Fecha o Arquivo
   Fclose(_wArq)
   
   Return .T.
   //////////
   
   
   *******************
   Function __RunPsico
   *******************
   Parameter cComando
   ////////////////////////////////////////////////////////////////////
   // Funcao que executa comando do dos sem abrir a maldita tela preta.
   // By: Wendel Henrique Ferreira
   ////////////////////////////////////////////////////////////////////
   local oShell, RET
   oShell := CreateObject( "WScript.Shell" )
   RET := oShell:Run( "%comspec% /c " + cComando, 0, .T. )
   oShell := NIL
   return iif( RET = 0, .T., .F. )
   
   
   *********************
   Function __SplitPsico
   *********************
   Para wLinha,wChar
   //////////////////////////////////////////////////////////////////////////////
   // Recebe uma string contendo valores separados por um caracter definido pela
   // wChar e retorna um array com os valores
   //////////////////////////////////////////////////////////////////////////////
   // Parametros:
   //
   // wLinha       (1) String a ser manipulada;
   // wChar        (1) Parametro de separacao da string;
   //
   // Obs: (1) Parametro obrigatorio, (2) Parametro Opcional
   //////////////////////////////////////////////////////////////////////////////
   Private wVet:={}, Posi
   
   Do While At(wChar,wLinha) > 0
      Posi =  At(wChar,wLinha)
      Aadd(wVet, Left(wLinha, Posi-1) )
      wLinha=Subs(wLinha,Posi+1,5000)
   Enddo
   If len(wLinha)>0
      Aadd(wVet, wLinha)
   endif
   Return wVet
   
   
   **********************
   Function __ScreenPsico
   **********************
   parameter _wLini, _wCini, _wLfin, _wCfim, _wColor
   
   Local cScreen:="", cColor:={}, newColor:=0
   
   // Definindo a cor padrao para a funcao;
   if _wColor = NIL
      _wColor:= '8/8'
   endif
   
   cColor := __SplitPsico(_wColor,"/")
   newColor := (16*Val(cColor[2]))+Val(cColor[1])
   
   DispBegin()
   cScreen := SaveScreen( _wLini, _wCini, _wLfin, _wCfim )
   For I=2 to Len(cScreen) Step 2
       cScreen := Left(cScreen,I-1)+Chr(newColor)+Right(cScreen,Len(cScreen)-I)
   Next
   restscreen( _wLini, _wCini, _wLfin, _wCfim, cScreen )
   dispend()
   
   Return NIL
   
   ****************
   Func __HelpPsico   // Exibe E Edita Tela De Ajuda (Help)
   ****************
   Parame _Hfunc,_Hnada,_Hvari
   // Nenhum Parametro Deve Ser Passado, Sao Todos Automaticos.
   // Desde Que A HelpPsico Seja Chamada De Uma Tecla De Funcao.
   // ----------------------------------------------------------
   // _Hfunc = Procedimento Atual (Procname())
   // _Hnada = Um Numero Que Nao Serve Pra Nada (Coisa Do Clipper)
   // _Hvari = Nome Da Variavel Sobre A Qual Esta O Cursor.
   // ----------------------------------------------------------
   // Esta Funcao Busca As Informacoes Para Exibir Uma Ajuda
   // Sobre Determinada Variavel Informada Na Tabela TABHELP.
   // Exemplo No Banco De Dados Da Pneucar
   // ----------------------------------------------------------
   If _Hfunc=Nil .Or. _Hvari=Nil
      Retur Nil
   Endif
   Private _Hanter:=Select(),Tel_Help,Cor_Help,_Htecla:=Lastkey(),Hse_Move:=.T.,_Yvari
   _Yvari := If(At('[',_Hvari)=0,_Hvari,Left(_Hvari,At('[',_Hvari)-1))
   Set Key _Htecla To
   *-*
   If !Sr_Existtable('TABHELP')  //
      Dbcreate('TABHELP',{{'TH_FUN' ,'C',12,0};
                         ,{'TH_VAR' ,'C',12,0};
                         ,{'TH_LIN' ,'C',59,0}})
      Commit
      Alert("Atencao.;Incluida a tabela Tabhelp no banco de dados.",,"15/8")
   Endif
   *-*
   Sqluse("Tabhelp",.T.,,"Th_Fun='"+Alltrim(_Hfunc)+"' And Th_Var='"+Alltrim(_Yvari)+"'",.F.)
   Go Top
   Vet_Help := {}
   If !Eof()
      Do While !Eof()
         Aadd(Vet_Help,Substr(Th_Lin,2,58))
         Skip
      Enddo
   Else
      Aadd(Vet_Help,'NENHUMA INFORMACAO DISPONIVEL. CONTATE A PRODATA.')
      Hse_Move := .F.
   Endif
   Sqluse("Tabhelp",.F.)
   Select(_Hanter)
   Tel_Help := Savescreen(0,0,24,79)
   Cor_Help := Setcolor()
   Set Colo To 15/3,0/3
   Sombra2(05,10,19,69)
   Janela(05,10,19,69,.F.)
   @ 06,28 Say 'þþþ AJUDA DO SISTEMA þþþ' Color '15/3'
   @ 07,11 Say Repl('Ä',58)               Color '15/3'
   __ChoicePsico(08,11,18,68,Vet_Help,,'UhelpPsico',,,.T.,"15/7,1/1")
   Set Key _Htecla To __HelpPsico()
   Setcolor(Cor_Help)
   Restscreen(0,0,24,79,Tel_Help)
   Retur Nil
   
   *****************************
   Func UhelpPsico(Modo,Ele,Row)   // Funcao auxiliar da __HelpPsico
   *****************************
   Local Getlist:={}
   Private Vh_Edit,Hlin,Hi,Op_Help,Xvartela,Hflag
   If Modo=3 .And. Str(Lastkey(),2) $ '13|27'
      Retur 0
   Endif
   If Lastkey() = 274  // Alt+E
      Declare Vh_Edit[300]
      Afill(Vh_Edit,Space(58))
      If Hse_Move
         For hI=1 To Len(Vet_Help)
             Vh_Edit[Hi] := Rtrim(Vet_Help[Hi]) + Space(58-Len(Rtrim(Vet_Help[Hi])))
         Next
      Endif
      Hlin := 8
      Hi := 1
      Hw := .F.
      Do While .T.
         If !Hw .And. Hi = Ele
            Hw := .T.
         Endif
         @ Hlin,11 Get Vh_Edit[Hi] When Hw color '15/3,0/15'
         Read
         If Lastkey() = 27
            If Empty(Alltrim(Vh_Edit[1])+Alltrim(Vh_Edit[2]))
               Exit
            Endif
            Op_Help := Alert('Deseja salvar a edicao do texto?',{'Sim','Nao','Cancelar'},'15/8')
            Do case
               Case Op_Help = 0
                    Loop
               Case Op_Help = 1
                    Sqldelete("Tabhelp","Th_Fun='"+Alltrim(_Hfunc)+"' And Th_Var='"+Alltrim(_Yvari)+"'")
                    Hth_Fun := _Hfunc
                    Hth_Var := _Yvari
                    Hflag := 300
                    For Hi=1 To 300
                        If !Empty(Vh_Edit[Hi]) .Or. (Hi<300 .And. !Empty(Vh_Edit[Hi+1]))
                           Hth_Lin := "|"+Vh_Edit[Hi]
                           Sqlpgrava("Tabhelp",.T.,"H",,.F.)
                        Endif
                    Next
                    Tone(900,2)
                    Tone(900,2)
                    Exit
               Case Op_Help = 2
                    Exit
               Case Op_Help = 3
                    Loop
            EndCase
         Endif
         If Lastkey() = 18
            If hi > 1
               If hi > 11
                  Scroll(08,11,18,68,-1)
                  Xvartela = 'Telax'+Alltrim(Str(Hi))
                  Restscreen(08,11,18,68,&Xvartela)
               Else
                  Hlin--
               Endif
               Hi--
            Endif
            Loop
         Endif
         If Hi>1 .And. Empty(Vh_Edit[Hi]) .And. Empty(Vh_Edit[Hi-1])
            Loop
         Endif
         Hlin++
         Hi++
         If Hi > 300
            Hlin--
            Hi--
            Loop
         Endif
         If Hi > 11
            Xvartela  = 'Telax'+Alltrim(Str(Hi))
            &Xvartela = Savescreen(08,11,18,68)
            Scroll(08,11,18,68,1)
            Hlin--
         Endif
      Enddo
      Retur 0
   Endif
   Retur 2
   
   ****************
   Func Menu3DPsico
   ****************
   Parame _xLinha,_xColun,_xVetor,_pVetor,_xForma,_xParar
   // ------------------------------
   // Funcao Cria Um Menu com Botoes
   // ------------------------------
   // _xLinha - linha inicial      [Obrigatorio]
   // _xColun - coluna inicial     [Obrigatorio]
   // _xVetor - vetor de opcoes    [Obrigatorio]
   // _pVetor - vetor de opcoes permitidas (padrao .t. para todas)
   // _xForma - 1-Horizontal, 2-Vertical. Se nao passar o padrao = 1
   // _xParar - .T. (Default) Exige escolha, .F. So exibe e passa batido.
   // -----------------------------
   Private _xFlag := Len(_xVetor),Pont:=1,_oVetor:={},_Etapa:=1
   Private Xi,Yli,Yco,_bTipo,_bCor
   _xForma := If(_xForma=Nil,1,_xForma)
   _xParar := If(_xParar=Nil,.T.,_xParar)
   If _pVetor = Nil
      _pVetor := {}
      For Xi=1 To _xFlag
          Aadd(_pVetor,.T.)
      Next
   Endif
   For Xi=1 To _xFlag
       If _pVetor[Xi]
          Aadd(_oVetor,_xVetor[Xi])
       Endif
   Next
   _xFlag := Len(_oVetor)
   If _xFlag = 0
      Retur 0
   Endif
   _bTipo := {}
   _bCor := {}
   For Xi=1 To _xFlag
       Aadd(_bTipo,.T.)
       Aadd(_bCor,If(Xi=1,"1/7","8/7"))
   Next
   If !_xParar
      _Etapa := 3
   Endif
   Set Curs Off
   Do While .T.
      Yli := _xLinha
      Yco := _xColun
      For Xi=1 To _xFlag
          _bTipo[Xi] := If(_Etapa=2,If(Xi=Pont,.F.,.T.),.T.)
          _bCor[Xi] := If(_Etapa=3,"8/7",If(Xi=Pont,"1/7","8/7"))
          CxBotao(Yli,Yco,_oVetor[Xi],_bCor[Xi],_bTipo[Xi])
          If _xForma = 1
             Yco += Len(_oVetor[Xi])+5
          Else
             Yli += 3
          Endif
      Next
      If _Etapa = 1 .And. _xParar
         Inkey(0)
      Else
         Exit
      Endif
      *-*
      Do Case
         Case Alltrim(Str(Lastkey())) $ "19|5"
              Pont := If(Pont>1,Pont-1,_xFlag)
         Case Alltrim(Str(Lastkey())) $ "24|4"
              Pont := If(Pont<_xFlag,Pont+1,1)
         Case Lastkey() = 13
              _Etapa := 2
         Case Lastkey() = 27
              Pont := 0
              _Etapa := 3
      EndCase
   Enddo
   Set Curs On
   Retur Pont
   
   ************
   Func CxBotao
   ************
   //
   // Funcao Auxiliar da MenuBPsico
   //
   Parame _Li,_Ci,_Tx,_Tc,_Tp
   Private Curan,Corat,Cor1,Cor2
   _Tx := If(_Tx=Nil,"",_Tx)
   _Tc := If(_Tc=Nil,"1/7",_Tc)
   Cor1 := If(_Tp,'15/7','8/7')
   Cor2 := If(_Tp,'8/7','15/7')
   Corat:=Setcolor()
   Curan:=Setcursor()
   Set Curs Off
   Set Colo To 7/7
   _Lf := _Li+2
   _Cf := _Ci+Len(_Tx)+3
   @ _Li,_Ci Clea To _Lf,_Cf
   @ _Li,_Ci To _Lf,_Cf                  Color Cor1
   @ _Lf,_Ci+1 Say Repl ('Ä',_Cf-_Ci-1)  Color Cor2
   @ _Li+1,_Cf,_Lf-1,_Cf Box Repl('³',9) Color Cor2
   @ _Lf,_CF Say 'Ù'                     Color Cor2
   @ _Li,_Cf Say '¿'                     Color Cor2
   @ _Li+1,_Ci+2 Say _Tx                 Color _Tc
   Setcursor(Curan)
   Setcolor(Corat)
   Retur Nil
   