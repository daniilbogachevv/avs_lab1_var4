#!/bin/bash

# 1. Создание дерева каталогов и файлов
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

# 2. Установка прав доступа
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

# 3. Копирование, перемещение и создание ссылок
cp arcobaleno/kitchen/katya_recipe claude_monet/kitchen/new_recipe
cp -r arcobaleno/archive claude_monet/chef_office/reviews_copy
ln -s ../kitchen/katya_recipe arcobaleno/office/chef_recipe
ln -s arcobaleno/kitchen rival_kitchen
ln critic_visit claude_monet/tasting_room/critic_copy
cat claude_monet/kitchen/old_menu arcobaleno/kitchen/italian_menu > claude_monet/tasting_room/menu_comparison
cat claude_monet/tasting_room/leva_comment >> critic_visit
mv claude_monet/chef_office/barinov_notes claude_monet/tasting_room/chef_verdict

# 4. Поиск, фильтрация и обработка данных
ls -lR ~/lab0 | grep "^-" | grep -v "copy" | sort -k5,5nr | head -n 5
grep -rhiE "баринов|катя" claude_monet arcobaleno | grep -vi "десерт" | sort | head -n 6
grep -rl "блюд" claude_monet/kitchen arcobaleno/kitchen | wc -l
tail -qn 2 claude_monet/kitchen/*_menu arcobaleno/kitchen/*_menu | grep -iE "десерт|суп" | sort -r
grep -vi "десерт" claude_monet/tasting_room/menu_comparison | sort -r | head -n 4 | wc -w
ls -liR ~/lab0 | grep -E "^[0-9]+[[:space:]]+-[^[:space:]]{9}[[:space:]]+2[[:space:]]" | sort -k1,1n
grep -rhiE "гост|меню" claude_monet/chef_office/reviews_copy | grep -v "Елена" | sort | wc -l

# 5. Удаление файлов, ссылок и каталогов
rm arcobaleno/kitchen/katya_recipe
rm arcobaleno/office/chef_recipe
rm rival_kitchen
rm critic_visit
rm claude_monet/tasting_room/critic_copy
rm arcobaleno/archive/review_archive
rmdir arcobaleno/archive
rm -r claude_monet/chef_office/reviews_copy
