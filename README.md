# abap-turkiye

[![test](https://github.com/ozgursarioglan/abap-turkiye/actions/workflows/test.yml/badge.svg)](https://github.com/ozgursarioglan/abap-turkiye/actions/workflows/test.yml)

Türkiye'deki SAP projelerinde her seferinde yeniden yazılan küçük parçalar, tek pakette ve testleriyle: T.C. kimlik numarası, vergi kimlik numarası ve IBAN denetimi, tutarın yazıyla yazılması, Türkçe büyük ve küçük harf çevirisi.

*ABAP classes for Turkish identity numbers, tax numbers, IBANs, amounts in words and Turkish letter case.*

## Sınıflar

| Sınıf | Ne yapar | Örnek |
|---|---|---|
| `ZCL_TURKIYE_TCKN` | T.C. kimlik numarasını denetler | `is_valid( '10000000146' )` → `X` |
| `ZCL_TURKIYE_VKN` | Vergi kimlik numarasını denetler | `is_valid( '1234567890' )` → `X` |
| `ZCL_TURKIYE_IBAN` | TR IBAN'ı denetler, dörtlü gruplar hâlinde yazar, banka kodunu verir | `in_groups( 'tr330006…' )` → `TR33 0006 1005 …` |
| `ZCL_TURKIYE_IN_WORDS` | Sayıyı ve tutarı yazıyla yazar | 1.234,56 için `amount( wrbtr )` → `bin iki yüz otuz dört Türk lirası elli altı kuruş` |
| `ZCL_TURKIYE_TEXT` | Türkçe kurallarla büyük ve küçük harfe çevirir | `upper( 'izmir' )` → `İZMİR` |

Örnekteki numaralar uydurmadır; yalnızca denetim basamakları doğrudur.

## Kullanım

```abap
IF zcl_turkiye_tckn=>is_valid( p_tckn ) = abap_false.
  MESSAGE 'T.C. kimlik numarası hatalı' TYPE 'E'.
ENDIF.

DATA yaziyla TYPE string.

yaziyla = zcl_turkiye_in_words=>amount( bseg-wrbtr ).
" bin iki yüz otuz dört Türk lirası elli altı kuruş

yaziyla = zcl_turkiye_in_words=>amount( value  = bseg-wrbtr
                                        joined = abap_true ).
" BinİkiYüzOtuzDörtTL ElliAltıKr
```

## Neden ayrı bir büyük harf çevirisi?

`to_upper( )` ve `TRANSLATE … TO UPPER CASE` oturum diline göre çalışır. Aynı program Türkçe oturumda `izmir` için `İZMİR`, İngilizce oturumda `IZMIR` üretir. `ZCL_TURKIYE_TEXT` her oturumda aynı sonucu verir. Yazıyla yazan sınıf da aynı nedenle harf çevirmez; iki ayrı sözcük listesi kullanır.

## Kurulum

[abapGit](https://abapgit.org) ile: yeni bir çevrimiçi depo ekleyin, bu deponun adresini verin, bir paket seçin (örneğin `$TURKIYE`) ve içeri alın.

Gereken: SAP_BASIS 7.02 veya üstü, Unicode sistem.

## Bilmeniz gerekenler

- Numara denetimleri yalnızca biçime ve denetim basamaklarına bakar. Numaranın gerçekten verilmiş olup olmadığını söylemez.
- IBAN denetimi yalnızca `TR` ile başlayan IBAN'lar içindir.
- Tutar iki ondalığa yuvarlanır. Başka para birimi için `unit` ve `subunit` verilir.

## Testler

45 ABAP Unit testi var. Testler her değişiklikte, [abaplint](https://abaplint.org) ile ABAP'ı SAP dışında çalıştırarak koşuyor; kod ayrıca ABAP 7.02 sözdizimine göre denetleniyor. Bir SAP sistemindeki ilk kurulum henüz açık: kurarsanız testleri `Ctrl+Shift+F10` ile çalıştırıp sonucu bir issue ile yazmanız çok yardımcı olur.

Bilgisayarınızda çalıştırmak için (Node.js 22):

```
npm install
npm test
```

## Lisans

[MIT](LICENSE)
