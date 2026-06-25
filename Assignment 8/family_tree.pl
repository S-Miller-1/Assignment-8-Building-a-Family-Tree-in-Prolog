/*
Assignment 8: Building a Family Tree in Prolog

This program defines a simple family tree using Prolog facts and rules.
It demonstrates logical inference through parent, grandparent, sibling,
cousin, and descendant relationships.
*/

% -----------------------------
% Basic Facts
% -----------------------------

% Gender facts
male(robert).
male(john).
male(kevin).
male(michael).
male(noah).

female(linda).
female(susan).
female(emily).
female(sarah).
female(ava).

% Parent facts
parent(robert, john).
parent(robert, susan).

parent(linda, john).
parent(linda, susan).

parent(john, kevin).
parent(john, emily).

parent(susan, michael).
parent(susan, sarah).

parent(kevin, ava).
parent(michael, noah).

% -----------------------------
% Derived Relationship Rules
% -----------------------------

% X is the child of Y if Y is the parent of X.
child(X, Y) :-
    parent(Y, X).

% X is the grandparent of Y if X is the parent of Z
% and Z is the parent of Y.
grandparent(X, Y) :-
    parent(X, Z),
    parent(Z, Y).

% X and Y are siblings if they share at least one parent
% and are not the same person.
sibling(X, Y) :-
    parent(P, X),
    parent(P, Y),
    X \= Y.

% X and Y are cousins if their parents are siblings.
cousin(X, Y) :-
    parent(P1, X),
    parent(P2, Y),
    sibling(P1, P2),
    X \= Y.

% X is a descendant of Y if Y is the parent of X.
descendant(X, Y) :-
    parent(Y, X).

% Recursive rule:
% X is a descendant of Y if Y is the parent of Z
% and X is a descendant of Z.
descendant(X, Y) :-
    parent(Y, Z),
    descendant(X, Z).

% -----------------------------
% Helper Query Rules
% -----------------------------

% Returns all children of a person.
children_of(Person, Children) :-
    findall(Child, parent(Person, Child), Children).

% Returns all siblings of a person.
siblings_of(Person, Siblings) :-
    setof(Sibling, sibling(Person, Sibling), Siblings).

% Returns all cousins of a person.
cousins_of(Person, Cousins) :-
    setof(Cousin, cousin(Person, Cousin), Cousins).

% Returns all descendants of a person.
descendants_of(Person, Descendants) :-
    setof(Descendant, descendant(Descendant, Person), Descendants).