package com.eventpass.eventos;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import java.time.LocalDateTime;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.web.servlet.AutoConfigureMockMvc;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.http.MediaType;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.test.web.servlet.MvcResult;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.delete;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.put;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

@SpringBootTest
@AutoConfigureMockMvc
class EventosApplicationTests {

    @Autowired
    private MockMvc mockMvc;

    @Autowired
    private ObjectMapper objectMapper;

    @Test
    void crudDeEventosPersisteYValidaDatos() throws Exception {
        String payload = """
                {
                  "nombre": "Concierto de prueba",
                  "descripcion": "Evento para verificar CRUD",
                  "lugar": "Teatro Central",
                  "fechaEvento": "%s",
                  "aforoTotal": 120,
                  "estado": "PUBLICADO"
                }
                """.formatted(LocalDateTime.now().plusDays(30));

        MvcResult creado = mockMvc.perform(post("/api/eventos")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(payload))
                .andExpect(status().isCreated())
                .andExpect(jsonPath("$.id").isNumber())
                .andReturn();

        JsonNode evento = objectMapper.readTree(creado.getResponse().getContentAsString());
        long id = evento.get("id").asLong();

        mockMvc.perform(get("/api/eventos/{id}", id))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.nombre").value("Concierto de prueba"));

        mockMvc.perform(put("/api/eventos/{id}", id)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(payload.replace("Concierto de prueba", "Concierto actualizado")))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.nombre").value("Concierto actualizado"));

        mockMvc.perform(delete("/api/eventos/{id}", id))
                .andExpect(status().isNoContent());

        mockMvc.perform(get("/api/eventos/{id}", id))
                .andExpect(status().isNotFound());

        mockMvc.perform(post("/api/eventos")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"nombre\":\"\"}"))
                .andExpect(status().isBadRequest());
    }
}
