# main.rb
require_relative 'mtu'

# Verifica se o usuário passou um arquivo como argumento no terminal
if ARGV.empty?
  puts "Erro: informe o arquivo de entrada."
  puts "Uso: ruby main.rb <arquivo.txt>"
  exit
end

nome_arquivo = ARGV[0]

# Verifica se o arquivo existe
unless File.exist?(nome_arquivo)
  puts "Erro: arquivo '#{nome_arquivo}' não encontrado."
  exit
end

# Lê a entrada bruta do arquivo de texto e remove espaços extras
entrada_bruta = File.read(nome_arquivo).strip

puts "Lendo arquivo: #{nome_arquivo}..."

# Inicializa e executa a Máquina de Turing Universal
mtu = MaquinaTuringUniversal.new(entrada_bruta)
mtu.executar