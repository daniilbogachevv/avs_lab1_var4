#!/bin/bash

chmod -R u+w ~/lab0/claude_monet ~/lab0/arcobaleno 2>/dev/null
rm -rf ~/lab0/claude_monet ~/lab0/arcobaleno ~/lab0/critic_visit

mkdir -p ~/lab0
cd ~/lab0 || exit 1
mkdir -p claude_monet/kitchen claude_monet/chef_office claude_monet/tasting_room arcobaleno/kitchen arcobaleno/office arcobaleno/archive
printf "Утиная ножка от Виктора Баринова
Луковый суп Claude Monet
Фирменный салат от шефа
Десерт Луи с карамелью
" > claude_monet/kitchen/old_menu
printf "Подготовить утиную ножку
Добавить овощи и соус от Баринова
Перед подачей проверить температуру
" > claude_monet/kitchen/duck_recipe
printf "Не повторять блюда конкурентов
Катю допустить к общей дегустации
Лёва записывает замечания шефа
Последнее решение принимает Баринов
" > claude_monet/chef_office/barinov_notes
printf "Блюдо Баринова получило девять баллов
Паста Кати получила восемь баллов
Десерт Луи получил десять баллов
" > claude_monet/tasting_room/tasting_scores
printf "Лёва проверил порядок подачи блюд
Меню обоих ресторанов готово к сравнению
Результаты переданы Виктору Петровичу
" > claude_monet/tasting_room/leva_comment
printf "Домашняя паста от Елены Павловны
Ризотто с белыми грибами
Итальянский рыбный суп
Десерт по рецепту Кати
" > arcobaleno/kitchen/italian_menu
printf "Катя приготовила молекулярную закуску
Для блюда использованы знакомые продукты
Елена Павловна одобрила новую подачу
" > arcobaleno/kitchen/katya_recipe
printf "Елена Павловна встречает критика
Катя представляет новое блюдо
Команда Arcobaleno готовит итальянское меню
" > arcobaleno/office/elena_plan
printf "Критик похвалил пасту в прошлый визит
Гости отметили спокойную работу кухни
Елена сохранила отзыв для нового меню
" > arcobaleno/archive/review_archive
printf "Ресторанный критик посетит оба ресторана
Сначала он зайдёт в Claude Monet
После этого отправится в Arcobaleno
" > critic_visit

chmod u=rwx,go=rx claude_monet
chmod 750 claude_monet/kitchen
chmod 644 claude_monet/kitchen/old_menu
chmod u=rw,g=r,o= claude_monet/kitchen/duck_recipe
chmod 710 claude_monet/chef_office
chmod 600 claude_monet/chef_office/barinov_notes
chmod ug=rwx,o= claude_monet/tasting_room
chmod 640 claude_monet/tasting_room/tasting_scores
chmod ug=r,o= claude_monet/tasting_room/leva_comment
chmod 755 arcobaleno
chmod u=rwx,g=rx,o= arcobaleno/kitchen
chmod 644 arcobaleno/kitchen/italian_menu
chmod u=rw,g=r,o= arcobaleno/kitchen/katya_recipe
chmod 750 arcobaleno/office
chmod ug=r,o= arcobaleno/office/elena_plan
chmod u=rwx,g=rx,o= arcobaleno/archive
chmod 640 arcobaleno/archive/review_archive
chmod u=rw,go=r critic_visit

cp arcobaleno/kitchen/katya_recipe claude_monet/kitchen/new_recipe
cp -r arcobaleno/archive claude_monet/chef_office/reviews_copy
ln -s ../kitchen/katya_recipe arcobaleno/office/chef_recipe
ln -s arcobaleno/kitchen rival_kitchen
ln critic_visit claude_monet/tasting_room/critic_copy
cat claude_monet/kitchen/old_menu arcobaleno/kitchen/italian_menu > claude_monet/tasting_room/menu_comparison
cat claude_monet/tasting_room/leva_comment >> critic_visit
mv claude_monet/chef_office/barinov_notes claude_monet/tasting_room/chef_verdict
echo -e "Развёртывание структуры файловой системы
Базовая структура и связи Варианта 4 созданы"

echo -e "
Запуск конвейеров фильтрации и поиска данных"
echo -e "
4.1 Подробный список файлов без copy, топ-5 по размеру:"
ls -lR ~/lab0 | grep "^-" | grep -v "copy" | sort -k5,5nr | head -n 5
echo -e "
4.2 Строки с баринов/катя без десерт, топ-6:"
grep -rhiE "баринов|катя" claude_monet arcobaleno | grep -vi "десерт" | sort | head -n 6
echo -e "
4.3 Количество файлов в кухнях со словом блюд:"
grep -rl "блюд" claude_monet/kitchen arcobaleno/kitchen | wc -l
echo -e "
4.4 Последние 2 строки *_menu со словами десерт или суп:"
tail -qn 2 claude_monet/kitchen/*_menu arcobaleno/kitchen/*_menu | grep -iE "десерт|суп" | sort -r

echo -e "
4.5 Количество слов в первых 4 строках menu_comparison без десерт:"
grep -vi "десерт" claude_monet/tasting_room/menu_comparison | sort -r | head -n 4 | wc -w
echo -e "
4.6 Обычные файлы с 2 жёсткими ссылками, сортировка по inode:"
ls -liR ~/lab0 | grep -E "^[0-9]+[[:space:]]+-[^[:space:]]{9}[[:space:]]+2[[:space:]]" | sort -k1,1n
echo -e "
4.7 Строки из reviews_copy с гост/меню без Елена:"
grep -rhiE "гост|меню" claude_monet/chef_office/reviews_copy | grep -v "Елена" | sort | wc -l

echo -e "
Автоматическая очистка и удаление структуры"
rm arcobaleno/kitchen/katya_recipe
rm arcobaleno/office/chef_recipe
rm rival_kitchen
rm critic_visit
rm claude_monet/tasting_room/critic_copy
rm arcobaleno/archive/review_archive
rmdir arcobaleno/archive
rm -r claude_monet/chef_office/reviews_copy
echo "Очистка файлов выполнена успешно!"
