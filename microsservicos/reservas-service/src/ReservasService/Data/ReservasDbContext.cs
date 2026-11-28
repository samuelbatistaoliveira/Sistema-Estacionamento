using Microsoft.EntityFrameworkCore;
using ReservasService.Models;

namespace ReservasService.Data;

// Banco de Reservas, exclusivo do reservas-service. O esquema vem de microsservicos/banco-reservas/init.sql.
public class ReservasDbContext(DbContextOptions<ReservasDbContext> options) : DbContext(options)
{
    public DbSet<Reserva> Reservas => Set<Reserva>();

    protected override void OnModelCreating(ModelBuilder modelBuilder)
    {
        modelBuilder.Entity<Reserva>().Property(r => r.Status).HasConversion<string>();
    }
}
