# Tarea 14 - Los datos por dentro

## Antes de empezar

**Pasos a seguir**

**Paso 1**

Primero antes de empezar con la tarea, creé una nueva `database`, llamada `demo` como indica la práctica.
Esto con el fin de poder restaurar el archivo al descargar el backup de la `demo`

![CreacionDemo](img/Creacion_Demo.png)

**Paso 2**

Una vez creada, hay que comprobar que los módulos estén instalados `Contactos` y `Facturas`

![ListaModulos](img/Lista_Modulos.png)
![ModuloContacto](img/Modulo_Contacto.png)
![ModuloFacturacion](img/Modulo_Facturacion.png)

**Paso 3 - Comprobación de módulos instalados**

![ModulosInstalados](img/Modulos_Instalados.png)

---

## Copia y restauración

**Paso 1**

Una vez instalados los módulos, volvemos a la `database manager` para descargar el backup `.zip` de nuestra `demo` y restaurarlo como `demo_rest`

![BackupDemo](img/Backup_Demo.png)

**Paso 2**

De seguido le damos a `Restore Database` y rellenamos los campos, como indica la práctica. En `File` colocamos nuestro archivo .zip que se descargó al hacer `Backup`

![RestoreDatabase](img/Restore_Database.png)
![Database](img/Bases_de_datos_creadas.png)

**Paso 3. Acceso a pgadmin**

Para acceder a pgadmin, utilizamos el puerto que le indicamos en el docker compose, en mi caso es el puerto `5051`, una vez dentro rellenamos los campos y seleccionamos el idioma

![AccesoPgadmin](img/Acceso_Pgadmin.png)
![pgadmin](img/pgadmin.png)

Una vez dentro de `pgadmin` creamos un nuevo servidor y completamos los campos con lo que tenemos en el `.env`      

![datos_env](img/datos_env.png)
![Register_General](img/Register_General.png)
![RegisterConexion](img/Register_Conexion.png)

Comprobamos que esté `demo` y `demo_rest` dentro de `Bases de datos`

![Comprobacion](img/Comprobacion_BasesDeDatos.png)

**Paso 4**

Damos click derecho en `demo`, nos dirigimos a `Herramienta de consulta` y de seguido pegamos la consulta. Hacemos lo mismo en `demo_rest`. Ejecutamos

**Demo**

![HerramientaConsulta](img/Demo_HerramientaConsulta.png)
![Demo_Consulta](img/Demo_Consulta.png)
![Demo_Ejecucion](img/Ejecucion_Demo.png)

**Demo_rest**

![Ejecucion_DemoRest](img/Ejecucion_DemoRest.png)

## 3. Modelo, consultas y vistas

**Consulta num. 1**

C1
![Consulta_num1](img/C1.png)

**Consulta num. 2**

C2
![Consulta_num2](img/C2.png)

Comprobación en **Odoo**

![ComprobacionC2](img/Comprobacion_Odoo_C2.png)

Vista de `C2`

![VistaC2](img/Vista_C2.png)

**Consulta num. 3**

C3
![Consulta_num3](img/C3.png)

**Consulta num. 4**

C4
![Consulta_num4](img/C4.png)

## Tablas relacionadas

Para ello nos dirigimos a la base de datos `demo` luego `Esquma` -> `tabla` y cogemos la tabla `account_move` y vemos las referencias a las otras tablas. La que se relaciona una persona con su empresa es la `res_partner`

![ReferenciaCompany](img/Refencia_Company.png)


## 4. Modificar datos

**Creación tabla**

![CreacionTabla](img/Tabla_Creada_VisitasC.png)

**Insercciones**

Para hacer la siguiente insercción hice una breve consulta que la limité a 5 filas, para saber sus id y nombres
![ConsultaLimit](img/ConsultaLimitada.png)

**Insert**
![INSERT](img/Insert.png)

**Comprobación insert**

![ComprobacionINSERT](img/ComprobacionInsert.png)

**Actualización de la tabla, aplicando update**

![Update](img/Update_pedidoConseguido.png)

Comprobación del update que se haya aplicado exitosamente

![ComprobacionUpdate](img/ComprobacionUpdate.png)

**Borrado fila, con delete y comprobación**

![DELETE](img/Delete.png)
![ComprobacionDELETE](img/ComprobacionDelete.png)

**Insercción con id de cliente que no exista**

![ERROR](img/ERROR_Insert.png)

Este error se debe que estamos insertando un id (clave foránea) de un cliente que no existe, entonces no se pueden relacionar y crear datos con algo inexistente

```text
ERROR:  insert or update on table "visitas_comerciales" violates foreign key constraint "visitas_comerciales_cliente_id_fkey"
Key (cliente_id)=(99999) is not present in table "res_partner". 

Estado SQL: 23503
Detalle: Key (cliente_id)=(99999) is not present in table "res_partner".
```

**Utilización del replace**

Para ello hice una consulta breve y rapida sobre `res_partner` y elegí la primera fila
![REPLACE](img/Replace_antes.png)

Ejecución
![EjecucionREPLACE](img/Ejecucion_replace.png)

Comprobación
![ComprobacionREPLACE](img/ComprobacionReplace.png)
![ComprobacionOdoo](img/ComprobacionOdoo.png)

## 5. Rendimiento

**Creación tabla prueba_ventas**
![Tabla_PruebaVentas](img/Tabla_PruebaVentas.png)

Podemos ver que en la creación de `prueba_ventas` tardó `11 secs 56 msec` en generar los 5 millones de filar y ejecutar el `ANALYZE`

Analizamos en la terminal con `docker stats` durante la ejecución de `R1.sql`
![docker_stats](img/analizar_docker.png)

Vemos que el contenedor que más consumió fue `tarea11sxe-db-1` hizo casi todo el trabajo, lo podemos ver en la columna `BLOCK I/O` que fue de `2.73 GB` o en el mismo `MEM USAGE` que consumió el `317 MiB%`

Para el siguiente paso ejecutamos los siguientes scripts:

![R2_1](img/R2_1.png)

Vemos que el tipo de recorrido es `Parallel Seq Scan`, lo que significa que aún no hay índice, por lo que Postgres tuvo que leer 5
millones de filas de la tabla en paralelo descartando casi todas hasta quedarse con las 292 que cumplían la condición. Por otro lado vemos que
el tiempo de ejecución fue de `337.355 ms`


![R2_2](img/R2_2.png)

En esta captura vemos que el tipo de recorrido es `Bitmap Heap Scan`, por lo que ya no lee los 5 millones de filas una a una, va directo usando el índice, la otra diferencia es el tiempo de ejecución que ha sido de `9.877 ms` muchísimo más que la anterior.

## Tabla comparativa

| Prueba | Tipo de recorrido | Execution Time |
| :--- | :--- | :--- |
| **Sin índice** | `Parallel Seq Scan` | `337.355 ms` |
| **Con índice** (`idx_prueba_ventas_cliente_fecha`) | `Bitmap Heap Scan` / `Bitmap Index Scan` | `9.877 ms` |









## Incidencias

## Incidencias

| Síntoma | Causa | Solución |
| :--- | :--- | :--- |
| No se abre pgAdmin en el puerto `localhost:5051` | El contenedor `tarea11sxe-pgadmin-1` estaba detenido en estado `Exited (255)` desde hacía 3 días (comprobado con `docker compose ps -a`) | Arrancar el servicio de pgAdmin ejecutando `docker compose start pgadmin` |

![IncidenciaPgadmin](img/Incidencia_pgadmin.png)

```text
edwyn@edwyn-HP-Pavilion-Notebook-15-bc5xxx:~/Documentos/tarea11sxe$ docker compose start pgadmin
[+] start 1/1
 ✔ Container tarea11sxe-pgadmin-1 Started                  
 ```

## Declaración uso de IA

- Herramienta utilizada: **Gemini**
- Problema: Algunas consultas me salían, iba paso a paso, y se las daba a corregir, pero me faltaban algunos elementos o pensaba que algunas consultas estaban bien escrita como yo las planteé, debido a que parecia que el resultado era bueno, pero no, porque no era exactamente lo que pedía. También sobre alguna cuestión puntual de consulta, pero la mayoría de mis consultas iban bien encaminadas pero solo faltaron esos pequeños detalles que me detenían
- Solución: Ejemplos de como resolverlo(explicándome la relación que me faltaba), explicación de HAVING

