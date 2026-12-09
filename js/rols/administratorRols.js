function insertNewRol() {
  alert("aca va el insert");
}

function deleteRol(id, name) {
  var title = "Administración de Roles";
  var message = "¿Deseas eliminar el Rol de " + name + "?";
  var functionjs_ok = "confirmaEliminarRol";
  var Id_functionJs_ok = "*" + id + "*,*" + name + "*";
  var data =
    "title=" +
    title +
    "&message=" +
    message +
    "&functionjs_ok=" +
    functionjs_ok +
    "&Id_functionJs_ok=" +
    Id_functionJs_ok;

  var url = "./plantillas/modal/voidModalConfirm.php";
  var div = "#modalstatus";
  ejectAjax(url, data, div);
}

function confirmaEliminarRol(id, name) {
  var data = "id=" + id + "&name=" + name;
  var url = "./controllers/rolesPermissions/deleteRoles.php";
  var div = "#table";
  ejectAjax(url, data, div);
  cerrarModalStatus();
}

function insertNewRol(){
  var rol = $("#rol").val();
  var data ="rol="+rol;
  var url = "./controllers/rolesPermissions/insertRoles.php";
  var div = "#table";
  ejectAjax(url, data, div);
  cerrarModalStatus();
  $("#rol").val();
}

function changeRol(id_rol){
  var data = "id=" + id_rol;
  var url = "./controllers/rolesPermissions/adminPermissions.php";
  var div = "#permissions";
  ejectAjax(url, data, div);
  cerrarModalStatus();
}

function insertPermission(checked, id_rol, id_modulo){
  if(checked){
    var data = "id_rol=" + id_rol + "&id_modulo=" + id_modulo;
    var url = "./controllers/rolesPermissions/insertPermission.php";
    var div = "#modalstatus";
    ejectAjax(url, data, div);
  } else{
    var data = "id_rol=" + id_rol + "&id_modulo=" + id_modulo;
    var url = "./controllers/rolesPermissions/deletePermission.php";
    var div = "#modalstatus";
    ejectAjax(url, data, div);
  }
}
