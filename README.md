# MediGuard — 13-апта практикалық жұмыс

## Жоба сипаттамасы
MediGuard — пайдаланушы енгізген бірнеше дәрінің тізімін деректер қорындағы дәрілер каталогымен және өзара әсер ережелерімен салыстыратын ақпараттық жүйе. Жүйе табылған ықтимал өзара әсерлерді, қауіп деңгейін және дәрігерге көрсетуге арналған есепті ұсынады. Бұл оқу жобасының демонстрациялық деректері медициналық кеңес болып саналмайды. Нақты емдеу шешімін тек медицина маманы қабылдайды.

## Пайдаланушылар (DFD сыртқы объектілері)
- **Пациент:** жүйеге тіркеледі, дәрілер тізімін енгізеді және тексеру нәтижесін алады.
- **Дәрігер:** пациенттің тексеру тарихын қарап, есеп сұратады.
- **Әкімші:** дәрілер каталогы мен өзара әсер ережелерін жаңартады.

## Негізгі сценарий (12-апта Sequence сценарийіне сәйкестендірілген)
1. Пациент бірнеше дәрінің атауын енгізеді.
2. Жүйе енгізілген атауларды дәрілер каталогынан сәйкестендіреді.
3. Жүйе дәрілер жұптарын өзара әсерлер кестесімен салыстырады.
4. Табылған әсерлер бойынша қауіп деңгейін анықтайды.
5. Тексеру нәтижесін тарихқа сақтап, пациентке көрсетеді.
6. Дәрігер сұратқан жағдайда тексеру есебі қалыптастырылады.

## Құжаттама
- [DFD контекстік диаграммасы (PNG)](docs/analysis/dfd-context.png) | [Draw.io](docs/analysis/dfd-context.drawio)
- [DFD 0-деңгей (PNG)](docs/analysis/dfd-level0.png) | [Draw.io](docs/analysis/dfd-level0.drawio)
- [DFD 1-деңгей (PNG)](docs/analysis/dfd-level1.png) | [Draw.io](docs/analysis/dfd-level1.drawio)
- [ERD диаграммасы (PNG)](docs/database/erd.png) | [Draw.io](docs/database/erd.drawio)
- [SQL деректер қорының схемасы](docs/database/schema.sql)
- [SQL сұраныстарының нәтижелері (PNG)](docs/database/query-results.png)

## Деректер қорының сәйкестігі
DFD деректер қоймалары D1 Users, D2 Medicines, D3 Interactions, D4 Check History ретінде белгіленген. ERD-де оларға сәйкесінше `users`, `medicines`, `interactions`, `check_sessions` кестелері бар. Қосымша `session_medicines` кестесі тексеру мен дәрілер арасындағы M:N байланысты шешеді, ал `reports` дәрігер есебін сақтайды.

## SQL іске қосу
PostgreSQL-де `docs/database/schema.sql` файлын Query Tool арқылы толық орындаңыз. Скрипт кестелерді, демонстрациялық жазбаларды және екі SELECT сұранысын қамтиды.

## Git командалары мен commit үлгісі
```bash
git switch -c data-model
git add docs/analysis/dfd-context.drawio docs/analysis/dfd-context.png
git commit -m "Add context DFD diagram"
git add docs/analysis/dfd-level0.drawio docs/analysis/dfd-level0.png
git commit -m "Add level 0 DFD processes and data stores"
git add docs/analysis/dfd-level1.drawio docs/analysis/dfd-level1.png docs/database/erd.drawio docs/database/erd.png
git commit -m "Add level 1 DFD and ERD data model"
git add docs/database/schema.sql docs/database/query-results.png README.md
git commit -m "Add PostgreSQL schema, sample data and queries"
git push -u origin data-model
```
GitHub-та `data-model` тармағынан Pull Request ашып, негізгі тармаққа біріктіріңіз.
