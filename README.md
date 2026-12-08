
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

Rommel verificó la instalación de Git mediante RStudio, configuró su nombre de usuario y correo electrónico y comprobó la conexión con el repositorio remoto.

Verificación de Anderson: pendiente de registrar.

## 10. Verificación de reproducibilidad

Pendiente de realizar desde un clon nuevo del repositorio, después de integrar los cambios en main.

Se registrará el hash del commit comprobado, los resultados obtenidos y la verificación de cada integrante.

## 11. Respuestas individuales

Las respuestas individuales de cada integrante se incorporarán antes de la entrega final.
