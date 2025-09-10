
-- Script Educacional Completo para Testes de Anti-Cheat
-- Autor: Tigrinho
-- Funcional apenas no seu jogo próprio (teste)

local atravessar = false
local btnAtivar = nil
local btnFechar = nil

-- Função que simula atravessar paredes
function funcaoAtravessar()
    if atravessar then
        gg.toast("Atravessar PAREDES ATIVADO")
        -- Aqui você coloca a lógica real de teste:
        -- ex: desativar colisão do player, mover objetos, etc
    else
        gg.toast("Atravessar PAREDES DESATIVADO")
        -- Retorna o player ao estado normal
    end
end

-- Botão flutuante para ativar/desativar
function criarBotaoAtivar()
    btnAtivar = gg.makeButton("Ativar", function()
        atravessar = not atravessar
        if atravessar then
            btnAtivar.setText("Desativar")
        else
            btnAtivar.setText("Ativar")
        end
        funcaoAtravessar()
    end)
    btnAtivar.show()
end

-- Botão flutuante para fechar script
function criarBotaoFechar()
    btnFechar = gg.makeButton("Fechar", function()
        if btnAtivar ~= nil then btnAtivar.hide() end
        if btnFechar ~= nil then btnFechar.hide() end
        gg.toast("Script encerrado")
        os.exit()
    end)
    btnFechar.show()
end

-- Início do script
gg.alert("Botões criados!\nUse 'Ativar' para simular atravessar paredes\nUse 'Fechar' para encerrar script")
criarBotaoAtivar()
criarBotaoFechar()
