import 'dotenv/config'
import { prisma } from '../lib/prisma'
import { categorias, produtos } from './dados'
import { enviaFotosDosProdutos } from './fotos'

// Popula o banco com 3 categorias e 30 produtos de exemplo
// e envia a imagem de cada produto ao Cloudinary (prisma/imagens -> Cloudinary -> URL no banco).
// ATENÇÃO: apaga os dados atuais das tabelas do mercado.

async function main() {
  // Limpa as tabelas e reinicia a numeração dos ids
  await prisma.foto.deleteMany()
  await prisma.produto.deleteMany()
  await prisma.categoria.deleteMany()
  for (const tabela of ['fotos', 'produtos', 'categorias']) {
    await prisma.$executeRawUnsafe(`ALTER TABLE ${tabela} AUTO_INCREMENT = 1`)
  }

  let n = 0
  for (const cat of categorias) {
    const categoria = await prisma.categoria.create({ data: cat })
    for (const [nome, marca, unidade, preco, estoque, , destaque] of produtos[cat.nome]) {
      await prisma.produto.create({
        data: { nome, marca, unidade, preco, estoque, destaque: !!destaque, categoriaId: categoria.id },
      })
      n++
    }
  }
  console.log(`Banco populado: ${categorias.length} categorias e ${n} produtos.`)

  await enviaFotosDosProdutos()
  console.log('Seed concluído.')
}

main()
  .catch(e => { console.error('Erro no seed:', e.message ?? e); process.exit(1) })
  .finally(() => prisma.$disconnect())
