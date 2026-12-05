# I/O Shield personalizado X79-VG2

**Engenharia inversa · Design de hardware · Prototipagem**

[English](README.md) | [Descarregar PDF A4 testado](templates/IO_Shield_A4_Rev2.pdf) | [STL plano](models/IO_Shield_Rev2_flat.stl) | [V3.0 Snap-Fit Beta](models/IO_Shield_X79_V3_SnapFit.stl)

![I/O Shield fabricado à mão e instalado](photos/05-final-installation.jpg)

## Sobre o projeto

A motherboard X79, identificada como X79-VG2, não tinha a chapa traseira original (I/O Shield). Utilizei fotografias e uma fita métrica para reconstruir a disposição dos seis blocos de conectores, criei um molde digital, testei-o em papel e corrigi as medidas até chegar à peça definitiva, fabricada à mão e instalada no computador.

A inteligência artificial auxiliou o desenho digital e as revisões; as medições, os testes de encaixe e o fabrico foram realizados fisicamente. A versão para impressão 3D é disponibilizada como alternativa experimental, sem validação por impressão.

## Ficheiros

| Ficheiro | Descrição | Estado |
| --- | --- | --- |
| [PDF Rev. 2](templates/IO_Shield_A4_Rev2.pdf) | Molde A4 à escala 1:1, 162,3 × 48 mm | Utilizado no fabrico manual |
| [JPG Rev. 2](templates/IO_Shield_A4_Rev2.jpg) | Imagem do PDF, 300 dpi | Confirmar escala |
| [STL Rev. 2](models/IO_Shield_Rev2_flat.stl) | Chapa plana de 1,5 mm | Verificação digital; não impresso |
| [OpenSCAD](models/IO_Shield_Rev2.scad) | Modelo paramétrico editável em milímetros | Experimental |
| [V3.0 Snap-Fit STL](models/IO_Shield_X79_V3_SnapFit.stl) | Modelo com rebordo e oito patilhas previstas | Beta; não impresso |
| [V3.0 OpenSCAD](models/IO_Shield_X79_V3_SnapFit.scad) | Modelo paramétrico editável do encaixe | Beta; não validado fisicamente |
| [PDF Rev. 1](templates/IO_Shield_A4_Rev1.pdf) | Primeiro protótipo em papel | Substituído |
| [STL Rev. 1](models/legacy/) | Versões originais plana e com rebordo | Substituídas; não impressas |

## V3.0 Snap-Fit Beta

A V3.0 acrescenta um corpo de encaixe à base de retenção interior e conserva as coordenadas dos seis recortes da Rev. 2. A montagem está prevista pelo interior da caixa.

| Característica | Dimensão nominal |
| --- | ---: |
| Base interior | 162,3 × 48 mm |
| Corpo de encaixe | 158,3 × 44 mm |
| Abertura ATX de referência | 158,75 × 44,45 mm |
| Espessura da base | 1 mm |
| Altura do corpo acima da base | 2 mm |
| Espessura total nominal | 3 mm |
| Saliência das patilhas | 0,35 mm |
| Folga prevista para a chapa | 1,4 mm |
| Patilhas previstas | 8 |

**Estado: beta experimental.** O encaixe, a flexibilidade das patilhas e a montagem ainda não foram validados numa impressão real. Recomenda-se PETG para os primeiros ensaios, medir a abertura e a espessura da chapa da caixa e verificar a geometria no slicer antes de imprimir. Não forçar o encaixe junto da motherboard. A Rev. 2 manual continua a ser a versão testada fisicamente.

[Descarregar STL V3.0](models/IO_Shield_X79_V3_SnapFit.stl) · [Código OpenSCAD V3.0](models/IO_Shield_X79_V3_SnapFit.scad)

## Desenvolvimento

| Medição horizontal | Medição vertical |
| --- | --- |
| ![Medição horizontal](photos/01-horizontal-measurement.jpg) | ![Medição vertical](photos/02-vertical-measurement.jpg) |

| Protótipo em papel | Verificação do encaixe |
| --- | --- |
| ![Molde em papel](photos/03-paper-prototype.jpg) | ![Ajuste PS/2](photos/04-fit-adjustment.jpg) |

O primeiro protótipo tinha 158,3 × 44 mm. Depois de testar o encaixe, acrescentei 2 mm em cada lado do contorno exterior, desloquei o PS/2 2 mm para a esquerda e os recortes Ethernet e áudio 1 mm para a direita. Mantive as posições físicas dos USB e as dimensões dos recortes.

## Medidas técnicas

Dimensões em milímetros, medidas a partir do canto superior esquerdo, olhando pelo exterior da caixa, com o PS/2 à esquerda.

| Conector | X | Y | Largura | Altura |
| --- | ---: | ---: | ---: | ---: |
| PS/2 duplo | 8,8 | 12,8 | 17,0 | 30,0 |
| USB duplo 1 | 35,8 | 26,5 | 16,0 | 16,3 |
| USB duplo 2 | 60,8 | 26,5 | 16,0 | 16,3 |
| USB duplo 3 | 84,8 | 26,5 | 17,0 | 16,3 |
| Ethernet RJ45 | 109,8 | 29,5 | 19,0 | 14,0 |
| Áudio (3 fichas) | 136,3 | 7,3 | 14,7 | 36,0 |

Dimensões exteriores: **162,3 × 48,0 mm**. Trata-se de um molde de corte com margem exterior, adaptado à caixa utilizada, e não de uma peça universal ATX de encaixe por pressão.

## Instruções

1. Imprimir o PDF Rev. 2 em A4 a **100% / Tamanho real**, sem ajustar à página.
2. Confirmar com uma régua a barra de 100 mm e as dimensões exteriores.
3. Recortar o papel e testar o encaixe com o computador desligado da corrente.
4. Transferir o molde para material adequado. Eliminar rebarbas e assegurar a fixação e o isolamento necessário. Evitar peças metálicas soltas junto da motherboard.
5. Para impressão 3D, importar o STL experimental em milímetros, a 100%. Confirmar o encaixe e o sistema de fixação; PETG é uma opção. O modelo plano não tem patilhas de encaixe.

## Compatibilidade e limitações

O desenho foi ajustado à motherboard e caixa das fotografias. Existem diferentes motherboards X79, pelo que é indispensável verificar o alinhamento e as medidas. O resultado artesanal não comprova equivalência à blindagem eletromagnética ou ligação à massa de uma chapa original. O STL Rev. 2 foi verificado digitalmente quanto às dimensões e à malha fechada, mas não foi impresso nem testado fisicamente.

## Autoria

Projeto, medições, prototipagem e fabrico: **Gustavo Caldeira** ([@gustavocaldeiradev](https://github.com/gustavocaldeiradev)). Desenho digital e documentação com assistência do ChatGPT.

As fotografias são do projeto. As etiquetas com números de série nas fotografias de medição foram ocultadas por privacidade.