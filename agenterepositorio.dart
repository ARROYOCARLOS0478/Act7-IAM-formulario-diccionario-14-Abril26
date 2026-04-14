import 'dart:io';

void main() async {
  print('\n=============================================');
  print('      AGENTE DE REPOSITORIO GITHUB         ');
  print('=============================================\n');

  // 1. Verificar si git está inicializado
  var gitStatus = await Process.run('git', ['status']);
  if (gitStatus.exitCode != 0) {
    print('-> Inicializando repositorio git local...');
    await Process.run('git', ['init']);
  } else {
    print('-> El repositorio Git ya está inicializado.');
  }

  // 2. Agregar archivos
  print('-> Agregando archivos (git add .)...');
  await Process.run('git', ['add', '.']);

  // 3. Solicitar mensaje de commit
  stdout.write('-> Escribe un mensaje para el commit (ej. "Primer commit"): ');
  String? commitMessage = stdin.readLineSync();
  if (commitMessage == null || commitMessage.trim().isEmpty) {
    commitMessage = 'Commit automático por AgenteRepositorio';
  }

  // 4. Realizar commit
  print('-> Realizando commit...');
  var commitRes = await Process.run('git', ['commit', '-m', commitMessage]);
  if (commitRes.exitCode != 0 && commitRes.stdout.toString().contains('nothing to commit')) {
    print('   No hay cambios nuevos para hacer commit.');
  } else if (commitRes.exitCode != 0) {
    print('   Aviso: ${commitRes.stderr}');
  } else {
    print('   Commit realizado correctamente.');
  }

  // 5. Configuración del remoto (GitHub)
  var remoteRes = await Process.run('git', ['remote', '-v']);
  String remotes = remoteRes.stdout.toString();
  
  if (!remotes.contains('origin')) {
    stdout.write('\n-> No tienes un origen remoto. Ingresa el link de GitHub\n   (ej. https://github.com/usuario/repo.git) o presiona ENTER para omitir: ');
    String? repoLink = stdin.readLineSync();
    if (repoLink != null && repoLink.trim().isNotEmpty) {
      await Process.run('git', ['remote', 'add', 'origin', repoLink.trim()]);
      print('   Remoto "origin" agregado con éxito.');
    } else {
      print('   Enlace no proporcionado. Los cambios se quedan en local.');
      return;
    }
  } else {
    print('\n-> El repositorio remoto actual es:');
    print(remotes.trim());
  }

  // 6. Solicitar rama (branch)
  stdout.write('\n-> ¿A qué rama quieres subir los cambios? (Presiona ENTER para usar "main"): ');
  String? branch = stdin.readLineSync();
  if (branch == null || branch.trim().isEmpty) {
    branch = 'main';
  } else {
    branch = branch.trim();
  }

  // Cambiar o asegurar el nombre de la rama actual a la seleccionada
  await Process.run('git', ['branch', '-M', branch]);

  // 7. Subir cambios (push) usando InheritStdio para ver progreso e interactividad (login)
  print('\n-> Subiendo los cambios a origin/$branch...');
  var pushProcess = await Process.start(
    'git', 
    ['push', '-u', 'origin', branch], 
    mode: ProcessStartMode.inheritStdio
  );
  
  int pushExitCode = await pushProcess.exitCode;
  
  if (pushExitCode == 0) {
    print('\n=============================================');
    print('      ¡Cambios subidos exitosamente!         ');
    print('=============================================');
  } else {
    print('\n=============================================');
    print('      Hubo un error al subir los cambios.    ');
    print('=============================================');
  }
}
