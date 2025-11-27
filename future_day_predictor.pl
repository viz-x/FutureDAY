/*  Enhanced Future Day Predictor (SWI-Prolog + XPCE GUI)
    Run with:
    swipl -s future_day_predictor.pl -g main
*/
:- use_module(library(pce)).
:- use_module(library(date)).

%% -------- weekday mapping --------
weekday_name(1, monday).
weekday_name(2, tuesday).
weekday_name(3, wednesday).
weekday_name(4, thursday).
weekday_name(5, friday).
weekday_name(6, saturday).
weekday_name(7, sunday).

%% -------- date math --------
future_date_from(date(Y,M,D), OffsetDays, date(FY,FM,FD), Weekday) :-
    date_time_stamp(date(Y,M,D,0,0,0,0,-,-), Stamp),
    OffsetStamp is Stamp + OffsetDays * 86400,
    stamp_date_time(OffsetStamp, date(FY,FM,FD,_,_,_,_,_,_), local),
    day_of_the_week(date(FY,FM,FD), Num),
    weekday_name(Num, Weekday).

parse_base_date("", Date) :-  % empty means today
    get_time(Now),
    stamp_date_time(Now, date(Y,M,D,_,_,_,_,_,_), local),
    Date = date(Y,M,D).

parse_base_date(Str, date(Y,M,D)) :-
    split_string(Str, "-", "", Parts),
    Parts = [SY,SM,SD],
    number_string(Y, SY),
    number_string(M, SM),
    number_string(D, SD),
    Y > 0,
    M >= 1, M =< 12,
    D >= 1, D =< 31,
    catch(date_time_stamp(date(Y,M,D,0,0,0,0,-,-), _), _, fail).

%% Calculate days between two dates
days_between(date(Y1,M1,D1), date(Y2,M2,D2), Days) :-
    date_time_stamp(date(Y1,M1,D1,0,0,0,0,-,-), S1),
    date_time_stamp(date(Y2,M2,D2,0,0,0,0,-,-), S2),
    Days is round((S2 - S1) / 86400).

%% -------- GUI callbacks --------
fill_today(Field) :-
    get_time(Now),
    stamp_date_time(Now, date(Y,M,D,_,_,_,_,_,_), local),
    format(atom(Str), '~d-~02d-~02d', [Y,M,D]),
    send(Field, selection, Str).

predict(TodayField, DaysField, ResultLabel) :-
    get(TodayField, selection, Base0),
    ( Base0 == @nil -> BaseStr = "" ; BaseStr = Base0 ),
    get(DaysField, selection, Offset0),
    % Convert atom/string to number if needed
    ( atom(Offset0) -> atom_number(Offset0, Offset) ; Offset = Offset0 ),
    ( integer(Offset) ->
        ( catch(parse_base_date(BaseStr, Date), _, fail) ->
            Date = date(Y,M,D),
            ( Offset >= 0 ->
                future_date_from(Date, Offset, date(FY,FM,FD), DayName),
                upcase_atom(DayName, DayNameUpper),
                days_between(date(Y,M,D), date(FY,FM,FD), ActualDays),
                Weeks is ActualDays // 7,
                RemDays is ActualDays mod 7,
                ( Weeks > 0 ->
                    ( RemDays > 0 ->
                        format(atom(TimeStr), '(~d weeks + ~d days)', [Weeks, RemDays])
                    ; TimeStr = '(exactly)'
                    )
                ; TimeStr = ''
                ),
                format(atom(Result), 'Result: ~d-~02d-~02d is a ~w ~w',
                       [FY,FM,FD,DayNameUpper,TimeStr])
            ; Result = 'Error: Days must be non-negative'
            )
        ; Result = 'Error: Invalid date format. Use YYYY-MM-DD'
        )
    ; Result = 'Error: Days must be a number'
    ),
    send(ResultLabel, selection, Result).

%% -------- GUI --------
create_gui :-
    new(Window, dialog('Future Day Predictor')),
    send(Window, size, size(450, 280)),
    send(Window, append, new(_, label(title, 'Enter a starting date and days to add:'))),
    send(Window, append, new(_, label(space1, ''))),
    new(BaseField, text_item('Base Date (YYYY-MM-DD)')),
    send(BaseField, length, 25),
    send(Window, append, BaseField),
    send(Window, append, button('Use Today', message(@prolog, fill_today, BaseField))),
    send(Window, append, new(_, label(space2, ''))),
    send(Window, append, new(DaysField, int_item('Days to Add', 1))),
    new(ButtonBox, dialog_group(buttons, group)),
    send(ButtonBox, append, button('Tomorrow', message(DaysField, selection, 1))),
    send(ButtonBox, append, button('Week', message(DaysField, selection, 7))),
    send(ButtonBox, append, button('Month', message(DaysField, selection, 30))),
    send(ButtonBox, append, button('Year', message(DaysField, selection, 365))),
    send(Window, append, ButtonBox),
    send(Window, append, new(_, label(space3, ''))),
    send(Window, append, new(Result, label(result, 'Click Calculate to see result'))),
    send(Result, font, font(helvetica, bold, 12)),
    send(Window, append, new(_, label(space4, ''))),
    send(Window, append, button('Calculate', message(@prolog, predict, BaseField, DaysField, Result))),
    fill_today(BaseField),
    send(Window, open_centered).

%% -------- entry point --------
main :-
    create_gui.
