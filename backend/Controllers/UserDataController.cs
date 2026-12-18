using backend.Data;
using backend.Models;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;

namespace backend.Controllers;

[ApiController]
[Route("api/[controller]")]
public sealed class UserDataController(AppDbContext dbContext) : ControllerBase
{
    [HttpPost]
    public async Task<ActionResult<UserData>> Create(
        [FromBody] UserData request,
        CancellationToken cancellationToken)
    {
        if (string.IsNullOrWhiteSpace(request.Name))
        {
            ModelState.AddModelError(nameof(request.Name), "Name is required.");
        }

        if (string.IsNullOrWhiteSpace(request.Message))
        {
            ModelState.AddModelError(nameof(request.Message), "Message is required.");
        }

        if (!ModelState.IsValid)
        {
            return ValidationProblem(ModelState);
        }

        var userData = new UserData
        {
            Name = request.Name.Trim(),
            Message = request.Message.Trim(),
            CreatedAt = DateTime.UtcNow
        };

        dbContext.UserData.Add(userData);
        await dbContext.SaveChangesAsync(cancellationToken);

        return CreatedAtAction(nameof(GetById), new { id = userData.Id }, userData);
    }

    [HttpGet("{id:int}")]
    public async Task<ActionResult<UserData>> GetById(int id, CancellationToken cancellationToken)
    {
        var userData = await dbContext.UserData
            .AsNoTracking()
            .FirstOrDefaultAsync(entry => entry.Id == id, cancellationToken);

        return userData is null ? NotFound() : Ok(userData);
    }
}
