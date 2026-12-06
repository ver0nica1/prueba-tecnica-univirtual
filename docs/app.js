// Muestra el resultado de la consulta a (datos.json) en una tabla con filtro por curso.

const filtroCurso = document.getElementById("filtro-curso");
const cuerpoTabla = document.getElementById("cuerpo-tabla");
const contador = document.getElementById("contador");

let registros = []; // se llena al cargar datos.json

async function cargarDatos() {
  const respuesta = await fetch("datos.json");
  if (!respuesta.ok) {
    contador.textContent = "No se pudieron cargar los datos.";
    return;
  }
  registros = await respuesta.json();
  llenarFiltro();
  mostrarTabla();
}

// Agrega al filtro una opción por cada curso, sin repetir y en orden alfabético.
function llenarFiltro() {
  const cursos = [];
  for (const registro of registros) {
    if (!cursos.includes(registro.curso)) {
      cursos.push(registro.curso);
    }
  }
  cursos.sort();

  for (const curso of cursos) {
    const opcion = document.createElement("option");
    opcion.value = curso;
    opcion.textContent = curso;
    filtroCurso.append(opcion);
  }
}

// Dibuja las filas del curso elegido, o todas si se eligió "Todos los cursos".
function mostrarTabla() {
  const cursoElegido = filtroCurso.value;
  cuerpoTabla.replaceChildren(); // borra las filas anteriores

  let cantidad = 0;
  for (const registro of registros) {
    if (cursoElegido === "" || registro.curso === cursoElegido) {
      cuerpoTabla.append(crearFila(registro));
      cantidad++;
    }
  }
  contador.textContent = `Mostrando ${cantidad} de ${registros.length} registros`;
}

function crearFila(registro) {
  const fila = document.createElement("tr");
  fila.append(crearCelda(registro.nombre, "nombre"));
  fila.append(crearCelda(registro.correo, "correo"));
  fila.append(crearCelda(registro.curso));

  // Los datos se muestran tal como vienen de la consulta.
  // Quien nunca ha ingresado ("Nunca ha ingresado") se resalta en otro color.
  if (registro.dias_sin_ingresar === null) {
    fila.append(crearCelda(registro.ultimo_acceso, "sin-registro"));
  } else {
    fila.append(crearCelda(registro.ultimo_acceso));
  }

  // Quien nunca ha ingresado no tiene días (null): la celda queda vacía.
  fila.append(crearCelda(registro.dias_sin_ingresar ?? "", "dias"));
  return fila;
}

// Crea una celda con un texto y, si se indica, una clase para darle estilo.
function crearCelda(texto, clase) {
  const celda = document.createElement("td");
  celda.textContent = texto;
  if (clase) {
    celda.className = clase;
  }
  return celda;
}

filtroCurso.addEventListener("change", mostrarTabla);
cargarDatos();
