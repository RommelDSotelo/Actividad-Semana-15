
# Práctica Calificada - Semana 15

## Integrantes

- Rommel Delgado Sotelo
- Anderson (AndersonGVigo)

## 1. Objetivo

El objetivo de esta práctica es conocer si existe una relación entre las horas semanales de práctica con R y las calificaciones obtenidas en una evaluación de estadística.

## 2. Descripción de los datos

Trabajamos con datos simulados de 11 estudiantes proporcionados en la práctica calificada. La base de datos contiene tres columnas:

- id: identificador de cada estudiante.
- horas: horas semanales de práctica con R.
- puntaje: calificación obtenida sobre 20.

Durante la revisión encontramos que el estudiante E11 no tenía un puntaje registrado. Por ese motivo, se utilizaron los 10 registros completos para realizar el análisis, conservando los datos originales.

## 3. Estructura del repositorio

- datos/practica.csv: base de datos original.
- analisis.R: código del análisis estadístico.
- Actividad-Semana-15.Rproj: proyecto de RStudio.
- .gitignore: reglas para excluir archivos locales.
- README.md: documentación del trabajo.
- resultados/: carpeta generada automáticamente.

## 4. Requisitos

Para realizar el análisis se necesita tener instalado R, RStudio y Git. El análisis utiliza funciones propias de R, por lo que no requiere instalar paquetes adicionales.

## 5. Pasos para reproducir el análisis

1. Clonar el repositorio desde GitHub.
2. Abrir el archivo Actividad-Semana-15.Rproj.
3. Iniciar una sesión limpia de R.
4. Ejecutar en la consola: source("analisis.R")
5. Revisar la carpeta resultados.

Al ejecutar el código se generan automáticamente los siguientes archivos:

- resumen.csv
- dispersion.png
- correlacion.txt
- sesion.txt

## 6. Resultados estadísticos

| Indicador | Resultado |
| --- | --- |
| Registros originales | 11 |
| Registros analizados | 10 |
| Registro excluido | E11 |
| Media de horas | 5.50 |
| Desviación estándar de horas | 3.0277 |
| Media del puntaje | 15.30 |
| Desviación estándar del puntaje | 2.7508 |
| Correlación de Pearson | 0.9405645 |
| Valor p | 0.0000508 |
| Intervalo de confianza del 95 % | [0.7624850; 0.9861743] |
| Nivel de significancia | 0.05 |

## 7. Interpretación de los resultados

Los resultados muestran una relación positiva muy fuerte entre las horas de práctica con R y las calificaciones obtenidas. El gráfico presenta una tendencia ascendente, lo que indica que los estudiantes que practican más horas generalmente obtienen mejores puntajes.

Como el valor p es menor que 0.05, rechazamos la hipótesis nula de ausencia de correlación lineal. Sin embargo, debemos considerar que la muestra es pequeña y que los datos son simulados. Por ello, no podemos afirmar que practicar más horas sea necesariamente la causa de obtener mejores calificaciones.

## 8. Trabajo colaborativo

Rommel desarrolló el análisis estadístico en la rama analisis. Anderson revisó el código y recomendó documentar los pasos necesarios para reproducir los resultados desde una nueva copia del repositorio.

Esta recomendación se atiende incorporando las instrucciones de ejecución en el presente README.

La documentación se desarrolla en la rama documentacion.

## 9. Configuración de Git

Rommel verificó la instalación de Git desde RStudio,
configuró su nombre de usuario y correo electrónico
y comprobó la conexión con el repositorio.

Anderson también verificó la configuración de Git
desde su computadora mediante los comandos
git config user.name y git config user.email.
Además, comprobó que estaba trabajando en la rama main.

Ambos integrantes comprobaron que RStudio reconocía
correctamente Git.

## 10. Verificación de reproducibilidad

Para comprobar que el análisis era reproducible,
ambos integrantes clonaron nuevamente el repositorio
en sus respectivas computadoras y ejecutaron el comando:

`source("analisis.R")`

Los resultados obtenidos fueron los siguientes:

| Indicador | Rommel | Anderson |
| --- | --- | --- |
| Registros originales | 11 | 11 |
| Registros analizados | 10 | 10 |
| Registro excluido | E11 | E11 |
| Correlación de Pearson | 0.9405645 | 0.9405645 |
| Valor p | 0.0000508 | 0.0000508 |
| Archivos generados | 4 | 4 |
| Rama utilizada | main | main |

Hash del commit reproducido por ambos integrantes:

`f29e44f089ff4afaa563e9df10da0625a7182a73`

Comprobamos que los resultados fueron iguales
en ambas computadoras y que los cuatro archivos
se generaron automáticamente.

De esta manera, atendimos la recomendación de verificar
el funcionamiento del código desde una copia nueva
del repositorio, después de integrar la documentación.

## 11. Respuestas individuales

### Rommel Delgado Sotelo

**1. ¿Qué información permite repetir el análisis
con los mismos datos y qué habría que hacer para
estudiar la misma pregunta con datos nuevos?**

Considero que tener los datos originales, el código
y las instrucciones del README permite que otra
persona pueda realizar el mismo análisis.
Si quisiera trabajar con nuevos datos, tendría
que recolectarlos, organizarlos con la misma
estructura y verificar que sean correctos antes
de ejecutar nuevamente el código.

**2. ¿Qué diferencia hay entre un commit y un
pull request, y cómo ayuda la revisión a detectar
un problema concreto de reproducibilidad?**

Un commit permite guardar y registrar los cambios
que realizamos en el proyecto, mientras que un pull
request permite solicitar que esos cambios se
incorporen a otra rama.

La revisión ayuda a identificar errores, por ejemplo,
si el código depende de una carpeta que solamente
existe en mi computadora y no funciona en otra.

### AndersonGVigo

**1. ¿Qué información permite repetir el análisis
con los mismos datos y qué habría que hacer para
estudiar la misma pregunta con datos nuevos?**

Para repetir el análisis necesitamos contar con
la base de datos, el script de R y las instrucciones
de ejecución. También es importante conocer
la versión del programa utilizado.

Si trabajamos con nuevos datos, debemos comprobar
que tengan las mismas variables, revisar los valores
faltantes y volver a ejecutar el análisis para
interpretar los nuevos resultados.

**2. ¿Qué diferencia hay entre un commit y un
pull request, y cómo ayuda la revisión a detectar
un problema concreto de reproducibilidad?**

El commit registra los cambios que hacemos durante
el desarrollo del trabajo. El pull request permite
compartir esos cambios para que otra persona pueda
revisarlos antes de integrarlos a la rama principal.

Por ejemplo, mediante una revisión podemos detectar
que faltan instrucciones para ejecutar el código
o que algún archivo necesario no está incluido
en el repositorio.

## 12. Evidencias de colaboración

- Pull Request de análisis:
  https://github.com/RommelDSotelo/Actividad-Semana-15/pull/1

- Pull Request de documentación:
  https://github.com/RommelDSotelo/Actividad-Semana-15/pull/2

Ambos pull requests fueron revisados, aprobados
e integrados en la rama main.
