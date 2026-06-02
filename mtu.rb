# mtu.rb

class MaquinaTuringUniversal
  def initialize(entrada_bruta)
    @entrada_bruta = entrada_bruta
  end

  # Módulos de parsing e tokenização

  def separar_entrada(entrada)
    unless entrada.include?("#")
      puts "Erro: entrada mal formada. Faltou o separador '#'."
      exit
    end
    entrada.split("#", 2)
  end

  def tokenizar_fita(fita_string)
    tokens = []
    return tokens if fita_string.nil? || fita_string.empty?

    token_atual = ""
    fita_string.each_char.with_index do |char, idx|
      unless ['s', 'c', '_'].include?(char)
        puts "Erro de tokenização: símbolo inválido '#{char}' na fita de entrada (posição #{idx})."
        exit
      end

      if char == 's' && !token_atual.empty?
        tokens << token_atual
        token_atual = "s"
      elsif char == '_'
        tokens << token_atual if !token_atual.empty?
        tokens << "_"
        token_atual = ""
      else
        token_atual += char
      end
    end
    tokens << token_atual unless token_atual.empty?
    tokens
  end

  def parse_regras(string_regras)
    regras = []
    chars = string_regras.chars
    i = 0

    while i < chars.length
      regra = []

      if chars[i] != 'f'
        puts "Erro de parsing: esperava 'f' (estado origem) na posição #{i}, encontrou '#{chars[i]}'."
        exit
      end
      estado_origem = chars[i]
      i += 1
      unless ['a', 'b'].include?(chars[i])
        puts "Erro de parsing: estado mal formatado na posição #{i}. Esperava 'a' ou 'b'."
        exit
      end
      while i < chars.length && ['a', 'b'].include?(chars[i])
        estado_origem += chars[i]
        i += 1
      end
      regra << estado_origem

      simbolo_origem = ""
      if chars[i] == 's'
        simbolo_origem += chars[i]
        i += 1
        while i < chars.length && chars[i] == 'c'
          simbolo_origem += chars[i]
          i += 1
        end
      elsif chars[i] == '_'
        simbolo_origem = "_"
        i += 1
      else
        puts "Erro de parsing: esperava 's' ou '_' (símbolo origem) na posição #{i}, encontrou '#{chars[i]}'."
        exit
      end
      regra << simbolo_origem

      if chars[i] != 'f'
        puts "Erro de parsing: esperava 'f' (estado destino) na posição #{i}, encontrou '#{chars[i]}'."
        exit
      end
      estado_destino = chars[i]
      i += 1
      while i < chars.length && ['a', 'b'].include?(chars[i])
        estado_destino += chars[i]
        i += 1
      end
      regra << estado_destino

      simbolo_destino = ""
      if chars[i] == 's'
        simbolo_destino += chars[i]
        i += 1
        while i < chars.length && chars[i] == 'c'
          simbolo_destino += chars[i]
          i += 1
        end
      elsif chars[i] == '_'
        simbolo_destino = "_"
        i += 1
      else
        puts "Erro de parsing: esperava 's' ou '_' (símbolo destino) na posição #{i}, encontrou '#{chars[i]}'."
        exit
      end
      regra << simbolo_destino

      unless ['d', 'e'].include?(chars[i])
        puts "Erro de parsing: esperava 'd' ou 'e' (movimento) na posição #{i}, encontrou '#{chars[i]}'."
        exit
      end
      movimento = chars[i]
      regra << movimento
      i += 1

      regras << regra
    end
    regras
  end

  # ==========================================
  # MÓDULOS DO MOTOR DA MT
  # ==========================================

  def buscar_regra(regras, estado_atual, simbolo_atual)
    regras.each do |regra|
      return regra if regra[0] == estado_atual && regra[1] == simbolo_atual
    end
    nil
  end

  def aceita?(estado)
    estado.start_with?("fb")
  end

  def executar
    partes = separar_entrada(@entrada_bruta)
    return false unless partes
    
    codigo_mt = partes[0]
    string_fita = partes[1]

    regras = parse_regras(codigo_mt)
    fita = tokenizar_fita(string_fita)

    estado = "fa"
    head = 0

    puts "==================================================="
    puts "Iniciando máquina de Turing universal"
    puts "==================================================="
    puts "Máquina decodificada:"
    puts "Entrada C(M) (regras): #{codigo_mt}"
    puts "Entrada w (fita):     #{string_fita}"
    puts "-" * 51
    puts "Regras carregadas: #{regras.length}"
    
    regras.each_with_index do |r, idx|
      puts "  [#{idx.to_s.rjust(2, '0')}] δ(#{r[0].ljust(5)}, #{r[1].ljust(6)}) -> (#{r[2].ljust(5)}, #{r[3].ljust(6)}, #{r[4]})"
    end
    
    puts "---------------------------------------------------"
    puts "Fita inicial: #{fita.inspect}"
    puts "---------------------------------------------------"

    passos = 0
    max_passos = 1000 

    loop do
      if passos > max_passos
        puts "---------------------------------------------------"
        puts "Parada: possível loop infinito (mais de #{max_passos} passos)."
        return false
      end

      if head < 0
        fita.unshift("_")
        head = 0
      elsif head >= fita.length
        fita.push("_")
      end

      simbolo_atual = fita[head]
      
      puts "Passo #{passos.to_s.rjust(3, '0')} | Estado: #{estado.ljust(5)} | Lendo: #{simbolo_atual.ljust(6)} | Fita: #{fita.join(' ')}"

      regra = buscar_regra(regras, estado, simbolo_atual)

      if regra.nil?
        puts "---------------------------------------------------"
        if aceita?(estado)
          puts "Aceita. Máquina parou no estado final #{estado}."
          return true
        else
          puts "Rejeita. Máquina parou em estado não final #{estado}."
          return false
        end
      end

      _, _, est_destino, simb_destino, movimento = regra
      fita[head] = simb_destino
      estado = est_destino

      if movimento == "d"
        head += 1
      elsif movimento == "e"
        head -= 1
      end
      
      passos += 1
    end
  end
end