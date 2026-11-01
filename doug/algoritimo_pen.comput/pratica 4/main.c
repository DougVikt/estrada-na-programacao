
#include <stdio.h>

// estrutura base
struct album{
    char musica[40];
    int quant_reproduzidas;
};

int main()
{
    // estrutura de armazenamento
    struct album caetanoVeloso[10]= {
        {"Baby" , 123},
        {"Odara", 345},
        {"Reconvexo" , 5},
        {"Tropicália" ,6},
        {"Oração ao Tempo", 10},
        {"Sampa", 15},
        {"O Leãozinho", 18},
        {"Você É Linda", 67},
        {"Alegria, Alegria" , 12},
        {"Sozinho",139},
    };
    
    // Algoritmo Bubble Sort para ordenar em ordem crescente
    for (int i = 0; i < 9; i++) {
        for (int j = 0; j < 9 - i; j++) {
            // Se o elemento atual for maior que o próximo, eles trocam de lugar
            if (caetanoVeloso[j].quant_reproduzidas > caetanoVeloso[j + 1].quant_reproduzidas) {
                struct album temp = caetanoVeloso[j];
                caetanoVeloso[j] = caetanoVeloso[j + 1];
                caetanoVeloso[j + 1] = temp;
            }
        }
    }

    // Exibição dos dados ordenados
    for (int i = 0; i <= 9; i++) {
        printf("nome da musica : %s - quant.reproduzidas %d milhões \n", caetanoVeloso[i].musica, caetanoVeloso[i].quant_reproduzidas);
    }


    return 0;
}
