#include <fstream>
#include <sstream>
#include <stdio.h>
#include <stdlib.h>
#include <cmath>
#include <iomanip>
#include <iostream>
#include <string>
#include <vector>
using namespace std;

#define PI 3.14159265
#define E  2.7182818284590452354

// +--------------------------------------------------------------------------+
// +--------------------------------------------------------------------------+
inline float f(float x);
void Integracao_Tercosimpson_Repetida(void);
void Integracao_Trapezio_Repetida(void);
int zeros_funcoes_secante(void);
void zeros_funcoes_bisseccao(void);
void zeros_funcoes_falsaposicao(void);
void zeros_funcoes_newton(void);
void Interpolacao_Lagrange(void);
void Interpolacao_Newton(void);

// +--------------------------------------------------------------------------+
// | Mensagem de erro. Mostrada se a opcao do menu nao existe.                |
// +--------------------------------------------------------------------------+
void Msg_de_Erro(void) {
	cout << "A opcao escolhida nao existe ou \n"
		"ainda nao foi implementada!\n\n\n";

	return;
}
//------------------------------------------------------------------------------
//Inst�ncia a Matriz de coeficientes "A" em A.x=b...
float **Matriz(int len) {

	int i, j;
	float **a;
	a = (float**)malloc(len * sizeof(float*));
	for (i = 0; i < len; i++)  a[i] = (float*)malloc(len * sizeof(float));
	//Escreve_MatrizA(a, len);
	cout << "   Entre com os coeficientes de A:  ";
	for (i = 0; i < len; i++) {
		cout << endl;
		for (j = 0; j < len; j++) {
			cout << "   a[" << i + 1 << "][" << j + 1 << "]= ";
			cin >> a[i][j];
		}
	}
	return a;
}
//------------------------------------------------------------------------------
// Sistemas Lineares: Gauss - Siedel                                        
void SL_gauss_siedel(float **A, float *B, float *&X, float eps, int dim) {

	int i, j, niter = 0;
	float num, den;
	float* Y = new float[dim];

	do {
		num = 0.0;
		den = 0.0;

		for (i = 0; i < dim; i++) {
			Y[i] = 0;
			for (j = 0; j < dim; j++) {
				if (i != j)
					Y[i] = Y[i] + A[i][j] * X[j];
			}
			Y[i] = 1 / A[i][i] * (B[i] - Y[i]);
			if (num < fabs(Y[i] - X[i]))		num = fabs(Y[i] - X[i]);

			if (den < Y[i])			den = fabs(Y[i]);
			X[i] = Y[i];
		}
		niter += 1;
		cout << "Iteracao:  k =" << niter << endl;
		for (i = 0; i<dim; i++) cout << setprecision(6) << "     x" << i + 1 << "(" << niter << ")= " << X[i] << endl;
		cout << setprecision(6) << "     Teste de Parada: erro =  " << num / den << endl;

	} while ((num / den) > eps);
}// X tem todos os resultados;

 //------------------------------------------------------------------------------
 // Sistemas Lineares: Fun��es do M�todo Gauss-Jacobi                        
float Subtratorio(float **A, float *X1, int lin, int n) {
	float total = 0;
	for (int i = 0; i<n; i++)
		if (i != lin) total -= X1[i] * A[lin][i];
	return total;
}
//------------------------------------------------------------------------------
float max(float* X1, int n) {
	float max = fabs(X1[0]);
	for (int i = 0; i<n; i++)
		if (fabs(X1[i])>max) max = fabs(X1[i]);
	return max;
}
//------------------------------------------------------------------------------
float* diferenca(float *X, float *Y, int n) {
	float* dif = new float[n];
	for (int i = 0; i<n; i++)
		dif[i] = X[i] - Y[i];
	return dif;
}
//------------------------------------------------------------------------------
void escreve(float *X1, int iteracao, int len) {

	cout << "Iteracao = " << iteracao << endl;
	for (int i = 0; i<len; i++)
		cout << setprecision(6) << "x_" << i + 1 << "(" << iteracao << ") =  " << X1[i] << " " << endl;
	cout << endl;
}
//------------------------------------------------------------------------------
void copy(float *X1, float *X2, int len) {

	for (int i = 0; i<len; i++)    X1[i] = X2[i];
}
//------------------------------------------------------------------------------
//Fun��o Principal do M�todo Gauss - Jacobi 
//void Jacobi(float **A, float *B,float *X, int len, float erro){
void Gauss_Jacobi(void) {

	float **A, *B, *X;
	float* X1, erro;
	int iteracao = 0, len, i;

	cout << "Metodo iterativo de Gaus-Jacobi" << endl;
	cout << endl << "Entre com a dimensao da matriz A: ";
	cin >> len;
	A = Matriz(len);
	B = new float[len];
	cout << "Entre com os coeficientes de B: " << endl;
	for (i = 0; i < len; i++) {
		cout << "   b[" << i << "]= ";
		cin >> B[i];
	}
	X = new float[len];
	cout << "Entre com X(0): " << endl;//Aproxima��o inicial...
	for (i = 0; i < len; i++) {
		cout << "   X[" << i << "]= ";
		cin >> X[i];
	}
	cout << endl << "Entre com o erro:  ";
	cin >> erro;
	cout << endl;
	X1 = new float[len];
	while (true) {
		iteracao++;
		for (int i = 0; i<len; i++)
			X1[i] = (B[i] + Subtratorio(A, X, i, len)) / A[i][i];
		escreve(X1, iteracao, len);
		cout << setprecision(6) << "erro: " << max(diferenca(X, X1, len), len) / max(X1, len) << endl;
		if ((max(diferenca(X, X1, len), len) / max(X1, len)) < erro)		break;
		copy(X, X1, len);
	}
	cout << "\nA solucao aproximada X do sistema eh: " << endl;
	escreve(X1, iteracao, len);
	delete A;
	delete B;
	delete X;
}

//------------------------------------------------------------------------------
//Fun��o Principal do M�todo Gauss - Seidel 
void Seidel(float **A, float *B, float *X, int len, float erro) {

	float* X1 = new float[len];
	float* X0 = new float[len];
	int iteracao = 0;
	copy(X0, X, len);
	while (true) {
		for (int i = 0; i<len; i++) {
			//cout<<"X0["<<i<<"]= "<<X0[i]<<endl; 
			X1[i] = (B[i] + Subtratorio(A, X0, i, len)) / A[i][i];
			X0[i] = X1[i];
			//cout<<"X0["<<i<<"]= "<<X0[i]<<endl; 
		}
		escreve(X1, ++iteracao, len);
		cout << setprecision(6) << "erro: " << max(diferenca(X, X1, len), len) / max(X1, len) << endl;
		if ((max(diferenca(X1, X, len), len) / max(X1, len)) < erro)
			break;
		copy(X, X1, len);
	}
}
//------------------------------------------------------------------------------
// Sistemas Lineares: Resolve: A*X = B                                      
void Resolve_Matriz_Triangular(float **A, float *B, float *&X, int dim) {
	int i, j;
	float soma;

	for (i = dim - 1; i >= 0; i--) {
		soma = 0;
		for (j = (i + 1); j < dim; j++) {
			soma = soma + A[i][j] * X[j];
		}
		X[i] = (B[i] - soma) / A[i][i];
	}
	// A matriz X possui o resultado
	return;
}

//------------------------------------------------------------------------------
// Sistemas Lineares: Pivoteamento Parcial...Resolve o sistema A.x=b utilizando  
// Elimina��o Gaussiana com estrat�gia de Pivoteamento Parcial...                                 
void Eliminacao_Gaussiana_PP(float **&A, float *&B, int dim) {

	int i, j, k, i_Max, continua = 1;
	float pivo, aux, max;

	for (k = 0; k < dim - 1; k++) {
		//etapa de pivoteamento parcial... 
		i_Max = k;
		max = fabs(A[k][k]);
		for (i = k; i < dim; i++) {
			if (fabs(A[i][k]) >= max) {
				i_Max = i;
				max = fabs(A[i][k]);
			}
		}
		if (max == 0) {
			continua = 0;
			cout << " candidatos p/ pivo todos nulos... ";
		}
		else {
			//Troca as linhas da matriz A
			for (j = k; j < dim; j++) {
				aux = A[k][j];
				A[k][j] = A[i_Max][j];
				A[i_Max][j] = aux;
			}
			//Troca as linhas da matriz B
			aux = B[k];
			B[k] = B[i_Max];
			B[i_Max] = aux;
		}
		if (continua) {
			for (i = k + 1; i < dim; i++) {
				pivo = A[i][k] / A[k][k];
				A[i][k] = 0;
				for (j = k + 1; j < dim; j++)
					A[i][j] = A[i][j] - pivo*A[k][j];
				B[i] = B[i] - pivo*B[k];
			}
		}
	}
	return;
}
//------------------------------------------------------------------------------
//Escreve a matriz de coef. "A" de A.x=b 
void Escreve_MatrizA(float **a, int dim) {
	int i, j;

	cout << "\t Coeficientes de A:  " << endl;
	for (i = 0; i < dim; i++) {
		for (j = 0; j < dim; j++) {
			cout << setw(6) << "\t a(" << i + 1 << ")(" << j + 1 << ")=" << a[i][j];
			if (j == (dim - 1)) cout << endl;
		}
	}
	cout << endl;
	return;
}
//-----------------------------------------------------------------------------
//Escreve o termo Independente "b" de A.x=b 
void Escreve_Matriz(float *a, int dim, char c) {

	int i;
	for (i = 0; i < dim; i++)
		cout << ((c == 'B') ? "\t B[" : "\t X[") << i + 1 << "]=" << a[i] << endl;
	cout << endl;
	return;
}
//---------------------------------------------------------------------------
//Sistemas Lineares: Eliminacao de Gauss..."sem" estrat�gia de pivoteamenteo parcial!                                  
void Eliminacao_Gaussiana() {

	int i, j, k, len;
	float **MatA, *B, *X, m;


	cout << "   Entre com a dimensao da matriz A: ";
	cin >> len;
	MatA = Matriz(len);
	Escreve_MatrizA(MatA, len);
	B = new float[len];
	cout << endl << "   Entre com os coeficientes de B: " << endl;
	for (i = 0; i < len; i++) {
		cout << "   b[" << i + 1 << "]= ";
		cin >> B[i];
	}
	X = new float[len];

	char c;
	cout << "   Eliminacao Gaussiana com pivoteamento parcial (y/n)? ";
	cin >> c;
	if (c == 'y')	Eliminacao_Gaussiana_PP(MatA, B, len); //Elimina��o de Gauss com Pivoteamento Parcial...     
	else {
		//Elimina��o de Gauss sem Pivoteamento Parcial...
		//Transforma 'MatA' em uma matriz triangular... 
		for (k = 0; k < len - 1; k++) {
			// loop da linha
			for (i = k + 1; i < len; i++) {
				m = MatA[i][k] / MatA[k][k];
				MatA[i][k] = 0;
				// loop da coluna
				for (j = k + 1; j < len; j++)
					MatA[i][j] = MatA[i][j] - m*MatA[k][j];
				B[i] = B[i] - m*B[k];
			}
		}
	}
	cout << "\tMatriz Triangular A: " << endl;
	Escreve_MatrizA(MatA, len);
	cout << "\tMatriz B: " << endl;
	Escreve_Matriz(B, len, 'B');
	Resolve_Matriz_Triangular(MatA, B, X, len);
	cout << "\tMatriz X: " << endl;
	Escreve_Matriz(X, len, 'X');

	delete MatA;
	delete B;
	delete X;
}
//---------------------------------------------------------------------------
void Gauss_Siedel(void) {

	int i, len;
	float **MatA, *B, *X, erro;

	cout << "Metodo de Gauss-Siedel" << endl;
	cout << endl << "Entre com a dimensao da matriz A: ";
	cin >> len;

	MatA = Matriz(len);
	B = new float[len];
	cout << "Entre com os coeficientes de B: " << endl;
	for (i = 0; i < len; i++) {
		cout << "   b[" << i + 1 << "]= ";
		cin >> B[i];
	}
	X = new float[len + 1];
	cout << "\n Entre com X(0): " << endl;//Aproxima��o inicial...
	for (i = 0; i < len; i++) {
		cout << "   x[" << i + 1 << "]= ";
		cin >> X[i];
	}
	cout << endl << "Entre com o erro:  ";
	cin >> erro;
	cout << endl;
	//Escreve_MatrizA(MatA, len);
	SL_gauss_siedel(MatA, B, X, erro, len);
	//Seidel(MatA,B,X,len,erro);

	delete MatA;
	delete B;
	delete X;
}

// +--------------------------------------------------------------------------+
// | Toda a estrutura do menu                                                 |
// +--------------------------------------------------------------------------+
void menu(void) {

	cout << "\n\n**********************************************************************" << endl;
	printf("\n ALGORITMOS DE \"CALCULO NUMERICO\" \n\n");
	//cout<<"ALGORITMOS DE CALCULO NUMERICO"<< endl << endl;

	printf("ZEROS DE FUNCOES\n");
	printf("\t 1 - Metodo da Bisseccao\n");
	printf("\t 2 - Metodo da Falsa Posicao\n");
	printf("\t 3 - Metodo de Newton\n");
	printf("\t 4 - Metodo da Secante\n");
	printf("SISTEMAS LINEARES\n");
	printf("\t 5 - Eliminacao de Gauss (com ou sem Pivoteamento Parcial)\n");
	printf("\t 6 - Metodo de Gauss-Jacobi\n");
	printf("\t 7 - Metodo de Gauss-Siedel\n\n");
	printf("INTERPOLACAO\n");
	printf("\t 8 - Polinomio de interpolacao de Lagrange\n");
	printf("\t 9 - Polinomio de interpolacao de Newton\n\n");
	printf("INTEGRACAO\n");
	printf("\t10 - Regra dos Trapezios Repetida\n");
	printf("\t11 - Regra 1/3 de Simpson Repetida\n\n");
	printf("SAIR DO PROGRAMA\n");
	printf("\t 0 - Sair.\n\n");
	cout << "************************************************************************" << endl;
	return;
}
int main(int argc, char *argv[]) 
{

	int comando;

	do {
		menu();
		cout << "\n>>Escolha uma opcao (Tecle '0' p/ Sair): ";
		cin >> comando;
		switch (comando) {
		case 1:
			zeros_funcoes_bisseccao();
			break;
		case 2:
			zeros_funcoes_falsaposicao();
			break;
		case 3:
			zeros_funcoes_newton();
			break;
		case 4:
			zeros_funcoes_secante();
			break;
		case 5:
			Eliminacao_Gaussiana();
			break;
		case 6:
			Gauss_Jacobi();
			break;
		case 7:
			Gauss_Siedel();
			break;
		case 8:
			Interpolacao_Lagrange();
			break;
		case 9:
			Interpolacao_Newton();
			break;
		case 10:
			Integracao_Trapezio_Repetida();
			break;
		case 11:
			Integracao_Tercosimpson_Repetida();
			break;
		case 0:
			break;

		default: Msg_de_Erro();
		}
	} while (comando != 0);
	//limpa o buffer do teclado (entrada)
	fflush(stdin);

	return 0;
}
// +--------------------------------------------------------------------------+
// | Integracao: 1/3 de Simpson Repetida (Integrais Definidas)                |
// +--------------------------------------------------------------------------+
void Integracao_Tercosimpson_Repetida() {

	string resp;
	int i, n;
	float a, b, x, h, r, SomaPares, SomaImpares;

	cout << "\n Regra 1/3 de Simpson Repetida:" << endl;
	
	cout << "A funcao eh conhecida? (s/n)";
	cin >> resp;
	if (resp == "s") {
		do {
			cout << "\nEntre com o n. de Intervalos:  ";
			cin >> n;
			if (n <= 0) {
				cout << "N� de intervalos invalido...";
				continue;
			}
			cout << "Entre com o extremo inferior (x_0): ";
			cin >> a;
			cout << "Entre com o extremo superior (x_n): ";
			cin >> b;
			if (a > b) {
				cout << "'a' deve ser menor do que 'b'...";
				continue;
			}
		} while (n <= 0 || a > b);
	}
	//O n� de intervalos deve ser par (n = 2k)!
	if (n % 2 != 0)		n++;

	SomaPares = 0;
	SomaImpares = 0;
	if (resp == "s") {
		h = (b - a) / n;
		x = a + h;
		for (i = 1; i < n; i++) {
			if (i % 2 == 0)
				SomaPares += f(x);
			else
				SomaImpares += f(x);
			x += h;
		}
		r = h / 3 * (f(a) + f(b) + 4 * SomaImpares + 2 * SomaPares);
	}
	else {
		double x_i, y_i;

		ifstream    entrada("Tabela_Simpson.txt");
		if (!entrada) {
			cout << "Arquivo n�o pode ser aberto!" << endl;
			exit(1);
		}
		vector<double> x, y;
		cout << "\nFazendo a leitura dos dados..." << endl;
		//cout << "Numero de pares ordenados = " << n << "\n\n";
		n = 0;
		while(entrada >> x_i >> y_i){
			x.push_back(x_i);
			y.push_back(y_i);
			cout << setw(10) << x_i << setw(10) << y_i << "\n";
			n++;
		};
		entrada.close();
		h = (x.back() - x.front()) / (n - 1);
		for (i = 1; i < x.size(); i++) {
			if (i % 2 == 0)
				SomaPares += y[i];
			else
				SomaImpares += y[i];
		}
		r = h / 3 * (y.front() + y.back() + 4 * SomaImpares + 2 * SomaPares);

	}
	cout << "\nO resultado da integral de f eh: " << setprecision(10) << r;
}

// +--------------------------------------------------------------------------+
// |          Integracao: Regra dos Trapezios Repetida                        |
// +--------------------------------------------------------------------------+
void Integracao_Trapezio_Repetida() {

	int i, n;
	float h, x, r, soma, a, b;

	cout << "\nEntre com o n. de Intervalos: ";
	cin >> n;
	if (n == 0) {
		cout << "Divisao por ZERO...";
		return;
	}
	if (n < 0) {
		cout << "Intervalo Invalido...";
		return;
	}
	cout << "Entre com o extremo inferior (x_0): ";
	cin >> a;
	cout << "Entre com o extremo superior (x_n): ";
	cin >> b;

	h = (b - a) / n;
	x = a + h;
	soma = 0;
	for (i = 1; i < n; i++) {
		soma += f(x);
		x += h;
	}
	r = h * ((f(a) + f(b)) / 2 + soma);
	cout << "\n\n O resultado da integral de f eh:   " << setprecision(10) << r;
}
// +--------------------------------------------------------------------------+
// | Zeros de Funcoes : Metodo da Secante                                     |
// +--------------------------------------------------------------------------+
//Esta fun��o serve para outros algoritmos: Bissec��o, Secantes e Integra��o Num�rica...
inline float f(float x) 
{ 

	return (sqrt(x)-5*pow(E,-x));
}
float fsecante(float x0, float x1) 
{

	float g, w;
	float result;

	g = (x0*f(x1)) - (x1*f(x0));
	w = f(x1) - f(x0);
	result = g / w;
	return result;

}
float Secante(float x0, float x1, float precisao, int &k, ofstream &saida) 
{  

	float z;

	z = fsecante(x0, x1);
	if (fabs(f(z)) < precisao)
	{
		cout.setf(ios::fixed); // Escreve o n�mero no formato decimal...  
		cout << "\nIteracao: " << k + 1 << endl;
		cout << "\nX_" << k << "= " << x0 << ";     X_" << k + 1 << "= " << x1 << endl;
		cout << "\n X_" << k + 2 << "= " << z << endl;
		cout << "\n TP: |f(x_" << k + 2 << ")|= " << fabs(f(z)) << endl;
		saida << "\nIteracao: " << k + 1 << endl;
		saida << "\nX_" << k << "= " << x0 << ";     X_" << k + 1 << "= " << x1 << endl;
		saida << "\n X_" << k + 2 << "= " << z << endl;
		saida << "\n TP: |f(x_" << k + 2 << ")|= " << fabs(f(z)) << endl;
	}
	else
	{
		while (fabs(f(z)) > precisao)
		{
			z = fsecante(x0, x1);
			k = k + 1;
			cout.setf(ios::fixed);
			cout << "\nIteracao: " << k << endl;
			cout << "\nX_" << k - 1 << "= " << x0 << ";     X_" << k << "= " << x1 << endl;
			cout << "\n X_" << k + 1 << "= " << z << endl;
			cout << "\n TP: |f(x_" << k + 1 << ")|= " << fabs(f(z)) << endl;
			saida << "\nIteracao: " << k << endl;
			saida << "\nX_" << k - 1 << "= " << x0 << ";     X_" << k << "= " << x1 << endl;
			saida << "\n X_" << k + 1 << "= " << z << endl;
			saida << "\n TP: |f(x_" << k + 1 << ")|= " << fabs(f(z)) << endl;
			x0 = x1;
			x1 = z;
		}
	}
	return z;
}
int zeros_funcoes_secante(void) 
{

	int k = 0;
	float raiz, a, b, erro;
	cout << "Metodo das Secantes\n\n";

	//Se quiser sobrescrever o arquivo, remova o comando "ios::app"
	ofstream    saida("Saida_Secantes.txt", ios::out);
	if (!saida) {
		cout << "Arquivo nao pode ser aberto.\n";
		exit(1);
	}
	/* Coleta de dados */
	do {
		cout << "Digite a primeira aproximacao_x0:  ";
		cin >> a;
		cout << "\nDigite a segunda aproximacao_x1:  ";
		cin >> b;
		cout << "\nDigite o valor admitido para o erro:  ";
		cin >> erro;
		if (a > b)  cout << "Voc� digitou errado os limites! Reiniciando...\n";
		else if (erro > (b - a))   cout << "O erro � maior que o intervalo! Reiniciando...\n";

	} while (a > b || erro > (b - a));

	raiz = Secante(a, b, erro, k, saida); //o par�metro k � passado por refer�ncia...
	cout << "\n\nA raiz aproximada eh X_" << k + 1 << "= " << raiz << endl;
	//getchar();
	return 0;
}
// +--------------------------------------------------------------------------+
// | Zeros de Funcoes : Metodo da Bisseccao                                   |
// |                    Eficiente para funcao de apenas uma raiz.             |
// +--------------------------------------------------------------------------+
void zeros_funcoes_bisseccao(void) 
{
	float a, b, x, amp;
	int k = 0;  //n� de iteracoes

	printf("\tZeros de Funcoes - Metodo da Bisseccao\n\n");

	//Se quiser sobrescrever o arquivo, remova o comando "ios::app"
	ofstream    saida("Saida_Bisseccao.txt", ios::out);
	if (!saida){
	cout << "Arquivo n�o pode ser aberto.\n";
	exit(1);
	}
	saida << "\tZeros de Funcoes - Metodo da Bisseccao\n\n";
	do 
	{
		printf("\tEntre com a0: ");
		scanf("%f", &a);

		printf("\tEntre com b0: ");
		scanf("%f", &b);

		printf("\tPrecisao: ");
		scanf("%f", &amp);

		if (a > b)	cout << "\n\tVoce digitou errado os limites! Reiniciando..." << endl;

		else if (amp > (b - a))  cout << "\tO erro eh maior que o intervalo! Reiniciando..." << endl;

		else if ((f(a)*f(b)) > 0)  cout << "\tNao existe raiz neste intervalo! Reiniciando..." << endl;

	} while (a > b || amp > (b - a) || (f(a)*f(b)) > 0);

	if ((b - a) < amp) {
		//escolhe para x o ponto m�dio do intervalo [a, b] e sai
		x = (a + b) / 2;
	}
	else 
	{
		do 
		{
			k++;
			x = (a + b) / 2;
			if ((f(a) * f(x)) > 0)
				a = x;
			else
				b = x;

			printf("\nIteracao: %d\n", k);
			printf("\n X%d = %.20f", k, x);
			printf("\n erro = %.20f\n", fabs(b - a));

			//Escreve no arquivo 'Saida_Bisseccao.txt'
			saida << "\nIteracao: " << k << endl;
			saida << "X" << k << "= " << x << endl;
			saida << "Erro= " << fabs(b - a) << endl << endl;
		} while ((b - a) > amp);
	}
	cout << "\n a= " << a << " ; b= " << b << endl;
	cout << "Raiz aproximada, obtida fazendo x = (a + b)/2 na ultima iter.: " << setprecision(15) << (a + b) / 2 << endl;
	cout << "Iteracoes: " << k << endl;

	saida << "Raiz aproximada, obtida fazendo x = (a + b)/2 na ultima iter.: " << setprecision(15) << x << endl;
	saida << "Iteracoes: " << k << endl;
	saida.close();

	return;
}
// +--------------------------------------------------------------------------+
// | Zeros de Funcoes : Metodo da Falsa Posicao                               |
// +--------------------------------------------------------------------------+
void zeros_funcoes_falsaposicao(void){

	float a, b, x, amp;
	int k = 0;  //n� de iteracoes

	printf("\tZeros de Funcoes - Metodo da Falsa Posicao\n\n");

	//Se quiser sobrescrever o arquivo, remova o comando "ios::app"
	ofstream    saida("Saida_FalsaPosi��o.txt", ios::out);
	if (!saida){
	cout << "Arquivo n�o pode ser aberto.\n";
	exit(1);
	}
	saida << "\tZeros de Funcoes - Metodo da Falsa Posicao\n\n";

	do {
		printf("\tEntre com a0: ");
		scanf("%f", &a);

		printf("\tEntre com b0: ");
		scanf("%f", &b);

		printf("\tPrecisao: ");
		scanf("%f", &amp);

		if (a > b)	cout << "\nVoce digitou errado os limites! Reiniciando..." << endl;

		else if (amp > (b - a))  cout << "O erro eh maior que o intervalo! Reiniciando..." << endl;

		else if ((f(a)*f(b)) > 0)  cout << "Nao existe raiz neste intervalo! Reiniciando..." << endl;

	} while (a > b || amp > (b - a) || (f(a)*f(b)) > 0);

	if ((b - a) < amp) {
		//escolhe para x o ponto m�dio do intervalo [a, b] e sai
		x = (a*f(b) - b*f(a)) / (f(b) - f(a));
	}
	else {
		do {
			k++;
			x = (a*f(b) - b*f(a)) / (f(b) - f(a));
			if ((f(a) * f(x)) > 0)
				a = x;
			else
				b = x;

			//printf("\nIteracao: %d\n", k);
			//printf("\n X%d = %.20f", k, x);
			//printf("\n erro = %.20f\n", fabs(b - a));
			cout << "\nIteracao: " << k << endl;
			cout << "\n X_" << k << "= " << x;
			cout << "\n erro = " << fabs(b - a) << endl;

			//Escreve no arquivo 'Saida_Bisseccao.txt'
			saida << "\nIteracao: " << k << endl;
			saida << "X" << k << "= " << x << endl;
			saida << "Erro= " << fabs(b - a) << endl << endl;
		} while ((b - a) > amp);
	}
	cout << "\n a= " << a << " ; b= " << b << endl;
	cout << "Raiz aproximada, obtida fazendo x = (a*f(b) - b*f(a)) / (f(b) - f(a)) na ultima iter.: " << setprecision(15) << (a*f(b) - b*f(a)) / (f(b) - f(a)) << endl;
	cout << "Iteracoes: " << k << endl;

	saida << "Raiz aproximada, obtida fazendo x = (a*f(b) - b*f(a)) / (f(b) - f(a)) na ultima iter.: " << setprecision(15) << (a*f(b) - b*f(a)) / (f(b) - f(a)) << endl;
	saida << "Iteracoes: " << k << endl;
	saida.close();

	return;
}
// +--------------------------------------------------------------------------+
// |               Zeros de Funcoes : Metodo de Newton-Raphson                |
// +--------------------------------------------------------------------------+
double funcao(double x)
{

	double resultado;

	resultado = sqrt(x)-5*pow(E,-x);

	return resultado;
}
double derivada(double x) 
{

	double resultado;
	
	resultado = (1/2*pow(x,-1/2)+5*pow(E,-x));

	return resultado;
}
void zeros_funcoes_newton(void) 
{

	double erro;         // Erro m�ximo admitido 
	double erro_iterado; // erro a cada itera��o
	double x0;           // Valor anterior de xn
	double xn;           // Vari�vel onde se armazena o resultado das itera��es 
	int n = 1;           // Indicador de incremento

	//Se quiser sobrescrever o arquivo, remova o comando "ios::app"
	ofstream    saida("Saida_Newton.txt", ios::app);
	if (!saida) {
		cout << "Arquivo n�o pode ser aberto.\n";
		exit(1);
	}
	saida << "\tZeros de Funcoes - Metodo de Newton Raphson\n\n";
	cout << "\tMetodo de Newton Raphson" << endl;
	cout << "\tDigite a aprox inicial:  ";
	cin >> x0;
	cout << endl << "\tDigite o valor admitido para o erro:  ";
	cin >> erro;
	/* Itera��es*/
	do 
	{
		xn = x0 - (funcao(x0) / derivada(x0)); /* Aplica��o da f�rmula */
		erro_iterado = fabs(funcao(xn));
		cout << "\n\n\tIteracao: " << n << endl;
		cout << setprecision(20);
		cout << "\tValores:  x(" << n << ")= " << xn << ";   erro= " << fixed << erro_iterado << endl;
		//Escreve no 'saida.txt'.
		saida << "\n\n\tIteracao: " << n << endl;
		saida << "\tValores:  x(" << n << ")= " << xn << ";   erro= " << fixed << erro_iterado << endl;

		x0 = xn;
		n = n + 1;

	} while (erro_iterado >= erro);
	cout << "\n\n\tA raiz procurada vale: " << xn << endl;
	saida << "\n\n\tA raiz procurada vale: " << xn << endl;
	getchar();
	return;
}
// OBS.: REMOVER O COMENT�RIO DESTA FUN��O, CASO ESTEJA USANDO O DevC++
//##################################################################
string to_string(double x)
{
	ostringstream oss;
	oss << x;
	return oss.str();
}
//************ALGORITMO DE INTERPOLA��O*****************************
void MultiplicaMonomios(int n, double *x, double *D) {

	vector<double> coef(n, 0.0);   //Auxilia guardando os coeficiente D[1], D[2], ..., D[n-2] 

								   //O vetor D[i] guarda os coeficientes do polin�mio do numerador:
								   //D[0]x^(n-1) + D[1]x^(n-2) + ... + D[n-2]x + D[n-1]
	D[0] = 1;//Fixo
	D[1] = -x[0];
	for (int i = 1; i < n; i++) { //n� de produtos = n� de fatores - 1 
		for (int k = 1; k <= i; k++) {
			coef[k] = D[k] + D[k - 1] * (-x[i]);
		}
		D[i + 1] = D[i] * (-x[i]);//Termo independente...

		for (int j = 1; j <= i; j++)			D[j] = coef[j];
	}
	coef.clear();
}
//////////////////////////////////////////////////////////////////////////////////////////////////////////
void Interpolacao_Lagrange() {

	int n, i, j, k;
	double *x, *xp, *f, *L, *D, produto, *P;

	cout << "\nPOLINOMIO DE INTERPOLACAO DE LAGRANGE\n\n";

	ifstream fin("DadosInterp.txt");
	if (!fin) {
		cout << "Arquivo n�o pode ser aberto\n";
		exit(1);
	}
	fin >> n;//L� o n. de n�s da tabela
	x = new double[n], xp = new double[n - 1], f = new double[n];
	L = new double[n], D = new double[n], P = new double[n];

	cout << "\nFazendo a leitura dos dados..." << endl;
	cout << "Numero de pares ordenados = " << n << "\n\n";
	cout << setw(10) << "x" << setw(10) << "f(x)" << endl;
	for (i = 0; i < n; i++) {
		fin >> x[i] >> f[i];
		cout << setw(10) << x[i] << setw(10) << f[i] << "\n";
	}
	fin.close();

	cout << endl;
	for (k = 0; k < n; k++) {
		produto = 1;
		for (i = 0; i < n; i++) {
			if (i != k) produto = produto * (x[k] - x[i]);
		}
		L[k] = f[k] / produto;
	}
	cout.precision(4);
	//cout << "Coeficientes de interpolacao de Lagrange\n\n";
	for (i = 0; i < n; i++) {
		P[i] = 0;
		//cout << "L(" << n - i - 1 << ") = " << setw(4) << L[i] << endl;
	}
	cout << endl;
	for (k = 0; k < n; k++) {
		j = 0;
		for (i = 0; i < n; i++) {
			D[i] = 0;
			if (i != k) {
				xp[j] = x[i];
				j += 1;
			}
		}
		//Calcula os coeficiente de cada termo do polin�mio do numerador de L_k(x), resultante da multiplica��o dos (n-1) fatores!
		MultiplicaMonomios(n - 1, xp, D);
		for (i = 0; i < n; i++)
			P[i] = P[i] + L[k] * D[i];
	}
	//Imprime os coeficientes do polin�mio interpolador
	cout << "Polinomio Interpolador de Lagrange (grau " << n - 1 << ")\n\n";
	string str = "";
	for (i = 0; i < n; i++) {
		if ((n - i - 1) != 0)
            str = str + to_string_local(P[i]) + "x^" + to_string_local(n - i - 1) + (P[i + 1] >= 0 ? " + " : " ");
		else
            str = str + to_string_local(P[i]);
	}
	cout << "p(x) = " + str;

	//Avalia o polin�mio encontrado...
	string ch;
	double valor_x, P_x;
	do {
		P_x = 0;
		cout << "\n\nDeseja avaliar P(x) em algum valor? (s/n)  ";
		cin >> ch;
		if (ch == "s") {
			cout << "\nDigite o valor de x: ";
			cin >> valor_x;
			for (i = 0; i <= n - 1; i++)
				P_x += P[i] * pow(valor_x, n - 1 - i);
			cout.precision(8);
			cout << "\nP(" << valor_x << ")= " << P_x;
		}
	} while (ch != "n");
	delete[] D;
	delete[] x;
	delete[] xp;
	delete[] f;
	delete[] L;
	delete[] P;
	return;
}
//////////////////////////////////////////////////////////////////////////////////////////////////////////
void Interpolacao_Newton() {

	int i, j, n, ordem;

	cout << "\nPOLINOMIO DE INTERPOLACAO DE NEWTON\n";
	ifstream fin("DadosInterp.txt");
	if (!fin) {
		cout << "Arquivo n�o pode ser aberto\n";
		exit(1);
	}
	fin >> n;//L� o n. de n�s da tabela
	vector<float> x(n, 0.0);
	vector<float> y(n, 0.0);
	vector<vector<float> > p(n, vector<float>(n, 0.0));

	cout << "\nFazendo a leitura dos dados..." << endl;
	cout << "Numero de pares ordenados = " << n << endl;
	cout << setw(10) << "x" << setw(10) << "f(x)" << endl;
	for (i = 0; i < n; i++) {
		fin >> x[i] >> y[i];
		cout << setw(10) << x[i] << setw(10) << y[i] << "\n";
	}
	fin.close();

	//Determina��o da tabela de diferen�as divididas
	for (i = 0; i < n; i++)		p[i][0] = y[i];

	int linha = n, aux;
	for (ordem = 1; ordem < n; ordem++) {
		linha--;
		aux = ordem;
		for (i = 0; i < linha; i++) {
			p[i][ordem] = (p[i + 1][ordem - 1] - p[i][ordem - 1]) / (x[aux] - x[i]);
			aux++;
		}
	}
	ofstream saida;
	saida.open("DiferencasDivididas.txt");
	if (!saida) {
		saida << "Arquivo n�o pode ser aberto\n";
		exit(1);
	}
	cout << "\nTabela de diferencas divididas:";
	for (j = 0; j < n; j++) {
		for (i = 0; i < n - j; i++) {
			saida << "\nOrdem[" << j << "] linha[" << i << "] valor: " << p[i][j];
			//cout << "\nOrdem[" << j << "] linha[" << i << "] valor: " << p[i][j];
		}
	}
	saida.close();
	//Determina��o do polin�mio interpolador
	cout << "\n\nPolinomio de Newton:\n";
	string s;
	string str1 = "", str2 = "";
	for (ordem = 0; ordem < n - 1; ordem++) {
		str1 = "";
		for (i = 0; i < ordem + 1; i++) {
			if (x[i] >= 0)
				str1 = str1 + "(x - " + to_string(x[i]) + ")"; //o comando "to_string" converte um valor num�rico para string
			else
				str1 = str1 + "(x + " + to_string(x[i] * -1) + ")";
		}
		str2 = str2 + str1 + "(" + to_string(p[0][ordem + 1]) + ")";
		if (ordem < n - 2)
			str2 = str2 + " + ";
	}
	s = to_string(p[0][0]) + " + " + str2;
	cout << "p(x) = " + s;
	saida.open("Polinomio.txt");
	if (!saida) {
		cout << "Arquivo n�o pode ser aberto\n";
		exit(1);
	}
	saida << "p(x) = " + s;
	saida.close();

	//Avalia o polin�mio encontrado...
	string ch;
	double valor_x, P_x, Prod;
	do {
		P_x = y[0];
		Prod = 1;
		cout << "\n\nDeseja avaliar P(x) em algum valor? (s/n)  ";
		cin >> ch;
		if (ch == "s") {
			cout << "\nDigite o valor de x: ";
			cin >> valor_x;
			for (i = 0; i < n - 1; i++) {
				Prod *= (valor_x - x[i]);
				P_x += Prod * p[0][i + 1];
			}
			cout << "\nP(" << valor_x << ")= " << P_x;
		}
	} while (ch != "n");

	x.clear();
	y.clear();
	p.clear();
	return;
}
