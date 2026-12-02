# Sequence: дәріні тізімге қосу және тексеру

```mermaid
sequenceDiagram
    actor U as Пайдаланушы
    participant UI as Интерфейс
    participant S as Сервер
    participant DB as База

    U->>UI: Дәрі атауын, дозасын, күнін енгізеді
    UI->>S: Дәрі қосу сұрауы
    S->>DB: Дәрі атауын іздеу (drugs)
    alt Дәрі табылмады
        DB-->>S: Нәтиже жоқ
        S-->>UI: Қате: дәрі базада жоқ
        UI-->>U: Қате хабарламасы
    else Дәрі табылды
        DB-->>S: Дәрі деректері
        S->>DB: user_drugs-ке жазу, interactions тексеру
        DB-->>S: Үйлесімділік нәтижесі
        S-->>UI: Нәтиже (safe/warning/danger)
        UI-->>U: Нәтиже экраны
    end
```
