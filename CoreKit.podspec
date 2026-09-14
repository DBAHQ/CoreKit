Pod::Spec.new do |s|
  s.name             = 'CoreKit'
  s.version          = '0.1.0'
  s.summary          = 'Общий фундамент приложений DBAHQ: расширения и сетевое ядро.'
  s.description      = <<-DESC
                       Расширения над типами Foundation и базовый слой работы с бекендом
                       (заголовки, конверт ответа), одинаковые во всех приложениях.
                       Всё прикладное — хост, токены, язык, справочник валют — приложение
                       передаёт через протоколы из CoreKit/Classes/API.
                       DESC
  s.homepage         = 'https://github.com/DBAHQ/CoreKit'
  s.license          = { :type => 'Proprietary', :file => 'LICENSE' }
  s.author           = { 'ak' => 'ak@ironsum.com' }
  s.source           = { :git => 'git@github.com:DBAHQ/CoreKit.git', :tag => s.version.to_s }

  # Статически — как AdKit и как глобальная линковка в GoTrading/Gocrypto.
  # Иначе AdKit, будучи статическим, не сможет от него зависеть.
  s.static_framework      = true
  s.ios.deployment_target = '15.0'
  s.swift_version         = '5.0'
  s.source_files          = 'CoreKit/Classes/**/*.swift'

  s.dependency 'SwiftRequestKit'
end
