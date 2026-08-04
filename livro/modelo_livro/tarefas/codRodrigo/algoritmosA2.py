import numpy as np
import matplotlib.pyplot as plt
import math
import sympy as sp
from sympy import sin, cos, tan, asin, acos, atan, sinh, cosh, tanh, exp, sqrt, log, Abs, pi, E
import re

# mapa seguro com funções do math (para uso em fallbacks com eval)
safe_math = {k: getattr(math, k) for k in dir(math) if not k.startswith("_")}

# Mapeamento padrão para uso com sympify (padroniza nomes de funções/constantes)
SYMPY_LOCALS = {
    'sin': sin, 'cos': cos, 'tan': tan,
    'asin': asin, 'acos': acos, 'atan': atan,
    'sinh': sinh, 'cosh': cosh, 'tanh': tanh,
    'exp': exp, 'sqrt': sqrt, 'log': log, 'abs': Abs,
    'pi': pi, 'e': E, 'E': E
}

def pedir_dados_edo():
    """Pede ao usuário os dados básicos para resolver uma EDO usando RK/Euler.
    Retorna um dicionário com keys: func_input, a, b, x0, y0, h, xn, solucao_exata (callable or None), sol_exata_expr
    As entradas solicitadas na ordem:
      - função f(x,y)
      - intervalo [a,b]
      - x0, y0
      - escolher inserir h ou m (m → h = (b-a)/m)
      - solução exata opcional
    """
    print("Digite a função f(x,y) em notação matemática simples:")
    print("Exemplo: y - x  (será interpretado como y - x)")
    func_input = input("f(x,y) = ").strip()

    print("\nIntervalo de integração [a,b]:")
    a = float(input("a = "))
    b = float(input("b = "))

    print("\nCondições iniciais:")
    x0 = float(input("x0 = "))
    y0 = float(input("y0 = "))

    # passo: h ou m
    while True:
        escolha = input("Deseja informar passo por h ou por número de subintervalos m? [h/m]: ").strip().lower()
        if escolha == 'h':
            try:
                h = float(input("h = "))
                m = None
                break
            except Exception:
                print("Valor de h inválido. Tente novamente.")
                continue
        elif escolha == 'm':
            try:
                m = int(input("m = "))
                if m <= 0:
                    print("m deve ser inteiro positivo. Tente novamente.")
                    continue
                h = (b - a) / m
                print(f"Calculado h = {h}")
                break
            except Exception:
                print("Valor de m inválido. Tente novamente.")
                continue
        else:
            print("Escolha inválida. Digite 'h' ou 'm'.")

    xn = b

    # solução exata opcional
    solucao_exata = None
    sol_exata_expr = ''
    s = input("Solução exata (y(x))? (pressione Enter se não houver): ").strip()
    if s:
        sol_exata_expr = s.replace(' ', '').replace('^', '**')
        try:
            x_sym = sp.symbols('x')
            # usar o mapeamento global `SYMPY_LOCALS` (define sin, cos, pi, e, etc.)
            expr_sol = sp.sympify(sol_exata_expr, locals=SYMPY_LOCALS)
            lam_sol = sp.lambdify(x_sym, expr_sol, modules=['numpy'])
            def solucao_exata(x):
                val = lam_sol(x)
                # tentar converter de numpy/sympy para float
                try:
                    return float(val)
                except Exception:
                    try:
                        return float(np.asarray(val).item())
                    except Exception:
                        return float(sp.N(val))
        except Exception:
            print("Expressão da solução exata inválida; ignorando solução exata.")
            sol_exata_expr = ''
            solucao_exata = None

    return {
        'func_input': func_input,
        'a': a,
        'b': b,
        'x0': x0,
        'y0': y0,
        'h': h,
        'm': m if 'm' in locals() else None,
        'xn': xn,
        'solucao_exata': solucao_exata if 'solucao_exata' in locals() and sol_exata_expr else None,
        'sol_exata_expr': sol_exata_expr,
    }


def passos_edo(a, b, x0, h=None, m=None):
    """Normaliza e retorna (h, xn) dado h ou m. xn é sempre b."""
    if m is not None:
        if m <= 0:
            raise ValueError('m deve ser > 0')
        h = (b - a) / m
        xn = b
        return h, xn
    if h is None:
        raise ValueError('h ou m deve ser fornecido')
    xn = b
    return h, xn


def plotar_grafico_edo(x_vals, y_vals, solucao_exata=None, titulo='Solução da EDO'):
    try:
        import matplotlib.pyplot as plt
    except Exception:
        print("matplotlib não está disponível. Instale com 'pip install matplotlib'.")
        return
    plt.figure(figsize=(8, 4))
    plt.plot(x_vals, y_vals, marker='o', label='Aproximação')
    if solucao_exata is not None:
        xs = np.array(x_vals)
        ys_ex = [solucao_exata(x) for x in xs]
        plt.plot(xs, ys_ex, linestyle='--', label='Solução exata')
    plt.xlabel('x')
    plt.ylabel('y')
    plt.title(titulo)
    plt.legend()
    plt.grid(True)
    plt.show()


def mostrar_tabela_e_grafico_edo(x_vals, y_vals, solucao_exata=None, titulo='Solução da EDO', plotar=True):
    """Mostra a tabela de pontos (x, y) e chama o plot se `plotar` for True."""
    print("\n--- Tabela de resultados ---")
    if solucao_exata is not None:
        print(f"{'x':>10} {'y_aprox':>18} {'y_exato':>18} {'erro':>12}")
        print('-' * 60)
        for xi, yi in zip(x_vals, y_vals):
            try:
                y_real = solucao_exata(xi)
                erro = abs(y_real - yi)
                print(f"{xi:10.6f} {yi:18.10f} {y_real:18.10f} {erro:12.4e}")
            except Exception:
                print(f"{xi:10.6f} {yi:18.10f} {'N/A':>18} {'N/A':>12}")
    else:
        print(f"{'x':>10} {'y':>18}")
        print('-' * 30)
        for xi, yi in zip(x_vals, y_vals):
            print(f"{xi:10.6f} {yi:18.10f}")

    # Plot opcional
    if plotar:
        plotar_grafico_edo(x_vals, y_vals, solucao_exata, titulo)


def resolver_edo_2ordem():
    print("\n=== Resolução de EDO de 2ª ordem: y'' = f(x, y, y') ===")
    print("Digite f(x, y, yp) usando x, y, yp (exemplo: yp + 2*y - x**2)")
    f_input = input("f(x, y, yp) = ").strip().replace('^', '**')
    x0 = float(input("x inicial: "))
    xf = float(input("x final: "))
    # Permitir expressões numéricas (ex: 1/2, pi/4) usando sympy
    y0_str = input("y(x0): ").strip()
    yp0_str = input("y'(x0): ").strip()
    try:
        y0 = float(sp.N(sp.sympify(y0_str)))
    except Exception:
        y0 = float(y0_str)
    try:
        yp0 = float(sp.N(sp.sympify(yp0_str)))
    except Exception:
        yp0 = float(yp0_str)
    
    print("\nComo deseja especificar o passo?")
    
    print("1 - Inserir h diretamente")
    print("2 - Inserir número de subintervalos m")
    escolha_h = input("Escolha (1 ou 2): ").strip()
    if escolha_h == '1':
        h = float(input("Digite o passo h: "))
    elif escolha_h == '2':
        m = int(input("Digite o número de subintervalos m: "))
        h = (xf - x0) / m
        print(f"Calculado h = {h}")
    else:
        print("Opção inválida. Encerrando")

    # Montar sistema equivalente: y1' = y2, y2' = f(x, y1, y2)
    # Converter y[1] -> y[0], y[2] -> y[1] na string "y[2]"
    def convert_indices(expr):
        def repl_idx(m):
            idx = int(m.group(1))
            return f'y[{idx-1}]'
        return re.sub(r'y\[(\d+)\]', repl_idx, expr)

    # Compilar f(x,y,yp) com sympy -> lambdify
    x_sym, y_sym, yp_sym = sp.symbols('x y yp')
    try:
        expr_f = sp.sympify(f_input)
        lam_f = sp.lambdify((x_sym, y_sym, yp_sym), expr_f, modules=['numpy'])
        def f2(x, y):
            return lam_f(x, y[0], y[1])
    except Exception:
        # fallback: usar eval em namespace restrito
        def f2(x, y):
            local = {"x": x, "y": y[0], "yp": y[1], "np": np, "math": math, **safe_math}
            try:
                return eval(f_input, {"__builtins__": None}, local)
            except Exception:
                return eval(f_input)

    # Montar as funções do sistema: y1' = y2, y2' = f(x,y,yp)
    funcs_input = [lambda x, y: y[1], f2]
    # y[1] = y, y[2] = y'
    y_ini = [y0, yp0]
    # Adaptar runge_kutta_sistema para aceitar função direta no segundo termo
    def runge_kutta_sistema_2ordem(funcs_input, y0, x0, xf, h, ordem):
        n = len(y0)
        t_vals = [x0]
        u_vals = [np.array(y0)]
        # preparar func0 (caso seja string) para avaliação segura
        if isinstance(funcs_input[0], str):
            expr0 = funcs_input[0].strip().replace('^', '**').replace(' ', '')
            expr0_named = re.sub(r'y\[(\d+)\]', lambda m: f'y{m.group(1)}', expr0)
            y_symbols0 = sp.symbols(' '.join([f'y{i+1}' for i in range(n)]))
            x_sym0 = sp.symbols('x')
            locals_map0 = {'x': x_sym0}
            for i, ys in enumerate(y_symbols0):
                locals_map0[f'y{i+1}'] = ys
            try:
                expr0_sym = sp.sympify(expr0_named, locals=locals_map0)
                lam0 = sp.lambdify((x_sym0, ) + tuple(y_symbols0), expr0_sym, modules=['numpy'])
                def func0_callable(x, y):
                    return lam0(x, *tuple(y.tolist() if hasattr(y, 'tolist') else list(y)))
            except Exception:
                def func0_callable(x, y):
                    local = {'x': x, 'y': y, 'np': np, 'math': math, **safe_math}
                    try:
                        return eval(expr0, {"__builtins__": None}, local)
                    except Exception:
                        return eval(expr0)
        else:
            func0_callable = funcs_input[0]

        while t_vals[-1] < xf:
            x = t_vals[-1]
            y = u_vals[-1]
            if ordem == 1:
                k1 = np.array([
                        func0_callable(x, y),
                    funcs_input[1](x, y)
                ])
                y_new = y + h * k1
            elif ordem == 2:
                k1 = np.array([func0_callable(x, y), funcs_input[1](x, y)])
                k2 = np.array([
                    func0_callable(x+h, y+h*k1), funcs_input[1](x+h, y+h*k1)
                ])
                y_new = y + 0.5 * h * (k1 + k2)
            elif ordem == 3:
                k1 = np.array([func0_callable(x, y), funcs_input[1](x, y)])
                k2 = np.array([
                    func0_callable(x+h/2, y+h*k1/2), funcs_input[1](x+h/2, y+h*k1/2)
                ])
                k3 = np.array([
                    func0_callable(x+h, y-h*k1+2*h*k2), funcs_input[1](x+h, y-h*k1+2*h*k2)
                ])
                y_new = y + (h/6) * (k1 + 4*k2 + k3)
            elif ordem == 4:
                k1 = np.array([func0_callable(x, y), funcs_input[1](x, y)])
                k2 = np.array([
                    func0_callable(x+h/2, y+h*k1/2), funcs_input[1](x+h/2, y+h*k1/2)
                ])
                k3 = np.array([
                    func0_callable(x+h/2, y+h*k2/2), funcs_input[1](x+h/2, y+h*k2/2)
                ])
                k4 = np.array([
                    func0_callable(x+h, y+h*k3), funcs_input[1](x+h, y+h*k3)
                ])
                y_new = y + (h/6) * (k1 + 2*k2 + 2*k3 + k4)
            x_next = x + h
            if x_next > xf + 1e-12:
                break
            t_vals.append(x_next)
            u_vals.append(y_new)
        return t_vals, np.array(u_vals)

    print("\nEscolha a ordem do método de Runge-Kutta:")
    print("1 - Euler (RK1)")
    print("2 - RK2")
    print("3 - RK3")
    print("4 - RK4")
    ordem = int(input("Ordem (1-4): "))
    t_vals, u_vals = runge_kutta_sistema_2ordem(funcs_input, y_ini, x0, xf, h, ordem)
    print("\nTabela de resultados:")
    print("x\ty(x)\ty'(x)")
    for i in range(len(t_vals)):
        print(f"{t_vals[i]:.6f}\t{u_vals[i][0]:.6f}\t{u_vals[i][1]:.6f}")
    # Perguntar se o usuário deseja ver o gráfico
    try:
        resp = input("Deseja plotar o gráfico da solução? [s/n]: ").strip().lower()
        if resp.startswith('s'):
            plt.figure(figsize=(10, 5))
            plt.plot(t_vals, u_vals[:, 0], label="y(x)", marker='o')
            plt.plot(t_vals, u_vals[:, 1], label="y'(x)", marker='s')
            plt.xlabel('x')
            plt.ylabel('Soluções')
            plt.title('Solução da EDO de 2ª ordem')
            plt.legend()
            plt.grid(True)
            plt.show()
    except Exception:
        # Se houver erro na leitura, mostrar o gráfico por padrão
        plt.figure(figsize=(10, 5))
        plt.plot(t_vals, u_vals[:, 0], label="y(x)", marker='o')
        plt.plot(t_vals, u_vals[:, 1], label="y'(x)", marker='s')
        plt.xlabel('x')
        plt.ylabel('Soluções')
        plt.title('Solução da EDO de 2ª ordem')
        plt.legend()
        plt.grid(True)
        plt.show()



def runge_kutta(func_input, x0, y0, h, xn, ordem):
    func_input = func_input.replace(' ', '')  # Remove espaços
    func_input = re.sub(r'(\d)([xy])', r'\1*\2', func_input)
    # Usar sympy para avaliar a função f(x,y)
    x_sym, y_sym = sp.symbols('x y')
    try:
        expr = sp.sympify(func_input)
        f = sp.lambdify((x_sym, y_sym), expr, modules=['numpy'])
    except Exception:
        # fallback simples: usar eval em ambiente restrito com safe_math
        def f(x, y):
            local_vars = {"x": x, "y": y, "math": math, **safe_math}
            try:
                return eval(func_input, {"__builtins__": None}, local_vars)
            except Exception:
                # última tentativa: avaliar com python direto
                return eval(func_input)

    n = int((xn - x0) / h)
    x_vals = []
    y_vals = []
    x = x0
    y = y0
    x_vals.append(x)
    y_vals.append(y)
    
    for _ in range(n):
        if ordem == 1:
            y = y + h * f(x, y)
        elif ordem == 2:
            k1 = h * f(x, y)
            k2 = h * f(x + h, y + k1)
            y = y + 0.5 * (k1 + k2)
        elif ordem == 3:
            k1 = h * f(x, y)
            k2 = h * f(x + h / 2, y + k1 / 2)
            k3 = h * f(x + h, y - k1 + 2 * k2)
            y = y + (1/6) * (k1 + 4 * k2 + k3)
        elif ordem == 4:
            k1 = h * f(x, y)
            k2 = h * f(x + h / 2, y + k1 / 2)
            k3 = h * f(x + h / 2, y + k2 / 2)
            k4 = h * f(x + h, y + k3)
            y = y + (1 / 6) * (k1 + 2 * k2 + 2 * k3 + k4)

        x += h
        x_vals.append(x)
        y_vals.append(y)

    return x_vals, y_vals

def executar_runge_kutta(ordem):
    nomes = {
        1: "Runge-Kutta 1ª ordem (Euler)",
        2: "Runge-Kutta 2ª ordem (Euler Modificado)",
        3: "Runge-Kutta 3ª ordem",
        4: "Runge-Kutta 4ª ordem (Euler Melhorado)"
    }
    print(f"\n--- {nomes.get(ordem, 'Runge-Kutta')} ---")
    try:
        dados = pedir_dados_edo()
        func_input = dados['func_input']
        a = dados['a']
        b = dados['b']
        x0 = dados['x0']
        y0 = dados['y0']
        h = dados['h']
        m = dados['m']
        xn = dados['xn']
        solucao_exata = dados['solucao_exata']
        h, xn = passos_edo(a, b, x0, h=h, m=m)
        x_vals, y_vals = runge_kutta(func_input, x0, y0, h, xn, ordem)

        # Perguntar ao usuário se deseja plotar
        plotar = True
        try:
            resp = input("Deseja plotar os gráficos? [s/n]: ").strip().lower()
            plotar = resp.startswith('s')
        except Exception:
            plotar = True

        # Exibir tabela e (opcionalmente) gráfico
        titulo = nomes.get(ordem, 'Runge-Kutta')
        mostrar_tabela_e_grafico_edo(x_vals, y_vals, solucao_exata, titulo, plotar=plotar)

    except Exception as e:
        print(f"Erro: {e}")

# === NOVAS FUNÇÕES PARA SISTEMAS DE EDOS ===

def runge_kutta_sistema(funcs_input, u0, t0, tf, h, ordem):
    """
    Versão vetorial do método de Runge-Kutta para sistemas de EDOs.
    Mantém a mesma lógica dos métodos escalares, mas opera com vetores.
    """
    # Preprocessar cada função do sistema para aceitar y[1], y[2], ... (1-based)
    funcs = []
    n = len(u0)
    for func_input in funcs_input:
        expr = func_input.strip().replace('^', '**').replace(' ', '')
        # Substituir y[1] por y1, y[2] por y2, etc. (variáveis simbólicas)
        def repl_idx_name(m):
            idx = int(m.group(1))
            return f'y{idx}'
        expr_named = re.sub(r'y\[(\d+)\]', repl_idx_name, expr)

        # Criar símbolos x, y1, y2, ... conforme o número de equações
        y_symbols = sp.symbols(' '.join([f'y{i+1}' for i in range(n)]))
        x_sym = sp.symbols('x')
        # mapear nomes para símbolos
        locals_map = {'x': x_sym}
        for i, ys in enumerate(y_symbols):
            locals_map[f'y{i+1}'] = ys

        try:
            expr_sym = sp.sympify(expr_named, locals=locals_map)
            # lambdify aceita (x, y1, y2, ...)
            lam = sp.lambdify((x_sym, ) + tuple(y_symbols), expr_sym, modules=['numpy'])
            def make_func_from_lam(lf):
                def f(x, y):
                    # y é array-like; passar cada componente como argumento
                    return lf(x, *tuple(y.tolist() if hasattr(y, 'tolist') else list(y)))
                return f
            funcs.append(make_func_from_lam(lam))
        except Exception:
            # fallback para compatibilidade com código anterior
            def make_func(e):
                def f(x, y):
                    local = {'x': x, 'y': y, 'np': np, 'math': math, **safe_math}
                    try:
                        return eval(e, {"__builtins__": None}, local)
                    except Exception:
                        return eval(e)
                return f
            funcs.append(make_func(expr))
    
    t_vals = [t0]
    u_vals = [u0.copy()]
    n = len(u0)  # número de equações
    
    while t0 < tf:
        if ordem == 1:
            # Euler
            k1 = np.array([f(t0, u_vals[-1]) for f in funcs])
            u_new = u_vals[-1] + h * k1
        elif ordem == 2:
            # RK2
            k1 = np.array([f(t0, u_vals[-1]) for f in funcs])
            k2 = np.array([f(t0 + h, u_vals[-1] + h * k1) for f in funcs])
            u_new = u_vals[-1] + 0.5 * h * (k1 + k2)
        elif ordem == 3:
            # RK3
            k1 = np.array([f(t0, u_vals[-1]) for f in funcs])
            k2 = np.array([f(t0 + h/2, u_vals[-1] + h*k1/2) for f in funcs])
            k3 = np.array([f(t0 + h, u_vals[-1] - h*k1 + 2*h*k2) for f in funcs])
            u_new = u_vals[-1] + (h/6) * (k1 + 4*k2 + k3)
        elif ordem == 4:
            # RK4
            k1 = np.array([f(t0, u_vals[-1]) for f in funcs])
            k2 = np.array([f(t0 + h/2, u_vals[-1] + h*k1/2) for f in funcs])
            k3 = np.array([f(t0 + h/2, u_vals[-1] + h*k2/2) for f in funcs])
            k4 = np.array([f(t0 + h, u_vals[-1] + h*k3) for f in funcs])
            u_new = u_vals[-1] + (h/6) * (k1 + 2*k2 + 2*k3 + k4)
        
        t0 += h
        if t0 > tf:
            break
        t_vals.append(t0)
        u_vals.append(u_new)
    
    return t_vals, np.array(u_vals)

def executar_sistema_edos():
    """
    Interface para resolução de sistemas de EDOs usando Runge-Kutta.
    """
    try:
        # Pedir ordem do método RK
        ordem = int(input("Digite a ordem do método de Runge-Kutta (1-4): "))
        if not 1 <= ordem <= 4:
            print("Ordem deve estar entre 1 e 4.")
            return
        
        # Pedir número de equações
        n = int(input("Digite o número de equações no sistema: "))
        if n < 1:
            print("Número de equações deve ser pelo menos 1.")
            return
        
        # Pedir as funções do sistema
        print(f"\nDigite as {n} funções do sistema dy[i]/dx = f_i(x, y)")
        print("Exemplo: 2*y[1] - y[2] - x  (use y[1] para a primeira variável, y[2] para a segunda, etc.)")
        funcs_input = []
        for i in range(n):
            func = input(f"f{i}(x, y) = ")
            funcs_input.append(func)
        
        # Pedir condições iniciais
        print(f"\nDigite as {n} condições iniciais y[i](0):")
        y0 = []
        for i in range(n):
            yi = float(input(f"y[{i+1}](0) = "))
            y0.append(yi)
        y0 = np.array(y0)
        
        # Pedir intervalo temporal
        x0 = float(input("Digite o valor inicial de x (x0): "))
        xf = float(input("Digite o valor final de x (xf): "))
        print("\nComo deseja especificar o passo?")
        print("1 - Inserir h diretamente")
        print("2 - Inserir número de subintervalos m")
        escolha_h = input("Escolha (1 ou 2): ").strip()
        if escolha_h == '1':
            h = float(input("Digite o passo h: "))
        elif escolha_h == '2':
            m = int(input("Digite o número de subintervalos m: "))
            h = (xf - x0) / m
            print(f"Calculado h = {h}")
        else:
            print("Opção inválida, usando h=0.1")
            h = 0.1
        
        
        # Resolver o sistema
        t_vals, u_vals = runge_kutta_sistema(funcs_input, y0, x0, xf, h, ordem)
        u_vals = np.array(u_vals)
        n = u_vals.shape[1] if len(u_vals.shape) > 1 else 1
        # Exibir resultados em tabela
        print(f"\nMétodo: Runge-Kutta {ordem}ª ordem")
        header = "x\t" + "\t".join([f"y[{i+1}]" for i in range(n)])
        print(header)
        for i in range(len(t_vals)):
            linha = f"{t_vals[i]:.6f}"
            for j in range(n):
                linha += f"\t{u_vals[i][j]:.6f}"
            print(linha)
        
        
        # Perguntar se deseja plotar os gráficos do sistema
        try:
            resp = input("Deseja plotar os gráficos do sistema? [s/n]: ").strip().lower()
            if resp.startswith('s'):
                plt.figure(figsize=(10, 6))
                for j in range(n):
                    plt.plot(t_vals, u_vals[:, j], label=f'y[{j+1}](x)', marker='o', markersize=2)
                plt.xlabel('x')
                plt.ylabel('y[j]')
                plt.title(f'Solução do Sistema de EDOs - RK{ordem}')
                plt.legend()
                plt.grid(True)
                plt.show()
        except Exception:
            plt.figure(figsize=(10, 6))
            for j in range(n):
                plt.plot(t_vals, u_vals[:, j], label=f'y[{j+1}](x)', marker='o', markersize=2)
            plt.xlabel('x')
            plt.ylabel('y[j]')
            plt.title(f'Solução do Sistema de EDOs - RK{ordem}')
            plt.legend()
            plt.grid(True)
            plt.show()
        
    except Exception as e:
        print(f"Erro: {e}")

def executar_edo_2ordem():
    """
    Interface para resolução de EDOs de 2ª ordem convertidas em sistemas.
    """
    try:
        # Pedir ordem do método RK
        ordem = int(input("Digite a ordem do método de Runge-Kutta (1-4): "))
        if not 1 <= ordem <= 4:
            print("Ordem deve estar entre 1 e 4.")
            return
        
        print("\n--- EDO de 2ª Ordem ---")
        print("Digite a EDO na forma: d²y/dx² = f(x, y, y')")
        
        # Entrada da função
        print("Digite f(x, y, y') (use y para y e yp para y'):")
        f_input = input("f(x, y, yp) = ").strip()
        
        # Preprocessar: substituir y por u[0], yp por u[1]
        f_input = f_input.replace('y', 'u[0]').replace('yp', 'u[1]')
        
        # Condições iniciais
        x0 = float(input("Digite x inicial: "))
        y0 = float(input("Digite y(x0): "))
        yp0 = float(input("Digite y'(x0): "))
        
        # Intervalo temporal
        xf = float(input("Digite x final: "))
        h = float(input("Digite o passo h: "))
        
        # Converter para sistema
        funcs_input = ['u[1]', f_input]  # dy1/dx = y2, dy2/dx = f
        u0 = [y0, yp0]
        
        # Resolver usando o método de sistemas
        t_vals, u_vals = runge_kutta_sistema(funcs_input, u0, x0, xf, h, ordem)
        
        # Exibir resultados
        print(f"\nSolução da EDO de 2ª ordem:")
        print(f"{'x':>10} {'y':>15} {'y\'':>15}")
        print("-" * 40)
        
        for i, (x, u) in enumerate(zip(t_vals, u_vals)):
            print(f"{x:10.4f} {u[0]:15.8f} {u[1]:15.8f}")
        
        # Perguntar se deseja plotar os gráficos
        try:
            resp = input("Deseja plotar os gráficos? [s/n]: ").strip().lower()
            if resp.startswith('s'):
                plt.figure(figsize=(12, 5))
                plt.subplot(1, 2, 1)
                plt.plot(t_vals, u_vals[:, 0], 'b-', marker='o', markersize=3, label='y(x)')
                plt.xlabel('x')
                plt.ylabel('y')
                plt.title('Solução y(x)')
                plt.grid(True)
                plt.legend()
                
                plt.subplot(1, 2, 2)
                plt.plot(t_vals, u_vals[:, 1], 'r-', marker='s', markersize=3, label='y\'(x)')
                plt.xlabel('x')
                plt.ylabel('y\'')
                plt.title('Derivada y\'(x)')
                plt.grid(True)
                plt.legend()
                
                plt.tight_layout()
                plt.show()
        except Exception:
            plt.figure(figsize=(12, 5))
            plt.subplot(1, 2, 1)
            plt.plot(t_vals, u_vals[:, 0], 'b-', marker='o', markersize=3, label='y(x)')
            plt.xlabel('x')
            plt.ylabel('y')
            plt.title('Solução y(x)')
            plt.grid(True)
            plt.legend()
            
            plt.subplot(1, 2, 2)
            plt.plot(t_vals, u_vals[:, 1], 'r-', marker='s', markersize=3, label='y\'(x)')
            plt.xlabel('x')
            plt.ylabel('y\'')
            plt.title('Derivada y\'(x)')
            plt.grid(True)
            plt.legend()
            
            plt.tight_layout()
            plt.show()
        
    except Exception as e:
        print(f"Erro: {e}")

def menu_edos():
    while True:
        print("\n===== MENU DE EQUAÇÕES DIFERENCIAIS =====")
        print("1 - Método de Euler (Runge-Kutta 1ª ordem)")
        print("2 - Método de Runge-Kutta (2ª, 3ª ou 4ª ordem)")
        print("3 - Sistemas de EDOs")
        print("4 - Equações Diferenciais de 2ª Ordem")
        print("0 - Voltar ao menu principal")

        opcao = input("Escolha uma opção: ").strip()
        if opcao == '0':
            return

        if opcao == '1':
            executar_runge_kutta(1)
        elif opcao == '2':
            try:
                ordem = int(input("Digite a ordem do método de Runge-Kutta (2-4): "))
                if 2 <= ordem <= 4:
                    executar_runge_kutta(ordem)
                else:
                    print("Ordem deve estar entre 2 e 4.")
            except ValueError:
                print("Entrada inválida. Digite um número inteiro.")
        elif opcao == '3':
            executar_sistema_edos()
        elif opcao == '4':
            resolver_edo_2ordem()
        else:
            print("Opção inválida. Tente novamente.")
import numpy as np
from sympy import symbols, integrate, sympify, diff, lambdify
from sympy import sin, cos, tan, asin, acos, atan, sinh, cosh, tanh, exp, sqrt, log, Abs, pi, E
import matplotlib.pyplot as plt

# Mapeamento padrão para uso com sympify (padroniza nomes de funções/constantes)
SYMPY_LOCALS = {
    'sin': sin, 'cos': cos, 'tan': tan,
    'asin': asin, 'acos': acos, 'atan': atan,
    'sinh': sinh, 'cosh': cosh, 'tanh': tanh,
    'exp': exp, 'sqrt': sqrt, 'log': log, 'abs': Abs,
    'pi': pi, 'e': E, 'E': E
}


def plotar_funcoes(funcs, a, b, pontos=400):
    """
    Plota uma ou várias funções em 2D no intervalo [a, b].
    `funcs` pode ser uma string com funções separadas por vírgula, ex: "sin(x), cos(x)".
    Utiliza `SYMPY_LOCALS` para interpretar funções e constantes.
    """
    x = symbols('x')
    lista = [f.strip() for f in funcs.split(',') if f.strip()]
    xs = np.linspace(a, b, pontos)

    plt.figure()
    any_plotted = False
    for fstr in lista:
        try:
            f_clean = fstr.replace('math.', '')
            fexpr = sympify(f_clean, locals=SYMPY_LOCALS)
            ffunc = lambdify(x, fexpr, modules=['numpy'])
            ys = ffunc(xs)
            plt.plot(xs, ys, label=fstr)
            any_plotted = True
        except Exception as e:
            print(f"Erro ao processar função '{fstr}': {e}")

    if not any_plotted:
        print("Nenhuma função pôde ser plotada.")
        return

    plt.axhline(0, color='k', linewidth=0.6)
    plt.legend()
    plt.xlabel('x')
    plt.ylabel('f(x)')
    # plt.title('')
    plt.grid(True)
    plt.show()


def plotar_funcao_e_aproximacao(func, a, b, m, metodo=None, pontos=400):
    """Plota a função exata e a aproximação baseada em m subintervalos.
    - `func`: string com a função em termos de `x` (aceita `math.` ou funções simbólicas)
    - `m`: número de subintervalos usados pela regra composta
    - `metodo`: string opcional para legenda (ex: 'Trapézio composta')
    """
    try:
        import matplotlib.pyplot as plt
    except Exception:
        print("matplotlib não está disponível. Instale com 'pip install matplotlib'.")
        return

    x = symbols('x')
    func_clean = func.replace('math.', '')
    xs = np.linspace(a, b, pontos)

    # tenta criar função vetorizada via sympy
    try:
        fexpr = sympify(func_clean, locals=SYMPY_LOCALS)
        ffunc = lambdify(x, fexpr, modules=['numpy'])
        ys = ffunc(xs)
    except Exception:
        # fallback para eval ponto-a-ponto
        ys = []
        safe_math = {k: getattr(math, k) for k in dir(math) if not k.startswith("_")}
        for xv in xs:
            try:
                yv = eval(func, {"__builtins__": None}, {"x": xv, "math": math, **safe_math})
            except Exception:
                yv = float('nan')
            ys.append(yv)
        ys = np.array(ys, dtype=float)

    # calcula nós de aproximação
    try:
        m_int = int(m)
        if m_int <= 0:
            raise ValueError("m deve ser positivo")
    except Exception:
        print("Valor de m inválido para plotar aproximação.")
        return

    h = (b - a) / m_int
    xi = np.array([a + i * h for i in range(m_int + 1)], dtype=float)

    # avalia a função nos nós (tenta lambdify, senão eval)
    try:
        if 'ffunc' in locals():
            yi = ffunc(xi)
        else:
            raise Exception()
    except Exception:
        yi = []
        safe_math = {k: getattr(math, k) for k in dir(math) if not k.startswith("_")}
        for xv in xi:
            try:
                yv = eval(func, {"__builtins__": None}, {"x": xv, "math": math, **safe_math})
            except Exception:
                yv = float('nan')
            yi.append(yv)
        yi = np.array(yi, dtype=float)

    plt.figure()
    plt.plot(xs, ys, label='f(x) exata', linewidth=2)
    # desenha a aproximação através dos nós conectados
    plt.plot(xi, yi, '--o', color='orange', label=f'Aproximação ({metodo or "composta"})')

    # Desenhar polinômios locais usados pela fórmula composta (Lagrange)
    def lagrange_eval(x_nodes, y_nodes, x_eval):
        x_nodes = np.asarray(x_nodes, dtype=float)
        y_nodes = np.asarray(y_nodes, dtype=float)
        x_eval = np.asarray(x_eval, dtype=float)
        P = np.zeros_like(x_eval, dtype=float)
        n = len(x_nodes)
        for j in range(n):
            # compute L_j(x) basis
            lj = np.ones_like(x_eval, dtype=float)
            for k in range(n):
                if k == j:
                    continue
                lj *= (x_eval - x_nodes[k]) / (x_nodes[j] - x_nodes[k])
            P += y_nodes[j] * lj
        return P

    method_lower = (metodo or '').lower()
    # Trapezio: a linha conectando nós já representa o polinômio de grau 1 por segmento
    if 'simpson 1/3' in method_lower or 'simpson13' in method_lower:
        # para cada par de subintervalos (2 subintervalos, 3 nós), desenha o polinômio quadrático
        for i in range(0, m_int, 2):
            if i + 2 > m_int:
                break
            nodes_x = xi[i:i+3]
            nodes_y = yi[i:i+3]
            xs_local = np.linspace(nodes_x[0], nodes_x[-1], max(50, int(pontos*(len(nodes_x)/len(xs)))))
            try:
                ys_local = lagrange_eval(nodes_x, nodes_y, xs_local)
                plt.plot(xs_local, ys_local, color='red', linewidth=1.8, alpha=0.9)
            except Exception:
                # ignora se algo falhar na interpolação local
                pass
    elif 'simpson 3/8' in method_lower or 'simpson38' in method_lower:
        # para cada bloco de 3 subintervalos (4 nós), desenha o polinômio cúbico
        for i in range(0, m_int, 3):
            if i + 3 > m_int:
                break
            nodes_x = xi[i:i+4]
            nodes_y = yi[i:i+4]
            xs_local = np.linspace(nodes_x[0], nodes_x[-1], max(60, int(pontos*(len(nodes_x)/len(xs)))))
            try:
                ys_local = lagrange_eval(nodes_x, nodes_y, xs_local)
                plt.plot(xs_local, ys_local, color='green', linewidth=1.8, alpha=0.9)
            except Exception:
                pass
    plt.axhline(0, color='k', linewidth=0.6)
    plt.legend()
    plt.xlabel('x')
    plt.ylabel('f(x)')
    plt.title('Função e aproximação')
    plt.grid(True)
    plt.show()

def pedir_dados_integral():
    func = input("Digite a função f(x) (ex: sin(x), log(x), exp(x), etc): ")
    a_str = input("Limite inferior (a): ")
    b_str = input("Limite superior (b): ")
    try:
        a = float(sympify(a_str, locals=SYMPY_LOCALS))
        b = float(sympify(b_str, locals=SYMPY_LOCALS))
    except Exception as e:
        print(f"Erro ao interpretar os limites: {e}")
        return None, None, None, None
    composta = input("Deseja usar a versão composta? (s/n): ").strip().lower() == 's'
    return func, a, b, composta

def pedir_m_ou_h(a, b, regra):
    """
    Função auxiliar para pedir m ou h do usuário e ajustar conforme a regra.
    regra: 'trapezio', 'simpson13', 'simpson38'
    Retorna (m, h)
    """
    escolha = input("Deseja informar o número de subintervalos (m) ou o tamanho do passo (h)? [m/h]: ").strip().lower()
    if escolha == 'h':
        try:
            h = float(input("Digite o valor de h (tamanho do passo): "))
            if h == 0:
                print("O passo h não pode ser zero.")
                return None, None
        except Exception:
            print("Valor de h inválido.")
            return None, None
        m = (b - a) / h
        m_int = int(round(m))
        if regra == 'simpson13' and m_int % 2 != 0:
            print("Número de subintervalos calculado não é par para Simpson 1/3 composta. Retornando ao menu.")
            return None, None
        if regra == 'simpson38' and m_int % 3 != 0:
            print("Número de subintervalos calculado não é múltiplo de 3 para Simpson 3/8 composta. Retornando ao menu.")
            return None, None
        m = m_int
        if m <= 0:
            print("Número de subintervalos inválido calculado (<=0). Retornando ao menu.")
            return None, None
        h = (b - a) / m
        print(f"Número de subintervalos ajustado (m): {m}")
        print(f"Tamanho do passo ajustado (h): {h}")
    else:
        try:
            m = int(input("Digite o número de subintervalos (m): "))
            if m <= 0:
                print("Número de subintervalos deve ser maior que zero. Retornando ao menu.")
                return None, None
        except Exception:
            print("Valor de m inválido. Retornando ao menu.")
            return None, None
        if regra == 'simpson13' and m % 2 != 0:
            print("Número de subintervalos deve ser par para Simpson 1/3 composta. Retornando ao menu.")
            return None, None
        if regra == 'simpson38' and m % 3 != 0:
            print("Número de subintervalos deve ser múltiplo de 3 para Simpson 3/8 composta. Retornando ao menu.")
            return None, None
        h = (b - a) / m
    return m, h

def erro_truncamento_composta(a, b, m, derivada_max, metodo):
    """
    Calcula o erro de truncamento estimado para métodos compostos.
    metodo: 'trapezio', 'simpson13', 'simpson38'
    """
    if metodo == 'trapezio':
        return -((b-a)**3) / (12 * m**2) * derivada_max
    elif metodo == 'simpson13':
        return -((b-a)**5) / (180 * m**4) * derivada_max
    elif metodo == 'simpson38':
        return -((b-a)**5) / (80 * m**4) * derivada_max
    else:
        return None

def trapezio_tabela():
    '''
    Regra do Trapézio para dados em tabela (x, y).
    
    Requer que o número de pontos seja pelo menos 2
    Fórmula: int_a^b f(x) dx ≈ (h/2) * [f(x0) + f(xn)]
    '''
    print("\n--- Regra do Trapézio com dados em tabela ---")
    n = int(input("Digite o número de pontos (n >= 2): "))
    if n < 2:
        print("Número de pontos deve ser pelo menos 2.")
        return None

    x = []
    y = []
    print("Digite os valores de x em ordem crescente:")
    for i in range(n):
        x.append(float(input(f"x[{i}]: ")))
    print("Digite os valores correspondentes de y = f(x):")
    for i in range(n):
        y.append(float(input(f"y[{i}]: ")))

    integral = 0.0
    for i in range(n - 1):
        h = x[i+1] - x[i]
        integral += (h * (y[i] + y[i+1]) / 2)

    print(f"\nResultado da integral pelo Trapézio com dados discretos: {integral}\n")


def simpson_1_3_tabela():
    '''
    Regra de Simpson 1/3 para dados em tabela (x, y).
    
    Requer que o número de pontos seja ímpar
    Fórmula: int_a^b f(x) dx ≈ (h/3) * [f(x0) + 4f(x1) + 2f(x2) + ... + 4f(xn-1) + f(xn)]
    '''
    print("\n--- Regra de Simpson 1/3 com dados em tabela ---")
    n = int(input("Digite o número de pontos (n deve ser ímpar, pelo menos 3): "))
    if n < 3 or n % 2 == 0:
        print("Número de pontos inválido. Deve ser ímpar e pelo menos 3.")
        return

    x = []
    y = []
    print("Digite os valores de x em ordem crescente:")
    for i in range(n):
        x.append(float(input(f"x[{i}]: ")))
    print("Digite os valores correspondentes de y = f(x):")
    for i in range(n):
        y.append(float(input(f"y[{i}]: ")))

    h = (x[-1] - x[0]) / (n - 1)

    integral = y[0] + y[-1]
    for i in range(1, n-1):
        if i % 2 == 0:
            integral += 2 * y[i]
        else:
            integral += 4 * y[i]
    integral *= h / 3

    print(f"\nResultado da integral pela Regra de Simpson 1/3 com dados discretos: {integral}\n")


def simpson_3_8_tabela():
    ''''
    Regra de Simpson 3/8 para dados em tabela (x, y).
    
    Requer que os intervalos sejam multiplo de 3
    Fórmula: int_a^b f(x) dx ≈ (3h/8) * [f(x0) + 3f(x1) + 3f(x2) + 2f(x3) + ... + 3f(xn-1) + f(xn)]
    '''
    print("\n--- Regra de Simpson 3/8 com dados em tabela ---")
    n = int(input("Digite o número de pontos (n deve ser múltiplo de 3 mais 1, ex: 4, 7, 10): "))
    if (n - 1) % 3 != 0 or n < 4:
        print("Número de pontos inválido. Deve ser 3k + 1 e pelo menos 4.")
        return None

    x = []
    y = []
    print("Digite os valores de x em ordem crescente:")
    for i in range(n):
        x.append(float(input(f"x[{i}]: ")))
    print("Digite os valores correspondentes de y = f(x):")
    for i in range(n):
        y.append(float(input(f"y[{i}]: ")))

    h = (x[-1] - x[0]) / (n - 1)

    integral = y[0] + y[-1]
    for i in range(1, n - 1):
        if i % 3 == 0:
            integral += 2 * y[i]
        else:
            integral += 3 * y[i]

    integral *= 3 * h / 8

    print(f"\nResultado da integral pela Regra de Simpson 3/8 com dados discretos: {integral}\n")
    return

def calcular_integral_analitica():
    '''
    Calcula a integral de uma função simbolicamente usando SymPy.
    
    Requer a função e os limites de integração.    
    Fórmula: int_a^b f(x) dx
    '''
    
    print("\nCálculo Integral")
    expressao = input("Digite a função f(x): ")
    a_str = input("Limite inferior (a): ")
    b_str = input("Limite superior (b): ")
    try:
        a = float(sympify(a_str, locals=SYMPY_LOCALS))
        b = float(sympify(b_str, locals=SYMPY_LOCALS))
    except Exception as e:
        print(f"Erro ao interpretar os limites: {e}")
        return None

    x = symbols('x')
    try:
        funcao = sympify(expressao, locals=SYMPY_LOCALS)
        integral_exata = integrate(funcao, (x, a, b))
        print(f"\nResultado exato da integral de {expressao} de {a} a {b}: {integral_exata.evalf()}\n")
        return integral_exata.evalf()
    except Exception as e:
        print("\nErro ao calcular a integral simbolicamente:", e)
        return None

def newton_cotes(func, a, b, ordem):
    '''
    Newton-Cotes para integração numérica.
    
    Suporta ordens 1 (Trapézio), 2 (Simpson 1/3), 3 (Simpson 3/8) e 4.
    Fórmulas:
    Ordem 1 (Trapézio): int_a^b f(x) dx ≈ (h/2) * [f(x0) + f(x1)]
    Ordem 2 (Simpson 1/3): int_a^b f(x) dx ≈ (h/3) * [f(x0) + 4f(x1) + f(x2)]
    Ordem 3 (Simpson 3/8): int_a^b f(x) dx ≈ (3h/8) * [f(x0) + 3f(x1) + 3f(x2) + f(x3)]
    
    Quando usar? Para integrais simples com poucos pontos (>= ordem)
    '''
    h = (b - a) / ordem
    x = [a + i * h for i in range(ordem + 1)]
    y = []
    safe_math = {k: getattr(math, k) for k in dir(math) if not k.startswith("_")}
    for xi in x:
        global_vars = {"x": xi, "math": math, **safe_math}
        try:
            yi = eval(func, {"__builtins__": None}, global_vars)
        except Exception as e:
            print(f"Erro na avaliação da função: {e}")
            return None
        y.append(yi)

    if ordem == 1:
        resultado = h * (y[0] + y[1]) / 2
        metodo_nome = "Regra do Trapézio"
    elif ordem == 2:
        resultado = (h/3) * (y[0] + 4*y[1] + y[2])
        metodo_nome = "Regra de Simpson 1/3"
    elif ordem == 3:
        resultado = (3*h/8) * (y[0] + 3*y[1] + 3*y[2] + y[3])
        metodo_nome = "Regra de Simpson 3/8"
    else:
        print("Ordem inválida para Newton-Cotes.")
        return None

    print(f"\nResultado pela {metodo_nome}: {resultado}\n")
    # Pergunta ao usuário se deseja plotar a função e a aproximação (para Newton-Cotes simples)
    if input("Deseja plotar a função e a aproximação no intervalo [a,b]? (s/n): ").strip().lower() == 's':
        try:
            # `ordem` é o número de subintervalos para a regra simples
            plotar_funcao_e_aproximacao(func, a, b, ordem, metodo=metodo_nome)
        except Exception as e:
            print(f"Não foi possível gerar o gráfico: {e}")

    return resultado

def trapezio_composta(func, a, b):

    '''
    Regra do Trapézio composta para integração numérica.
    
    Utilizada quando subdividir os intervalos em m subintervalos iguais. [a,b]/m
    '''
    m, h = pedir_m_ou_h(a, b, 'trapezio')
    if m is None:
        return None
    soma = 0.0
    safe_math = {k: getattr(math, k) for k in dir(math) if not k.startswith("_")}
    
    for i in range(1, m):
        x_i = a + i * h
        global_vars = {"x": x_i, "math": math, **safe_math}
        try:
            f_x = eval(func, {"__builtins__": None}, global_vars)
        except Exception as e:
            print(f"Erro na avaliação da função: {e}")
            return None
        soma += f_x

    f_a = eval(func, {"__builtins__": None}, {"x": a, "math": math, **safe_math})
    f_b = eval(func, {"__builtins__": None}, {"x": b, "math": math, **safe_math})

    resultado = (h / 2) * (f_a + 2 * soma + f_b)
    print(f"\nResultado pela Regra do Trapézio composta: {resultado}")
    print(f"m (subintervalos): {m}, h (passo): {h}")
    # Pergunta ao usuário se deseja plotar a função antes de estimar o erro
    if input("Deseja plotar a função e a aproximação no intervalo [a,b]? (s/n): ").strip().lower() == 's':
        try:
            plotar_funcao_e_aproximacao(func, a, b, m, metodo='Trapézio composta')
        except Exception as e:
            print(f"Não foi possível gerar o gráfico: {e}")
    if input("Deseja estimar o erro de truncamento? (s/n): ").strip().lower() == 's':
        try:
            x = symbols('x')
            func_clean = func.replace('math.', '')
            func_expr = sympify(func_clean, locals=SYMPY_LOCALS)
            deriv2 = diff(func_expr, x, 2)
            deriv2_func = lambdify(x, deriv2, modules=["numpy"])  # vetoriza com numpy
            xs = np.linspace(a, b, 1000)
            vals = np.abs(deriv2_func(xs))
            derivada_max = float(np.nanmax(vals))
            erro = erro_truncamento_composta(a, b, m, derivada_max, 'trapezio')
            print(f"Erro de truncamento estimado (Trapézio composta): {erro}")
        except Exception as e:
            print(f"Não foi possível calcular o erro automaticamente: {e}")
    print()
    return resultado

def simpson_1_3_composta(func, a, b):
    '''
    Regra de Simpson 1/3 composta para integração numérica.
    
    Quando usar: m deve ser par, pois cada aplicação usa 2 subintervalos.
    '''

    m, h = pedir_m_ou_h(a, b, 'simpson13')
    if m is None:
        return None
    soma = 0.0
    safe_math = {k: getattr(math, k) for k in dir(math) if not k.startswith("_")}
    for i in range(1, m):
        x_i = a + i * h
        global_vars = {"x": x_i, "math": math, **safe_math}
        try:
            f_x = eval(func, {"__builtins__": None}, global_vars)
        except Exception as e:
            print(f"Erro na avaliação da função: {e}")
            return None

        if i % 2 == 0:
            soma += 2 * f_x
        else:
            soma += 4 * f_x

    f_a = eval(func, {"__builtins__": None}, {"x": a, "math": math, **safe_math})
    f_b = eval(func, {"__builtins__": None}, {"x": b, "math": math, **safe_math})

    resultado = (h / 3) * (f_a + soma + f_b)
    print(f"\nResultado pela Regra de Simpson 1/3 composta: {resultado}")
    # print(f"m (subintervalos): {m}, h (passo): {h}")
    # Pergunta ao usuário se deseja plotar a função antes de estimar o erro
    if input("Deseja plotar a função e a aproximação no intervalo [a,b]? (s/n): ").strip().lower() == 's':
        try:
            plotar_funcao_e_aproximacao(func, a, b, m, metodo='Simpson 1/3 composta')
        except Exception as e:
            print(f"Não foi possível gerar o gráfico: {e}")
    if input("Deseja estimar o erro de truncamento? (s/n): ").strip().lower() == 's':
        try:
            x = symbols('x')
            func_clean = func.replace('math.', '')
            func_expr = sympify(func_clean, locals=SYMPY_LOCALS)
            deriv4 = diff(func_expr, x, 4)
            deriv4_func = lambdify(x, deriv4, modules=["numpy"])
            xs = np.linspace(a, b, 1000)
            vals = np.abs(deriv4_func(xs))
            derivada_max = float(np.nanmax(vals))
            erro = erro_truncamento_composta(a, b, m, derivada_max, 'simpson13')
            print(f"Erro de truncamento estimado (Simpson 1/3 composta): {erro}")
        except Exception as e:
            print(f"Não foi possível calcular o erro automaticamente: {e}")
    print()
    return resultado


def simpson_3_8_composta(func, a, b):
    '''
    Regra de Simpson 3/8 composta para integração numérica.
    
    Quando usar: n deve ser múltiplo de 3
    Passos manuais:
    1. Calcular h = (b - a) / n
    2. Calcular os pontos x_i = a + i*h para i = 0, 1, ..., n
    3. Avaliar f(x_i) para cada ponto
    4. Aplicar a fórmula composta   
     
    Fórmula: int_a^b f(x) dx ≈ (3h/8) * [f(x0) + 3f(x1) + 3f(x2) + 2f(x3) + ... + 3f(xn-1) + f(xn)]
    '''
    
    m, h = pedir_m_ou_h(a, b, 'simpson38')
    if m is None:
        return None
    soma = 0.0

    safe_math = {k: getattr(math, k) for k in dir(math) if not k.startswith("_")}
    for i in range(1, m):
        x_i = a + i * h
        global_vars = {"x": x_i, "math": math, **safe_math}
        try:
            f_x = eval(func, {"__builtins__": None}, global_vars)
        except Exception as e:
            print(f"Erro na avaliação da função: {e}")
            return None

        if i % 3 == 0:
            soma += 2 * f_x
        else:
            soma += 3 * f_x

    f_a = eval(func, {"__builtins__": None}, {"x": a, "math": math, **safe_math})
    f_b = eval(func, {"__builtins__": None}, {"x": b, "math": math, **safe_math})

    resultado = (3 * h / 8) * (f_a + soma + f_b)
    print(f"\nResultado pela Regra de Simpson 3/8 composta: {resultado}")
    print(f"m (subintervalos): {m}, h (passo): {h}")
    # Pergunta ao usuário se deseja plotar a função antes de estimar o erro
    if input("Deseja plotar a função e a aproximação no intervalo [a,b]? (s/n): ").strip().lower() == 's':
        try:
            plotar_funcao_e_aproximacao(func, a, b, m, metodo='Simpson 3/8 composta')
        except Exception as e:
            print(f"Não foi possível gerar o gráfico: {e}")
    if input("Deseja estimar o erro de truncamento? (s/n): ").strip().lower() == 's':
        try:
            x = symbols('x')
            func_clean = func.replace('math.', '')
            func_expr = sympify(func_clean, locals=SYMPY_LOCALS)
            deriv4 = diff(func_expr, x, 4)
            deriv4_func = lambdify(x, deriv4, modules=["numpy"])
            xs = np.linspace(a, b, 1000)
            vals = np.abs(deriv4_func(xs))
            derivada_max = float(np.nanmax(vals))
            erro = erro_truncamento_composta(a, b, m, derivada_max, 'simpson38')
            print(f"Erro de truncamento estimado (Simpson 3/8 composta): {erro}")
        except Exception as e:
            print(f"Não foi possível calcular o erro automaticamente: {e}")
    print()
    return resultado

def menu_integracoes():
    while True:
        print("\n--- MÉTODOS DE INTEGRAÇÃO NUMÉRICA ---")
        print("1 - Regra do Trapézio")
        print("2 - Regra de Simpson 1/3")
        print("3 - Regra de Simpson 3/8")
        print("0 - Voltar ao menu principal")

        opcao = input("Escolha uma opção: ").strip()
        if opcao == '0':
            return

        tabela = input("Deseja inserir dados em tabela (x, y)? (s/n): ").strip().lower() == 's'
        if tabela:
            if opcao == '1':
                trapezio_tabela()
            elif opcao == '2':
                simpson_1_3_tabela()
            elif opcao == '3':
                simpson_3_8_tabela()
            else:
                print("Opção inválida. Tente novamente.")
            continue
        
        func, a, b, composta = pedir_dados_integral()
        if func is None:
            continue

        resultado = None
        if opcao == '1':
            if composta:
                resultado = trapezio_composta(func, a, b)
            else:
                resultado = newton_cotes(func, a, b, 1)
        elif opcao == '2':
            if composta:
                resultado = simpson_1_3_composta(func, a, b)
            else:
                resultado = newton_cotes(func, a, b, 2)
        elif opcao == '3':
            if composta:
                resultado = simpson_3_8_composta(func, a, b)
            else:
                resultado = newton_cotes(func, a, b, 3)
        else:
            print("Opção inválida. Tente novamente.")
            continue

        if resultado is not None:
            valor_exato = None
            calc_exata = input("Deseja calcular a integral exata (simbólica)? (s/n): ").strip().lower() == 's'
            if calc_exata:
                x = symbols('x')
                func_sympy = func.replace('math.', '')
                try:
                    funcao = sympify(func_sympy, locals=SYMPY_LOCALS)
                    integral_exata = integrate(funcao, (x, a, b))
                    try:
                        valor_exato = float(integral_exata.evalf())
                    except Exception:
                        valor_exato = float(integral_exata)
                    print(f"\nResultado exato da integral de {func_sympy} de {a} a {b}: {valor_exato}\n")
                    # Se foi pedido o exato e estamos em caso composto, mostra erro relativo (módulo)
                    if composta and valor_exato is not None:
                        try:
                            erro_rel = abs(float(resultado) - float(valor_exato)) / abs(float(valor_exato)) if float(valor_exato) != 0 else float('inf')
                            print(f"Erro relativo (módulo) entre o valor numérico composto e o exato: {erro_rel}\n")
                        except Exception as _:
                            print("Não foi possível calcular o erro relativo.")
                except Exception as e:
                    print("\nErro ao calcular a integral simbolicamente:", e)
            if not composta:
                calc_erro = input("Deseja calcular o erro de truncamento? (s/n): ").strip().lower() == 's'
                if calc_erro:
                    if valor_exato is None:
                        v_str = input("Digite o valor EXATO da integral (analítico): ")
                        try:
                            valor_exato = float(sympify(v_str, locals=SYMPY_LOCALS))
                        except Exception:
                            try:
                                valor_exato = float(v_str)
                            except Exception:
                                print("Valor exato inválido.")
                                valor_exato = None
                    erro = abs(float(valor_exato) - float(resultado))
                    print(f"\nValor exato informado: {valor_exato}")
                    print(f"Resultado numérico: {resultado}")
                    print(f"Erro de truncamento: {erro}\n")
    
    import matplotlib.pyplot as plt
import numpy as np

# Função para converter a string em função executável
def f(x, func_str):
    return eval(func_str)

# Função para plotar gráfico
def plotar_funcao(func_str, a=None, b=None, raiz=None):
    if a is None or b is None:
        a, b = -10, 10
    x_vals = np.linspace(a, b, 400)
    y_vals = [f(x, func_str) for x in x_vals]

    plt.figure()
    plt.axhline(0, color="black", linewidth=1)
    plt.axvline(0, color="black", linewidth=1)
    plt.plot(x_vals, y_vals, label=f"f(x) = {func_str}")
    
    if raiz is not None:
        plt.scatter(raiz, f(raiz, func_str), color="red", zorder=5, label=f"Raiz ≈ {raiz:.6f}")
    
    plt.xlabel("x")
    plt.ylabel("f(x)")
    plt.legend()
    plt.grid(True)
    plt.show()  # Mostra gráfico interativo

# Método da Bisseção
def bissecao(func_str, a, b, tol, max_iter):
    if f(a, func_str) * f(b, func_str) >= 0:
        print("Erro: f(a) e f(b) devem ter sinais opostos.")
        return None, 0

    for i in range(1, max_iter + 1):
        c = (a + b) / 2
        print(f"[Bisseção] Iter {i}: x = {c:.6f}, f(x) = {f(c, func_str):.6f}")
        if abs(f(c, func_str)) < tol or abs(b - a) < tol:
            return c, i
        if f(a, func_str) * f(c, func_str) < 0:
            b = c
        else:
            a = c
    return c, max_iter

# Método de Newton-Raphson
def newton(func_str, x0, tol, max_iter):
    h = 1e-6
    for i in range(1, max_iter + 1):
        fx = f(x0, func_str)
        dfx = (f(x0 + h, func_str) - f(x0 - h, func_str)) / (2 * h)
        if dfx == 0:
            print("Erro: derivada zero.")
            return None, i
        x1 = x0 - fx / dfx
        print(f"[Newton] Iter {i}: x = {x1:.6f}, f(x) = {f(x1, func_str):.6f}")
        if abs(x1 - x0) < tol:
            return x1, i
        x0 = x1
    return x0, max_iter

# Método da Secante
def secante(func_str, x0, x1, tol, max_iter):
    for i in range(1, max_iter + 1):
        fx0 = f(x0, func_str)
        fx1 = f(x1, func_str)
        if fx1 - fx0 == 0:
            print("Erro: divisão por zero.")
            return None, i
        x2 = x1 - fx1 * (x1 - x0) / (fx1 - fx0)
        print(f"[Secante] Iter {i}: x = {x2:.6f}, f(x) = {f(x2, func_str):.6f}")
        if abs(x2 - x1) < tol:
            return x2, i
        x0, x1 = x1, x2
    return x1, max_iter

# Menu principal
def pedir_dados_raizes(metodo):
    """Pede dados para os métodos de raízes de acordo com `metodo`.
    Retorna (func_str, tol, max_iter, params_tuple) ou (None,)*4 em erro.
    """
    try:
        func_str = input("Digite a função f(x) (ex: x**2 - 4): ").strip()
        tol = float(input("Digite a tolerância: "))
        max_iter = int(input("Digite o número máximo de iterações: "))
    except Exception:
        print("Entrada inválida.")
        return None, None, None, None

    if metodo == 'bissecao':
        a = float(input("Digite o valor de a: "))
        b = float(input("Digite o valor de b: "))
        return func_str, tol, max_iter, (a, b)
    elif metodo == 'newton':
        x0 = float(input("Digite o valor inicial x0: "))
        return func_str, tol, max_iter, (x0,)
    elif metodo == 'secante':
        x0 = float(input("Digite o valor inicial x0: "))
        x1 = float(input("Digite o valor inicial x1: "))
        return func_str, tol, max_iter, (x0, x1)
    else:
        return None, None, None, None


def menu_raizes():
    while True:
        print("\n--- MÉTODOS PARA CÁLCULO DE RAÍZES ---")
        print("1 - Bisseção")
        print("2 - Newton-Raphson (Tangente)")
        print("3 - Secante")
        print("0 - Voltar ao menu principal")

        escolha = input("Escolha o método: ").strip()
        if escolha == '0':
            return
        if escolha == '1':
            func_str, tol, max_iter, params = pedir_dados_raizes('bissecao')
            if func_str is None:
                continue
            a, b = params
            raiz, iters = bissecao(func_str, a, b, tol, max_iter)
            if raiz is not None:
                print(f"\nA raiz encontrada é: {raiz:.6f}")
                print(f"Número total de iterações: {iters}")
                plotar_funcao(func_str, a, b, raiz)
        elif escolha == '2':
            func_str, tol, max_iter, params = pedir_dados_raizes('newton')
            if func_str is None:
                continue
            x0 = params[0]
            raiz, iters = newton(func_str, x0, tol, max_iter)
            if raiz is not None:
                print(f"\nA raiz encontrada é: {raiz:.6f}")
                print(f"Número total de iterações: {iters}")
                plotar_funcao(func_str, x0 - 5, x0 + 5, raiz)
        elif escolha == '3':
            func_str, tol, max_iter, params = pedir_dados_raizes('secante')
            if func_str is None:
                continue
            x0, x1 = params
            raiz, iters = secante(func_str, x0, x1, tol, max_iter)
            if raiz is not None:
                print(f"\nA raiz encontrada é: {raiz:.6f}")
                print(f"Número total de iterações: {iters}")
                plotar_funcao(func_str, min(x0, x1) - 5, max(x0, x1) + 5, raiz)
        else:
            print("Opção inválida. Tente novamente.")

def menu_principal():
    while True:
        print("\n=== Cálculo Numérico - Menu Principal ===")
        print("1 - Equações Diferenciais (EDOs)")
        print("2 - Integração Numérica")
        print("3 - Métodos de Raízes")
        print("0 - Sair")
        escolha = input("Escolha uma opção: ").strip()
        if escolha == '0':
            print("Saindo...")
            break
        elif escolha == '1':
            menu_edos()
        elif escolha == '2':
            menu_integracoes()
        elif escolha == '3':
            menu_raizes()
        else:
            print("Opção inválida. Tente novamente.")

if __name__ == "__main__":
    menu_principal()