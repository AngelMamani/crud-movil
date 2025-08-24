import 'package:flutter/foundation.dart';
import '../models/persona.model.dart';
import '../repositories/persona.repository.dart';

class PersonaProvider extends ChangeNotifier {
  final PersonaRepository _repository = PersonaRepository();
  
  List<Persona> _personas = [];
  List<Persona> _filteredPersonas = [];
  bool _isLoading = false;
  String _error = '';
  String _searchQuery = '';

  // Getters
  List<Persona> get personas => _personas;
  List<Persona> get filteredPersonas => _filteredPersonas;
  bool get isLoading => _isLoading;
  String get error => _error;
  String get searchQuery => _searchQuery;

  // Inicializar datos
  Future<void> initialize() async {
    debugPrint('Provider: Inicializando...');
    await loadPersonas();
  }

  // Cargar todas las personas
  Future<void> loadPersonas() async {
    debugPrint('Provider: Cargando personas...');
    _setLoading(true);
    try {
      debugPrint('Provider: Llamando a repository.getAllPersonas()...');
      _personas = await _repository.getAllPersonas();
      debugPrint('Provider: Personas cargadas: ${_personas.length}');
      _filteredPersonas = _personas;
      _error = '';
      debugPrint('Provider: Carga completada exitosamente');
    } catch (e) {
      _error = 'Error al cargar personas: $e';
      debugPrint('Provider: Error al cargar personas: $e');
    } finally {
      _setLoading(false);
      debugPrint('Provider: Estado de carga establecido en: $_isLoading');
    }
  }

  // Crear nueva persona
  Future<bool> createPersona(String nombre, String email) async {
    debugPrint('Provider: Iniciando createPersona...');
    debugPrint('Provider: Nombre: $nombre, Email: $email');
    
    _setLoading(true);
    try {
      debugPrint('Provider: Creando objeto Persona...');
      final nuevaPersona = Persona(nombre: nombre, email: email);
      debugPrint('Provider: Objeto Persona creado: $nuevaPersona');
      
      debugPrint('Provider: Llamando a repository.createPersona...');
      final personaCreada = await _repository.createPersona(nuevaPersona);
      debugPrint('Provider: Persona creada exitosamente: ${personaCreada.id}');
      
      debugPrint('Provider: Agregando persona a la lista local...');
      _personas.insert(0, personaCreada);
      debugPrint('Provider: Personas en lista: ${_personas.length}');
      
      debugPrint('Provider: Aplicando filtro de búsqueda...');
      _applySearchFilter();
      
      _error = '';
      debugPrint('Provider: Notificando listeners...');
      notifyListeners();
      
      debugPrint('Provider: createPersona completado exitosamente');
      return true;
    } catch (e) {
      _error = 'Error al crear persona: $e';
      debugPrint('Provider: Error en createPersona: $e');
      debugPrint('Provider: Stack trace: ${StackTrace.current}');
      return false;
    } finally {
      _setLoading(false);
      debugPrint('Provider: Estado de carga establecido en: $_isLoading');
    }
  }

  // Actualizar persona
  Future<bool> updatePersona(Persona persona) async {
    debugPrint('Provider: Iniciando updatePersona...');
    debugPrint('Provider: Persona a actualizar: $persona');
    
    _setLoading(true);
    try {
      debugPrint('Provider: Llamando a repository.updatePersona...');
      final personaActualizada = await _repository.updatePersona(persona);
      debugPrint('Provider: Persona actualizada exitosamente: ${personaActualizada.id}');
      
      debugPrint('Provider: Buscando índice en lista local...');
      final index = _personas.indexWhere((p) => p.id == persona.id);
      debugPrint('Provider: Índice encontrado: $index');
      
      if (index != -1) {
        debugPrint('Provider: Actualizando persona en lista local...');
        _personas[index] = personaActualizada;
        debugPrint('Provider: Aplicando filtro de búsqueda...');
        _applySearchFilter();
      }
      
      _error = '';
      debugPrint('Provider: Notificando listeners...');
      notifyListeners();
      
      debugPrint('Provider: updatePersona completado exitosamente');
      return true;
    } catch (e) {
      _error = 'Error al actualizar persona: $e';
      debugPrint('Provider: Error en updatePersona: $e');
      debugPrint('Provider: Stack trace: ${StackTrace.current}');
      return false;
    } finally {
      _setLoading(false);
      debugPrint('Provider: Estado de carga establecido en: $_isLoading');
    }
  }

  // Eliminar persona
  Future<bool> deletePersona(int id) async {
    debugPrint('Provider: Iniciando deletePersona...');
    debugPrint('Provider: ID a eliminar: $id');
    
    _setLoading(true);
    try {
      debugPrint('Provider: Llamando a repository.deletePersona...');
      final success = await _repository.deletePersona(id);
      debugPrint('Provider: Resultado de eliminación: $success');
      
      if (success) {
        debugPrint('Provider: Eliminando persona de lista local...');
        _personas.removeWhere((p) => p.id == id);
        debugPrint('Provider: Personas restantes: ${_personas.length}');
        
        debugPrint('Provider: Aplicando filtro de búsqueda...');
        _applySearchFilter();
      }
      
      _error = '';
      debugPrint('Provider: deletePersona completado');
      return success;
    } catch (e) {
      _error = 'Error al eliminar persona: $e';
      debugPrint('Provider: Error en deletePersona: $e');
      debugPrint('Provider: Stack trace: ${StackTrace.current}');
      return false;
    } finally {
      _setLoading(false);
      debugPrint('Provider: Estado de carga establecido en: $_isLoading');
    }
  }

  // Buscar personas
  Future<void> searchPersonas(String query) async {
    debugPrint('Provider: Iniciando searchPersonas...');
    debugPrint('Provider: Query: $query');
    debugPrint('Provider: Query vacío: ${query.isEmpty}');
    
    _searchQuery = query;
    if (query.isEmpty) {
      debugPrint('Provider: Query vacío, mostrando todas las personas...');
      _filteredPersonas = _personas;
      debugPrint('Provider: Personas filtradas: ${_filteredPersonas.length}');
    } else {
      debugPrint('Provider: Query no vacío, buscando en Supabase...');
      _setLoading(true);
      try {
        debugPrint('Provider: Llamando a repository.searchPersonas...');
        _filteredPersonas = await _repository.searchPersonas(query);
        debugPrint('Provider: Búsqueda completada, personas encontradas: ${_filteredPersonas.length}');
        _error = '';
      } catch (e) {
        _error = 'Error al buscar personas: $e';
        debugPrint('Provider: Error en searchPersonas: $e');
        debugPrint('Provider: Stack trace: ${StackTrace.current}');
        _filteredPersonas = [];
      } finally {
        _setLoading(false);
        debugPrint('Provider: Estado de carga establecido en: $_isLoading');
      }
    }
    debugPrint('Provider: Notificando listeners...');
    notifyListeners();
  }

  // Aplicar filtro de búsqueda
  void _applySearchFilter() {
    debugPrint('Provider: Aplicando filtro de búsqueda...');
    debugPrint('Provider: Query de búsqueda: $_searchQuery');
    debugPrint('Provider: Total de personas: ${_personas.length}');
    
    if (_searchQuery.isEmpty) {
      debugPrint('Provider: Query vacío, mostrando todas las personas...');
      _filteredPersonas = _personas;
    } else {
      debugPrint('Provider: Aplicando filtro local...');
      _filteredPersonas = _personas.where((persona) {
        final nombreMatch = persona.nombre.toLowerCase().contains(_searchQuery.toLowerCase());
        final emailMatch = persona.email.toLowerCase().contains(_searchQuery.toLowerCase());
        debugPrint('Provider: Persona: ${persona.nombre} - Nombre match: $nombreMatch, Email match: $emailMatch');
        return nombreMatch || emailMatch;
      }).toList();
      debugPrint('Provider: Personas filtradas: ${_filteredPersonas.length}');
    }
    debugPrint('Provider: Notificando listeners...');
    notifyListeners();
  }

  // Limpiar error
  void clearError() {
    debugPrint('Provider: Limpiando error...');
    debugPrint('Provider: Error anterior: $_error');
    _error = '';
    debugPrint('Provider: Error limpiado');
    debugPrint('Provider: Notificando listeners...');
    notifyListeners();
  }

  // Limpiar búsqueda
  void clearSearch() {
    debugPrint('Provider: Limpiando búsqueda...');
    debugPrint('Provider: Query anterior: $_searchQuery');
    _searchQuery = '';
    debugPrint('Provider: Query limpiado');
    _filteredPersonas = _personas;
    debugPrint('Provider: Personas filtradas restauradas: ${_filteredPersonas.length}');
    debugPrint('Provider: Notificando listeners...');
    notifyListeners();
  }

  // Establecer estado de carga
  void _setLoading(bool loading) {
    debugPrint('Provider: Estableciendo estado de carga: $loading');
    _isLoading = loading;
    debugPrint('Provider: Estado de carga actualizado: $_isLoading');
    debugPrint('Provider: Notificando listeners...');
    notifyListeners();
  }

  // Verificar si el email ya existe
  bool emailExists(String email, {int? excludeId}) {
    debugPrint('Provider: Verificando si email existe: $email');
    debugPrint('Provider: Excluir ID: $excludeId');
    debugPrint('Provider: Total de personas: ${_personas.length}');
    
    final exists = _personas.any((p) => 
      p.email.toLowerCase() == email.toLowerCase() && 
      p.id != excludeId
    );
    
    debugPrint('Provider: Email existe: $exists');
    return exists;
  }

  // Obtener persona por ID
  Persona? getPersonaById(int id) {
    debugPrint('Provider: Obteniendo persona por ID: $id');
    debugPrint('Provider: Total de personas: ${_personas.length}');
    
    try {
      final persona = _personas.firstWhere((p) => p.id == id);
      debugPrint('Provider: Persona encontrada: $persona');
      return persona;
    } catch (e) {
      debugPrint('Provider: Persona no encontrada para ID: $id');
      debugPrint('Provider: Error: $e');
      return null;
    }
  }
}
