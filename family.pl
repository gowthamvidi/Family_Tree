% ============================
% Family Tree – Auto-run version (SWI-Prolog)
% Works on Tutorialspoint / JDoodle / local SWI
% ============================

% ----- Basic Facts -----
parent(john,  alice).
parent(mary,  alice).
parent(john,  bob).
parent(mary,  bob).

parent(alice, emma).
parent(alice, ethan).
parent(rahul, emma).
parent(rahul, ethan).

parent(bob,   zara).
parent(nina,  zara).

male(john).   male(bob).   male(rahul).   male(ethan).
female(mary). female(alice). female(nina). female(emma). female(zara).

% ----- Derived Basics -----
mother(M,C) :- parent(M,C), female(M).
father(F,C) :- parent(F,C), male(F).
child(C,P)  :- parent(P,C).

% Sibling: share at least one parent, not the same person
sibling(X,Y) :-
    parent(P, X),
    parent(P, Y),
    X \= Y.

brother(B,S) :- sibling(B,S), male(B).
sister(S,B)  :- sibling(S,B), female(S).

% ----- Ancestor / Descendant (clean recursive definition) -----
ancestor(A,D) :- parent(A,D).
ancestor(A,D) :- parent(A,X), ancestor(X,D).

descendant(D,A) :- ancestor(A,D).

% Grandparent via two parent steps
grandparent(G,C) :- parent(G,P), parent(P,C).
grandfather(G,C) :- grandparent(G,C), male(G).
grandmother(G,C) :- grandparent(G,C), female(G).

% Cousin: parents are siblings (exclude identical people)
cousin(X,Y) :-
    parent(PX,X),
    parent(PY,Y),
    sibling(PX,PY),
    X \= Y.

% ----- Convenience helpers to collect results as lists -----
safe_setof(Template, Goal, List) :-
    setof(Template, Goal, List), !;
    List = [].

% Pretty-print
print_list(Label, List) :-
    format("~w: ~w~n", [Label, List]).

print_bool(Label, Goal) :-
    (   call(Goal)
    ->  format("~w: true~n", [Label])
    ;   format("~w: false~n", [Label])
    ).

% ----- Main: auto-run sample queries & print results -----
main :-
    % Lists
    safe_setof(C, child(C, john), KidsJohn),
    print_list("Children of john", KidsJohn),

    safe_setof(S, sibling(alice, S), SibsAlice),
    print_list("Siblings of alice", SibsAlice),

    safe_setof(D, descendant(D, mary), DescMary),
    print_list("All descendants of mary", DescMary),

    % Booleans
    print_bool("Is emma a cousin of zara", cousin(emma, zara)),
    print_bool("Is john a grandparent of emma", grandparent(john, emma)),

    halt.

:- initialization(main).
