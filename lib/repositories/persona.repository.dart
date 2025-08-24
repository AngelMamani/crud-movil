import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter/foundation.dart';
import '../models/persona.model.dart';

class PersonaRepository {
  static const String _tableName = 'personas';
  final SupabaseClient _supabase = Supabase.instance.client;

  PersonaRepository() {
    debugPrint('Repository: Inicializando PersonaRepository');
    debugPrint('Repository: Cliente Supabase: $_supabase');
    debugPrint('Repository: Tabla: $_tableName');
  }

  // Obtener todas las personas
  Future<List<Persona>> getAllPersonas() async {
    try {
      debugPrint('Repository: Obteniendo todas las personas...');
      debugPrint('Repository: Cliente Supabase válido: ${_supabase != null}');
      
      final response = await _supabase
          .from(_tableName)
          .select()
          .order('created_at', ascending: false);
      
      debugPrint('Repository: Respuesta de Supabase: $response');
      debugPrint('Repository: Tipo de respuesta: ${response.runtimeType}');
      
      final personas = (response as List)
          .map((json) => Persona.fromJson(json))
          .toList();
      
      debugPrint('Repository: Personas parseadas: ${personas.length}');
      return personas;
    } catch (e) {
      debugPrint('Repository: Error al obtener personas: $e');
      debugPrint('Repository: Stack trace: ${StackTrace.current}');
      rethrow;
    }
  }

  // Obtener una persona por ID
  Future<Persona?> getPersonaById(int id) async {
    try {
      final response = await _supabase
          .from(_tableName)
          .select()
          .eq('id', id)
          .single();
      
      return Persona.fromJson(response);
    } catch (e) {
      debugPrint('Error al obtener persona por ID: $e');
      return null;
    }
  }

  // Crear una nueva persona
  Future<Persona> createPersona(Persona persona) async {
    try {
      debugPrint('Repository: Creando persona...');
      debugPrint('Repository: Persona a crear: $persona');
      
      // Solo enviar nombre y email - nada más
      final dataToInsert = {
        'nombre': persona.nombre,
        'email': persona.email,
      };
      
      debugPrint('Repository: Datos a insertar: $dataToInsert');
      debugPrint('Repository: Tabla destino: $_tableName');
      debugPrint('Repository: Cliente Supabase válido: ${_supabase != null}');
      
      debugPrint('Repository: Ejecutando insert en Supabase...');
      final response = await _supabase
          .from(_tableName)
          .insert(dataToInsert)
          .select()
          .single();
      
      debugPrint('Repository: Respuesta de insert: $response');
      debugPrint('Repository: Tipo de respuesta: ${response.runtimeType}');
      
      final personaCreada = Persona.fromJson(response);
      debugPrint('Repository: Persona creada exitosamente: $personaCreada');
      return personaCreada;
    } catch (e) {
      debugPrint('Repository: Error al crear persona: $e');
      debugPrint('Repository: Stack trace: ${StackTrace.current}');
      rethrow;
    }
  }

  // Actualizar una persona existente
  Future<Persona> updatePersona(Persona persona) async {
    try {
      debugPrint('Repository: Actualizando persona...');
      debugPrint('Repository: Persona a actualizar: $persona');
      
      if (persona.id == null) {
        throw Exception('ID de persona es requerido para actualizar');
      }
      
      // Solo enviar nombre y email - nada más
      final updateData = {
        'nombre': persona.nombre,
        'email': persona.email,
      };
      
      debugPrint('Repository: Datos de actualización: $updateData');
      debugPrint('Repository: ID de persona: ${persona.id}');
      debugPrint('Repository: Tabla destino: $_tableName');
      debugPrint('Repository: Cliente Supabase válido: ${_supabase != null}');
      
      debugPrint('Repository: Ejecutando update en Supabase...');
      final response = await _supabase
          .from(_tableName)
          .update(updateData)
          .eq('id', persona.id!)
          .select()
          .single();
      
      debugPrint('Repository: Respuesta de update: $response');
      debugPrint('Repository: Tipo de respuesta: ${response.runtimeType}');
      
      final personaActualizada = Persona.fromJson(response);
      debugPrint('Repository: Persona actualizada exitosamente: $personaActualizada');
      return personaActualizada;
    } catch (e) {
      debugPrint('Repository: Error al actualizar persona: $e');
      debugPrint('Repository: Stack trace: ${StackTrace.current}');
      rethrow;
    }
  }

  // Eliminar una persona
  Future<bool> deletePersona(int id) async {
    try {
      debugPrint('Repository: Eliminando persona...');
      debugPrint('Repository: ID de persona a eliminar: $id');
      debugPrint('Repository: Tabla destino: $_tableName');
      
      debugPrint('Repository: Ejecutando delete en Supabase...');
      await _supabase
          .from(_tableName)
          .delete()
          .eq('id', id);
      
      debugPrint('Repository: Persona eliminada exitosamente');
      return true;
    } catch (e) {
      debugPrint('Repository: Error al eliminar persona: $e');
      debugPrint('Repository: Stack trace: ${StackTrace.current}');
      return false;
    }
  }

  // Buscar personas por nombre o email
  Future<List<Persona>> searchPersonas(String query) async {
    try {
      debugPrint('Repository: Buscando personas...');
      debugPrint('Repository: Query de búsqueda: $query');
      debugPrint('Repository: Tabla destino: $_tableName');
      
      debugPrint('Repository: Ejecutando búsqueda en Supabase...');
      final response = await _supabase
          .from(_tableName)
          .select()
          .or('nombre.ilike.%$query%,email.ilike.%$query%')
          .order('created_at', ascending: false);
      
      debugPrint('Repository: Respuesta de búsqueda: $response');
      debugPrint('Repository: Tipo de respuesta: ${response.runtimeType}');
      
      final personas = (response as List)
          .map((json) => Persona.fromJson(json))
          .toList();
      
      debugPrint('Repository: Personas encontradas: ${personas.length}');
      return personas;
    } catch (e) {
      debugPrint('Repository: Error al buscar personas: $e');
      debugPrint('Repository: Stack trace: ${StackTrace.current}');
      return [];
    }
  }
}
