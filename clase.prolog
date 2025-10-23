% soy un comentario
% base de conocimiento 
% hecho: esHumano
esHumano(socrates). 
esHumano(platon).
esHumano(alejandroMagno).
esHumano(messi).

% esHumano(Alguien) -> esMortal(Alguien)
% Esta forma de escribir las implicaciones, se llama Clausulas de Horn.
% Regla
% Relacion 
% Predicado
esMortal(Alguien) :- esHumano(Alguien).

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Ejemplo: Familia
% esPadreDe(padre, hijo)
% esPadreDe(homero, bart)
% esPadreDe(X, bart)
% esPadreDe(UnPadre =homero, bart)
esPadreDe(homero, bart).
esPadreDe(homero, lisa).

% esMadreDe(AlgunaMadre, bart)
% esMadreDe(OtraMadre, lisa),
esMadreDe(marge, bart).
esMadreDe(marge, lisa).
esMadreDe(marge, messi).


% esHermanoDe(bart, lisa).
% esHermanoDe(bart, bart).
% esHermanoDe(bart, bart)
esHermanoDe(Persona, OtraPersona) :- % caso misma madre
  Persona \= OtraPersona,
  esMadreDe(UnaMadre, Persona),
  esMadreDe(UnaMadre, OtraPersona). 

esHermanoDe(Persona, OtraPersona) :- % caso mismo padre
  Persona \= OtraPersona,
  esPadreDe(UnPadre, Persona), % unifica con el esPadreDe(X, bart)
  esPadreDe(UnPadre, OtraPersona). % esPadreDe(homero, bart)

