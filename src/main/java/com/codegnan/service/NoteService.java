package com.codegnan.service;

import java.util.List;
import org.springframework.stereotype.Service;
import com.codegnan.model.Note;

@Service
public interface NoteService {
	List<Note> getAllNotes();

	Note getNoteById(Long id);

	Note createNote(Note note);

	Note updateNote(Long id, Note note);

	void deleteNote(Long id);

}
