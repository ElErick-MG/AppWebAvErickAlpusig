using MicroserviceSongControllerV5.Contracts;
using MicroserviceSongControllerV5.Services;
using Microsoft.AspNetCore.Mvc;

namespace MicroserviceSongControllerV5.Controllers;

/// <summary>Controlador REST del CRUD de canciones.</summary>
[ApiController]
[Route("api/[controller]")]
[Produces("application/json")]
public sealed class SongsController(ISongService service) : ControllerBase
{
    // READ (todos)
    [HttpGet]
    [ProducesResponseType(typeof(IReadOnlyList<SongResponse>), StatusCodes.Status200OK)]
    public async Task<IActionResult> GetAll(CancellationToken cancellationToken)
    {
        return Ok(await service.GetAllAsync(cancellationToken));
    }

    // READ (por id)
    [HttpGet("{id:int}")]
    [ProducesResponseType(typeof(SongResponse), StatusCodes.Status200OK)]
    [ProducesResponseType(StatusCodes.Status404NotFound)]
    public async Task<IActionResult> GetById(int id, CancellationToken cancellationToken)
    {
        var song = await service.GetByIdAsync(id, cancellationToken);
        return song is null ? NotFound(new { Message = $"No existe la canción con ID_SONG = {id}." }) : Ok(song);
    }

    // CREATE
    [HttpPost]
    [ProducesResponseType(typeof(SongResponse), StatusCodes.Status201Created)]
    [ProducesResponseType(StatusCodes.Status400BadRequest)]
    public async Task<IActionResult> Create([FromBody] CreateSongRequest request, CancellationToken cancellationToken)
    {
        var created = await service.CreateAsync(request, cancellationToken);
        return CreatedAtAction(nameof(GetById), new { id = created.IdSong }, created);
    }

    // UPDATE
    [HttpPut("{id:int}")]
    [ProducesResponseType(StatusCodes.Status200OK)]
    [ProducesResponseType(StatusCodes.Status400BadRequest)]
    [ProducesResponseType(StatusCodes.Status404NotFound)]
    public async Task<IActionResult> Update(int id, [FromBody] UpdateSongRequest request, CancellationToken cancellationToken)
    {
        return await service.UpdateAsync(id, request, cancellationToken)
            ? Ok(new { Message = "Canción actualizada.", IdSong = id })
            : NotFound(new { Message = $"No existe la canción con ID_SONG = {id}." });
    }

    // DELETE
    [HttpDelete("{id:int}")]
    [ProducesResponseType(StatusCodes.Status204NoContent)]
    [ProducesResponseType(StatusCodes.Status404NotFound)]
    public async Task<IActionResult> Delete(int id, CancellationToken cancellationToken)
    {
        return await service.DeleteAsync(id, cancellationToken)
            ? NoContent()
            : NotFound(new { Message = $"No existe la canción con ID_SONG = {id}." });
    }
}
