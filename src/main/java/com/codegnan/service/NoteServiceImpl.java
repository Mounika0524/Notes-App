package com.codegnan.service;

import java.util.List;

import org.springframework.stereotype.Service;

import com.codegnan.model.Note;
import com.codegnan.repository.NoteRepository;

@Service
public class NoteServiceImpl implements NoteService {

	private final NoteRepository noteRepository;

	public NoteServiceImpl(NoteRepository noteRepository) {
		this.noteRepository = noteRepository;
	}

	@Override
	public List<Note> getAllNotes() {
		return noteRepository.findAll();
	}

	@Override
	public Note getNoteById(Long id) {
		return noteRepository.findById(id).orElseThrow(() -> new RuntimeException("Note ID not found: " + id));
	}

	@Override
	public Note createNote(Note note) {
		return noteRepository.save(note);
	}

	@Override
	public Note updateNote(Long id, Note note) {
		Note existed = getNoteById(id);

		existed.setTitle(note.getTitle());
		existed.setContent(note.getContent());
		existed.setUpdatedAt(note.getUpdatedAt()); 

		return noteRepository.save(existed);
	}

	@Override
	public void deleteNote(Long id) {
		noteRepository.deleteById(id);
	}

}
