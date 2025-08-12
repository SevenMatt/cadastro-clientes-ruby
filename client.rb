#!/user/bin/env ruby
#client.rb - Exemplo de cadastro de clientes em Ruby

require 'json' #=> REQUIRE 'json': para ler e gravar arquivos no formato JSON (guarda nossos clientes) 
require 'date' #=> require 'date': para trabalhar com datas e calcular a idade
require 'securerandom' #=> require 'securerandom': para gerar IDs únicos e seguros para cada cliente.

DATA_FILE = 'clientes.json' #=> Define o nome do arquivo onde os dados dos clientes seão salvos.

def carregar_clientes #=> Verifica se o arquivo existe. Se existir, lê e transforma o conteúdo de JSON para array de hashes.
    return [] unless File.exist?(DATA_FILE)
    JSON.parse(File.read(DATA_FILE)
    symbolize_names: true) #=> (symbolize_names: true faz as chaves virem como símbolos :nome em vez de strings.)
rescue
    [] #=> Se der erro (arquivo corrompido, por exemplo), retorna uma lista vazia [].
end

def salvar_clientes(clientes) #=> Converte a lista de clientes para JSON e grana no arquivo
    File.write(DATA_FILE, JSON.pretty_generate(clientes)) #=> pretty_generate deixa o formatado e fácil de ler.
end

def calcular_idade(data_nascimento) #=> Converte a string de data ("2000-05-10") para um objeto Date
    dob = Data.parse(data_nascimento)
    today = Date.today
    age = today.year - dob.year #=> Calcula a diferença de anos entre hoje e a data de nascimento.
    age -= 1 if (today.month < dob.month) ||
    (today.month == dob.month && today.day < dob.day) #=> Ajusta a idade se a pessoa ainda não fez aniversário neste ano.
    age
rescue ArgumentError #=> Retorna nil se a data for inválida.
    nil
end

def ler_input(prompt) #=> Exibe um texto(prompt) e espera o usuário digitar algo no terminal.
    print prompt
    gets&.chomp #=> chomp remove o \n do final. &. evita erro se gets retornar nill (caso raro).
end

def validar_email(email) #=> Verifica se não está vazio.
    return false if email.nil? ||
    email.strip.empty?              #=> Usa uma regez simples para checat se tem formato de email.
    #validação simples
    !!(email =~ //A[^@\s]+\.[^@\s]+\z/) #=> !! força o resultado a ser true or false.
end

def criar_cliente(clientes) #=> Pede nome, email e data de nascimento
    nome = ler.input("Nome: ").to_s.strip 
    return puts("Nome Obrigatório.") 
    if nome.empy?                   #=> Valida os campos

        email = ler_input("Email: ").to_s.strip
        return puts("Email inválido.") 
        unless validar_email(email)

            data_nasc = ler.input("Data de Nascimento (AAAA-MM-DD).")  #=> Valida os campos
            if idade.nil?

                cliente = { #=> cria um hash com 
                    id: SecureRandom.uuid, #=> id único (SecureRandom.uuid)
                    nome: nome, #=> dados do cliente
                    email: email,
                    data_nascimento: data_nasc,
                    criado_em: DataTime.now.to_s #Data/hora da criação.
                }

    clientes << cliente #=> adiciona ao array clientes.
    salvat_client(clientes) #=> Salva no arquivo JSON
    puts "Cliente cadastrado com sucesso! 
    ID: #{cliente[:id]}" #=> Mostra mensagem de sucesso.
            end

            def listar_clientes(clientes)
                if client.empty?
                    puts "Nenhum cliente cadastrado."
                    return #=> Se não houver clientes, avisa.
                end
                
                clientes.each_with_index do |c, i|
                    puts "#{i+1} - #{c[:nome]} (ID: #{c[:id]}) - #{c[:idade]} anos - #{c[:email]}" #=> Caso contrário, mostra cada cliente com índice, nome, ID, idade e email.
                end
            end
            
            def buscar_cliente_por_id(clientes) 
                id = ler_input("ID do cliente: ").to_s.strip #=> Pede o ID.
                   cliente = clientes.find { |c| c[:id] == id}  #=> Procura no array (find).
                   if cliente                                   #=> Se achar, mostra todos os dados 
                    puts "nome: #{cliente[:nome]}"
                    puts "Email: #{cliente[:email]}"
                    puts "Data de nascimento: #{cliente[:data_nascimento]}"
                    puts "Idade: #{cliente[:idade]}"
                    pura "Cadastrado em: #{cliente[:criado_em]}"
                else
                    puts "Cliente não encontrado." #=> Se não,, avisa que não encontrou.
                end
            end 

            def apagar_cliente(clientes)
                id = ler_input("ID do cliente para apagar: ").to_s.strip #=> Pede o ID.
                    before = clientes.size
                    clientes.reject! { |c| c[:id] == id} #=> Remove do array todos os clientes com aquele ID (reject!).
                    if clientes.size < before
                        salvar_clientes(clientes)
                        puts "CLiente apagado."      #=> Se o tamanho da lista diminuiu, salvamos e avisamos que apagou.
                    else
                        puts "ID não enconntrado."   #=> Caso contrário, ID não existia.
                    end

                #LOOP principal
                clientes = carregar_clientes #=>Carrega os clientes salvos no início.
                loop do 
                    puts "\n===== Menu Clientes ====="
                    puts "1) Cadastrar cliente"
                    puts "2) Listar clientes"
                    puts "3) Buscar cliente por ID"
                    puts "4) Apagar cliente"
                    puts "0) Sair"
                    opc = ler_input("Escolha uma opção: ").to_s.strip #=>Exibe o menu no terminal

                    case opc            #=> De acordo com a opção (case), chama a função correspondente
                    when "1"
                        criar_cliente(clientes)
                    when "2"
                        listar_clientes(clientes)
                    when "3"
                        buscar_cliente_por_id(clientes)
                    when "4"
                        apagar_cliente(clientes)
                    when "0"
                        puts "Saindo..."
                        break  #=> Sai do programa se digitar 0.
                    else
                        puts "Opção inválida."
                    end 
                end

