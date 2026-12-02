using System;
using Microsoft.EntityFrameworkCore.Migrations;

#nullable disable

#pragma warning disable CA1814 // Prefer jagged arrays over multidimensional

namespace EventosApi.Migrations
{
    /// <inheritdoc />
    public partial class itinialcreate : Migration
    {
        /// <inheritdoc />
        protected override void Up(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.CreateTable(
                name: "TB_LOCAIS",
                columns: table => new
                {
                    Id = table.Column<int>(type: "int", nullable: false)
                        .Annotation("SqlServer:Identity", "1, 1"),
                    Nome = table.Column<string>(type: "nvarchar(max)", nullable: false),
                    Endereco = table.Column<string>(type: "nvarchar(max)", nullable: false),
                    Cidade = table.Column<string>(type: "nvarchar(max)", nullable: false),
                    Capacidade = table.Column<int>(type: "int", nullable: false)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_TB_LOCAIS", x => x.Id);
                });

            migrationBuilder.CreateTable(
                name: "TB_ORGANIZADORES",
                columns: table => new
                {
                    Id = table.Column<int>(type: "int", nullable: false)
                        .Annotation("SqlServer:Identity", "1, 1"),
                    Nome = table.Column<string>(type: "nvarchar(max)", nullable: false),
                    Email = table.Column<string>(type: "nvarchar(max)", nullable: false),
                    Telefone = table.Column<string>(type: "nvarchar(max)", nullable: true),
                    Empresa = table.Column<string>(type: "nvarchar(max)", nullable: true),
                    DataCadastro = table.Column<DateTime>(type: "datetime2", nullable: false)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_TB_ORGANIZADORES", x => x.Id);
                });

            migrationBuilder.CreateTable(
                name: "TB_PARTICIPANTES",
                columns: table => new
                {
                    Id = table.Column<int>(type: "int", nullable: false)
                        .Annotation("SqlServer:Identity", "1, 1"),
                    Nome = table.Column<string>(type: "nvarchar(max)", nullable: false),
                    Email = table.Column<string>(type: "nvarchar(max)", nullable: false),
                    Telefone = table.Column<string>(type: "nvarchar(max)", nullable: true)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_TB_PARTICIPANTES", x => x.Id);
                });

            migrationBuilder.CreateTable(
                name: "TB_EVENTOS",
                columns: table => new
                {
                    Id = table.Column<int>(type: "int", nullable: false)
                        .Annotation("SqlServer:Identity", "1, 1"),
                    Titulo = table.Column<string>(type: "nvarchar(max)", nullable: false),
                    Descricao = table.Column<string>(type: "nvarchar(max)", nullable: true),
                    DataInicio = table.Column<DateTime>(type: "datetime2", nullable: false),
                    DataFim = table.Column<DateTime>(type: "datetime2", nullable: false),
                    Preco = table.Column<decimal>(type: "decimal(18,2)", nullable: false),
                    CapacidadeMaxima = table.Column<int>(type: "int", nullable: false),
                    Status = table.Column<int>(type: "int", nullable: false),
                    DataCriacao = table.Column<DateTime>(type: "datetime2", nullable: false),
                    OrganizadorId = table.Column<int>(type: "int", nullable: false),
                    LocalId = table.Column<int>(type: "int", nullable: false)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_TB_EVENTOS", x => x.Id);
                    table.ForeignKey(
                        name: "FK_TB_EVENTOS_TB_LOCAIS_LocalId",
                        column: x => x.LocalId,
                        principalTable: "TB_LOCAIS",
                        principalColumn: "Id",
                        onDelete: ReferentialAction.Restrict);
                    table.ForeignKey(
                        name: "FK_TB_EVENTOS_TB_ORGANIZADORES_OrganizadorId",
                        column: x => x.OrganizadorId,
                        principalTable: "TB_ORGANIZADORES",
                        principalColumn: "Id",
                        onDelete: ReferentialAction.Restrict);
                });

            migrationBuilder.CreateTable(
                name: "TB_INSCRICOES",
                columns: table => new
                {
                    Id = table.Column<int>(type: "int", nullable: false)
                        .Annotation("SqlServer:Identity", "1, 1"),
                    EventoId = table.Column<int>(type: "int", nullable: false),
                    ParticipanteId = table.Column<int>(type: "int", nullable: false),
                    DataInscricao = table.Column<DateTime>(type: "datetime2", nullable: false),
                    Status = table.Column<int>(type: "int", nullable: false),
                    Presente = table.Column<bool>(type: "bit", nullable: false)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_TB_INSCRICOES", x => x.Id);
                    table.ForeignKey(
                        name: "FK_TB_INSCRICOES_TB_EVENTOS_EventoId",
                        column: x => x.EventoId,
                        principalTable: "TB_EVENTOS",
                        principalColumn: "Id",
                        onDelete: ReferentialAction.Cascade);
                    table.ForeignKey(
                        name: "FK_TB_INSCRICOES_TB_PARTICIPANTES_ParticipanteId",
                        column: x => x.ParticipanteId,
                        principalTable: "TB_PARTICIPANTES",
                        principalColumn: "Id",
                        onDelete: ReferentialAction.Cascade);
                });

            migrationBuilder.InsertData(
                table: "TB_LOCAIS",
                columns: new[] { "Id", "Capacidade", "Cidade", "Endereco", "Nome" },
                values: new object[,]
                {
                    { 1, 200, "São Paulo", "Rua Augusta, 1500", "Auditório Central" },
                    { 2, 500, "São Paulo", "Av. Paulista, 900", "Parque Municipal" }
                });

            migrationBuilder.InsertData(
                table: "TB_ORGANIZADORES",
                columns: new[] { "Id", "DataCadastro", "Email", "Empresa", "Nome", "Telefone" },
                values: new object[,]
                {
                    { 1, new DateTime(2026, 11, 1, 10, 0, 0, 0, DateTimeKind.Utc), "mariana@eventos.com", "Mariana Eventos", "Mariana Souza", "(11) 91234-5678" },
                    { 2, new DateTime(2026, 11, 1, 10, 0, 0, 0, DateTimeKind.Utc), "carlos@eventos.com", "CL Produções", "Carlos Lima", "(11) 98765-4321" }
                });

            migrationBuilder.InsertData(
                table: "TB_PARTICIPANTES",
                columns: new[] { "Id", "Email", "Nome", "Telefone" },
                values: new object[,]
                {
                    { 1, "ana@email.com", "Ana Paula", "(11) 90000-0001" },
                    { 2, "bruno@email.com", "Bruno Reis", "(11) 90000-0002" },
                    { 3, "carla@email.com", "Carla Dias", "(11) 90000-0003" },
                    { 4, "diego@email.com", "Diego Melo", "(11) 90000-0004" }
                });

            migrationBuilder.InsertData(
                table: "TB_EVENTOS",
                columns: new[] { "Id", "CapacidadeMaxima", "DataCriacao", "DataFim", "DataInicio", "Descricao", "LocalId", "OrganizadorId", "Preco", "Status", "Titulo" },
                values: new object[,]
                {
                    { 1, 150, new DateTime(2026, 11, 1, 10, 0, 0, 0, DateTimeKind.Utc), new DateTime(2027, 3, 15, 22, 0, 0, 0, DateTimeKind.Utc), new DateTime(2027, 3, 15, 19, 0, 0, 0, DateTimeKind.Utc), "Palestras e oficinas de programação.", 1, 1, 50m, 2, "Workshop de Tecnologia" },
                    { 2, 300, new DateTime(2026, 11, 1, 10, 0, 0, 0, DateTimeKind.Utc), new DateTime(2027, 4, 20, 18, 0, 0, 0, DateTimeKind.Utc), new DateTime(2027, 4, 20, 9, 0, 0, 0, DateTimeKind.Utc), "Estandes, networking e mentorias.", 2, 1, 0m, 2, "Feira de Empreendedorismo" },
                    { 3, 400, new DateTime(2026, 11, 1, 10, 0, 0, 0, DateTimeKind.Utc), new DateTime(2027, 5, 30, 23, 0, 0, 0, DateTimeKind.Utc), new DateTime(2027, 5, 30, 16, 0, 0, 0, DateTimeKind.Utc), "Shows ao ar livre com bandas locais.", 2, 2, 80m, 1, "Festival de Música" }
                });

            migrationBuilder.InsertData(
                table: "TB_INSCRICOES",
                columns: new[] { "Id", "DataInscricao", "EventoId", "ParticipanteId", "Presente", "Status" },
                values: new object[,]
                {
                    { 1, new DateTime(2026, 11, 1, 10, 0, 0, 0, DateTimeKind.Utc), 1, 1, false, 1 },
                    { 2, new DateTime(2026, 11, 1, 10, 0, 0, 0, DateTimeKind.Utc), 1, 2, false, 1 },
                    { 3, new DateTime(2026, 11, 1, 10, 0, 0, 0, DateTimeKind.Utc), 2, 3, false, 1 },
                    { 4, new DateTime(2026, 11, 1, 10, 0, 0, 0, DateTimeKind.Utc), 2, 1, false, 1 }
                });

            migrationBuilder.CreateIndex(
                name: "IX_TB_EVENTOS_LocalId",
                table: "TB_EVENTOS",
                column: "LocalId");

            migrationBuilder.CreateIndex(
                name: "IX_TB_EVENTOS_OrganizadorId",
                table: "TB_EVENTOS",
                column: "OrganizadorId");

            migrationBuilder.CreateIndex(
                name: "IX_TB_INSCRICOES_EventoId_ParticipanteId",
                table: "TB_INSCRICOES",
                columns: new[] { "EventoId", "ParticipanteId" },
                unique: true);

            migrationBuilder.CreateIndex(
                name: "IX_TB_INSCRICOES_ParticipanteId",
                table: "TB_INSCRICOES",
                column: "ParticipanteId");
        }

        /// <inheritdoc />
        protected override void Down(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.DropTable(
                name: "TB_INSCRICOES");

            migrationBuilder.DropTable(
                name: "TB_EVENTOS");

            migrationBuilder.DropTable(
                name: "TB_PARTICIPANTES");

            migrationBuilder.DropTable(
                name: "TB_LOCAIS");

            migrationBuilder.DropTable(
                name: "TB_ORGANIZADORES");
        }
    }
}
