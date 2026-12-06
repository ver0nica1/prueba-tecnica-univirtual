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
  const valores = [
    registro.nombre,
    registro.correo,
    registro.curso,
    registro.ultimo_acceso,
    registro.dias_sin_ingresar,
  ];

  for (const valor of valores) {
    const celda = document.createElement("td");
    // Quien nunca ha ingresado no tiene días (null): se deja la celda vacía.
    celda.textContent = valor ?? "";
    fila.append(celda);
  }
  return fila;
}

filtroCurso.addEventListener("change", mostrarTabla);
cargarDatos();
