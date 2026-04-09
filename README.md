# cld-homework-3

## Задание 1

Для выполнения задания в каталоге [src](https://github.com/RiteHist/cld-homework-3/blob/main/src/) были выполнены следующие действия:

- В файле [bucket.tf](https://github.com/RiteHist/cld-homework-3/blob/main/src/bucket.tf) были добавлены создание KMS ключа, привязка необходимых ролей для сервисного аккаунта и изменение настроек самого бакета для шифрования.
- В файле [cloud-init.tftpl](https://github.com/RiteHist/cld-homework-3/blob/main/src/cloud-init.tftpl) был добавлен скрипт, который получает токен сервисного аккаунта и с его помощью скачивает картинку.

На данном скриншоте можно видеть, что при попытке скачать объект из бакета по ссылке выдается ошибка, в связи с тем, что он зашифрован:

![alt text](https://github.com/ritehist/cld-homework-3/blob/main/media/1.PNG?raw=true)

Данный скриншот показывает, что html страница на ВМ корректно отображает изображение:

![alt text](https://github.com/ritehist/cld-homework-3/blob/main/media/2.PNG?raw=true)