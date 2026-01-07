// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Flared Records';

  @override
  String get dashboard => 'Panel de Control';

  @override
  String get records => 'Registros';

  @override
  String get providers => 'Proveedores';

  @override
  String get logs => 'Bitácoras';

  @override
  String get users => 'Usuarios';

  @override
  String get editProfile => 'Editar Perfil';

  @override
  String get selectTheme => 'Tema';

  @override
  String get selectLanguage => 'Idioma';

  @override
  String get lightTheme => 'Claro';

  @override
  String get darkTheme => 'Oscuro';

  @override
  String get selectThemeMode => 'Seleccionar Modo de Tema';

  @override
  String get dnsProviders => 'Proveedores de DNS';

  @override
  String get addProvider => 'Agregar Proveedor';

  @override
  String get editProvider => 'Editar Proveedor';

  @override
  String get name => 'Nombre';

  @override
  String get email => 'Correo electrónico';

  @override
  String get proxied => 'Con Proxy';

  @override
  String get created => 'Creado';

  @override
  String get actions => 'Acciones';

  @override
  String get save => 'Guardar';

  @override
  String get cancel => 'Cancelar';

  @override
  String get confirmDelete => 'Eliminar';

  @override
  String deleteConfirmationQuery(String name) {
    return '¿Estás seguro de que deseas eliminar \"$name\"?';
  }

  @override
  String get noProvidersFound => 'No se encontraron proveedores.';

  @override
  String error(String message) {
    return 'Error: $message';
  }

  @override
  String get providerNameHint => 'Nombre del proveedor (ej. Cloudflare)';

  @override
  String get cloudflareEmail => 'Correo de Cloudflare';

  @override
  String get globalApiKey => 'Clave API Global';

  @override
  String get cloudflareProxied => 'Cloudflare Proxied';

  @override
  String get orangeCloudStatus => 'Nube Naranja ON/OFF';

  @override
  String get logsTitle => 'Bitácoras del Sistema';

  @override
  String get logsSubtitle => 'Actividades y eventos recientes del sistema';

  @override
  String get searchLogsHint => 'Buscar bitácoras...';

  @override
  String get noLogsFound => 'No se encontraron bitácoras.';

  @override
  String get systemTime => 'Hora del Sistema';

  @override
  String get activeMonitoring => 'Monitoreo Activo';

  @override
  String get serviceActive => 'SERVICIO ACTIVO';

  @override
  String get servicePaused => 'SERVICIO PAUSADO';

  @override
  String get online => 'EN LÍNEA';

  @override
  String get stopped => 'DETENIDO';

  @override
  String get addRecord => 'Agregar Registro';

  @override
  String get internetCheck => 'Prueba de Internet';

  @override
  String get apiPushSync => 'Sincronización API';

  @override
  String get noRecordsFound => 'No se encontraron registros DNS.';

  @override
  String get noIp => 'Sin IP';

  @override
  String get unknown => 'Desconocido';

  @override
  String get updateInterval => 'Intervalo de Verificación';

  @override
  String get minutes => 'Minutos';

  @override
  String get update => 'Actualizar';

  @override
  String everyMinutes(String count) {
    return 'Cada $count min';
  }

  @override
  String get syncAll => 'Sincronizar Todo';

  @override
  String get sync => 'Sincronizar';

  @override
  String get allrightsreserved => 'Todos los derechos reservados';

  @override
  String get dnsRecordsTitle => 'Registros DNS';

  @override
  String get dnsRecordsSubtitle =>
      'Administrar hostnames agrupados por Zona y Proveedor';

  @override
  String get manageZones => 'Administrar Zonas';

  @override
  String get addRecordTooltip => 'Agregar nuevo registro DNS';

  @override
  String get addZoneTooltip => 'Agregar nueva Zona';

  @override
  String get cloudflare => 'Cloudflare';

  @override
  String get namecheap => 'Namecheap';

  @override
  String get soon => 'Próximamente';

  @override
  String get unassignedZone => 'Zona no asignada';

  @override
  String get cloudflareZonesManagement => 'Gestión de Zonas de Cloudflare';

  @override
  String get addNewZone => 'Agregar Nueva Zona';

  @override
  String get close => 'Cerrar';

  @override
  String get addZone => 'Agregar Zona';

  @override
  String get editZone => 'Editar Zona';

  @override
  String get domainNameLabel => 'Nombre de Dominio';

  @override
  String get cloudflareZoneIdLabel => 'ID de Zona de Cloudflare';

  @override
  String hostnamesLinked(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hostnames vinculados a esta zona',
      one: '1 hostname vinculado a esta zona',
    );
    return '$_temp0';
  }

  @override
  String get cfIdLabel => 'ID de CF';

  @override
  String get accountLabel => 'Cuenta';

  @override
  String get addCloudflareRecord => 'Agregar Registro Cloudflare';

  @override
  String get editCloudflareRecord => 'Editar Registro Cloudflare';

  @override
  String get providerLabel => 'Proveedor';

  @override
  String get zoneLabel => 'Zona';

  @override
  String get hostnameLabel => 'Hostname';

  @override
  String get dnsRecordIdLabel => 'ID de Registro DNS';

  @override
  String deleteRecordConfirmation(String hostname) {
    return '¿Eliminar registro $hostname?';
  }

  @override
  String get dnsProvidersSubtitle =>
      'Administra tus cuentas vinculadas por tipo de proveedor';

  @override
  String get proxyLabel => 'Proxy';

  @override
  String get onLabel => 'ENCENDIDO';

  @override
  String get offLabel => 'APAGADO';

  @override
  String get edit => 'Editar';

  @override
  String get delete => 'Eliminar';

  @override
  String get providerTypeLabel => 'Tipo de Proveedor';

  @override
  String get accountNameLabel => 'Nombre de la Cuenta';

  @override
  String get apiEmailLabel => 'Correo API / Login';

  @override
  String get apiKeyLabel => 'Clave API / Token';

  @override
  String get defaultProxyLabel => 'Proxy Predeterminado';

  @override
  String deleteProviderConfirmation(String name) {
    return '¿Eliminar cuenta $name?';
  }

  @override
  String get copySelected => 'Copiar Seleccionados';

  @override
  String logsSelectedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count entradas seleccionadas',
      one: '1 entrada seleccionada',
    );
    return '$_temp0';
  }

  @override
  String logsCopiedToClipboard(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count entradas copiadas al portapapeles',
      one: '1 entrada copiada al portapapeles',
    );
    return '$_temp0';
  }

  @override
  String get notLoggedIn => 'Sin sesión iniciada';

  @override
  String get logout => 'Cerrar sesión';

  @override
  String get login => 'Iniciar sesión';

  @override
  String get systemDefault => 'Predeterminado del Sistema';

  @override
  String get searchLanguageHint => 'Buscar idioma...';

  @override
  String get noLanguagesFound => 'No se encontraron idiomas';

  @override
  String get accountSettings => 'Configuración de la Cuenta';

  @override
  String get nicknameLabel => 'Apodo';

  @override
  String get nicknameRequired => 'El apodo es obligatorio';

  @override
  String get emailLabel => 'Correo electrónico';

  @override
  String get saveChanges => 'Guardar Cambios';

  @override
  String get profileUpdated => '¡Perfil actualizado con éxito!';

  @override
  String get security => 'Seguridad';

  @override
  String get changePassword => 'Cambiar Contraseña';

  @override
  String get currentPasswordLabel => 'Contraseña Actual';

  @override
  String get newPasswordLabel => 'Nueva Contraseña';

  @override
  String get confirmNewPasswordLabel => 'Confirmar Nueva Contraseña';

  @override
  String get passwordsDoNotMatch => 'Las contraseñas no coinciden';

  @override
  String get passwordRequired =>
      'Ingresa tu contraseña actual para realizar cambios';

  @override
  String get passwordChangedLogout =>
      'Contraseña cambiada con éxito. Por seguridad, inicia sesión de nuevo.';

  @override
  String get errorTitle => 'Error';

  @override
  String get usersManagementTitle => 'Gestión de Usuarios';

  @override
  String get usersManagementSubtitle =>
      'Todos los usuarios registrados tienen acceso total de administrador';

  @override
  String get registerUser => 'Registrar Usuario';

  @override
  String get noUsersRegistered => 'No hay usuarios registrados.';

  @override
  String get verifyIdentity => 'Verificar Identidad';

  @override
  String get adminPasswordRequired =>
      'Ingresa tu contraseña de administrador para proceder con esta acción sensible.';

  @override
  String get invalidCredentials => 'Credenciales inválidas. Acción abortada.';

  @override
  String get verify => 'Verificar';

  @override
  String get registerNewUser => 'Registrar Nuevo Usuario';

  @override
  String get fullNameLabel => 'Nombre Completo';

  @override
  String get initialPasswordLabel => 'Contraseña Inicial';

  @override
  String get newUserNote =>
      'Nota: Los nuevos usuarios podrán iniciar sesión inmediatamente con permisos de administrador.';

  @override
  String get register => 'Registrar';

  @override
  String get cannotDeleteLastUser =>
      'No se puede eliminar al último usuario. Se debe mantener el acceso.';

  @override
  String confirmRemoveUser(String name) {
    return '¿Estás seguro de que deseas eliminar el acceso para $name?';
  }

  @override
  String get noEmail => 'Sin correo proporcionado';

  @override
  String get passwordLabel => 'Contraseña';

  @override
  String get noName => 'Sin nombre proporcionado';

  @override
  String get setupSuperuser => 'Configurar Superusuario';

  @override
  String get firstAccountSubtitle =>
      'Crea tu primera cuenta para gestionar el DNS.';

  @override
  String get adminAccountCreated => '¡Cuenta administrativa creada!';

  @override
  String get invalidDataRegistration =>
      'Datos inválidos. Asegúrate de que el nombre de usuario y correo sean únicos.';

  @override
  String get serverError => 'Error del servidor';

  @override
  String get passwordTooShort => 'Mínimo 8 caracteres';

  @override
  String get finishSetup => 'Finalizar Configuración';

  @override
  String get fieldRequired => 'Este campo es obligatorio';

  @override
  String get identityLabel => 'Usuario o Correo';

  @override
  String get serverUnreachable => 'Servidor inaccesible. Revisa tu conexión.';

  @override
  String get apiErrorTitle => 'Error al conectar con la API de Flared Records.';

  @override
  String get apiErrorSubtitle =>
      'Tenemos problemas para contactar al servidor. Revisa tu conexión a internet y asegúrate de que el servidor API esté funcionando.';

  @override
  String get tryAgain => 'Intentar de nuevo';

  @override
  String get notFoundTitle => '404 - Página no encontrada';

  @override
  String get notFoundSubtitle =>
      '¡Ups! La página que buscas no existe o ha sido movida.';

  @override
  String get goToHome => 'Ir al Inicio';

  @override
  String get goBack => 'Regresar';
}
