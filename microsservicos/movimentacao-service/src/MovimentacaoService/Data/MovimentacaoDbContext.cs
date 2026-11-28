using Microsoft.EntityFrameworkCore;
using MovimentacaoService.Models;

namespace MovimentacaoService.Data;

// Banco de Movimentação, exclusivo do movimentacao-service. O esquema vem de microsservicos/banco-movimentacao/init.sql.
public class MovimentacaoDbContext(DbContextOptions<MovimentacaoDbContext> options) : DbContext(options)
{
    public DbSet<Movimentacao> Movimentacoes => Set<Movimentacao>();

    protected override void OnModelCreating(ModelBuilder modelBuilder)
    {
        modelBuilder.Entity<Movimentacao>().Property(m => m.Status).HasConversion<string>();
    }
}
