using System.Net;

namespace MovimentacaoService.Clients;

public record ReservaDto(int Id, long VeiculoId, long VagaId, DateTime DataInicio, DateTime DataFim);

// reservas-service (C#): GET /reservas/vigentes, GET /reservas/{id}, PUT /reservas/{id}/concluir
// A Movimentação nunca acessa o banco de reservas diretamente: tudo passa pela API.
public class ReservasClient(HttpClient http)
{
    // reservas CONFIRMADA que já começaram (ou começam em até `antecedencia`) e ainda não terminaram
    public async Task<List<ReservaDto>> ListarVigentesAsync(TimeSpan antecedencia) =>
        await http.GetFromJsonAsync<List<ReservaDto>>($"/reservas/vigentes?antecedenciaMinutos={(int)antecedencia.TotalMinutes}") ?? [];

    public async Task<ReservaDto?> BuscarAsync(int id)
    {
        using var resposta = await http.GetAsync($"/reservas/{id}");
        if (resposta.StatusCode == HttpStatusCode.NotFound) return null;
        resposta.EnsureSuccessStatusCode();
        return await resposta.Content.ReadFromJsonAsync<ReservaDto>();
    }

    public async Task ConcluirAsync(int id)
    {
        using var resposta = await http.PutAsync($"/reservas/{id}/concluir", null);
        resposta.EnsureSuccessStatusCode();
    }
}
