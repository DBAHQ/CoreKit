# CoreKit

Общий фундамент приложений DBAHQ: TradingGuru, GoTrading, Gocrypto,
Cryptoguru/ironsum, TradingClub.

Содержит расширения над типами Foundation и базовый слой работы с бекендом.
Прикладное (хост, токены, язык, справочник валют) приложение передаёт через
протоколы из `CoreKit/Classes/API`.

Не содержит: UI, доменных моделей и сервисов, аналитики, keychain, Core Data.

Пока подключается локально:

```ruby
pod 'CoreKit', :path => '../../CoreKit'
```
