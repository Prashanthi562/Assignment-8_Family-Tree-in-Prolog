% A family tree system was built using facts and rules in Prolog to denote the relationships between people. 
% Some basic relationships like parent and gender were defined, and logical rules were employed to infer and recursively generate grandparent, sibling, cousin and descendant relationships.

% BASIC FAMILY FACTS

% Defining parent relationships
parent(john, mary).
parent(john, david).

parent(mary, sophia).
parent(mary, james).

parent(david, robert).
parent(david, linda).

parent(robert, kevin).
parent(sophia, emma).

% Defining gender information
male(john).
male(david).
male(james).
male(robert).
male(kevin).

female(mary).
female(sophia).
female(linda).
female(emma).

% RULES FOR RELATIONSHIPS

% Deriving grandparent relationship using parent chain
grandparent(X, Y) :-
    parent(X, Z),
    parent(Z, Y).

% Finding siblings by sharing same parent
sibling(X, Y) :-
    parent(P, X),
    parent(P, Y),
    X \= Y.

% Finding cousins through sibling relationship of parents
cousin(X, Y) :-
    parent(P1, X),
    parent(P2, Y),
    sibling(P1, P2),
    X \= Y.

% Finding descendants using recursive parent relation
descendant(X, Y) :-
    parent(Y, X).

descendant(X, Y) :-
    parent(Z, X),
    descendant(Z, Y).

% Finding direct children of a person
children(X, Y) :-
    parent(X, Y).