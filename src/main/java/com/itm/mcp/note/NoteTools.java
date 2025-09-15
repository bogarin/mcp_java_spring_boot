package com.itm.mcp.note;

import java.util.List;

import org.springframework.ai.tool.annotation.Tool;
import org.springframework.stereotype.Component;

import lombok.RequiredArgsConstructor;

@Component
@RequiredArgsConstructor
public class NoteTools {

    private final NoteRepository repository;

    @Tool(description = "Lista todas las notas")
    public List<Note> listAllNotes() {
        return repository.findAll();
    }

    public record NewNoteParams(String title, String content) {}
    @Tool(description = "Crea una nueva nota")
    public Note createNote(NewNoteParams params) {
        Note note = new Note();
        note.setTitle(params.title());
        note.setContent(params.content());
        return repository.save(note);
    }

    public record UpdateNoteParams(Long id, String title, String content) {}
    @Tool(description = "Actualizar una nota existente")
    public Note updateNote(UpdateNoteParams params) {
        Note note = repository.findById(params.id()).orElseThrow();
        note.setTitle(params.title());
        note.setContent(params.content());
        return repository.save(note);
    }

    public record IdParams(Long id) {}
    @Tool(description = "Eliminar una nota por ID")
    public void deleteNoteById(IdParams params) {
        repository.deleteById(params.id());
    }
    @Tool(description = "Busca notas por título (coincidencia parcial, sin mayúsculas)")
    public List<Note> searchNotesByTitle(Params params) {
        return repository.findByTitleContainingIgnoreCase(params.keyword());
    }

    public record Params(String keyword) {}
}

