************
* PRIMER DO -FILE
//PRACTICA 

//cambia el directorio de trabajo
cd "D:\Users\Greeicy\Downloads\INDEP-PRAC STATA"

// lista los archivos del directorio 
dir

// son los datos con los que se tiene que trabajar
use qog_std_cs_jan25.dta, clear 

//filtra de manera mas rapida las variables 
browse ccode
browse
********* KEEP = MANTENER Y DROP = ELIMINAR VARIABLES **********

// la nueva base de datos sólo contendra las variables bci_bci y mad_gdppc:
keep bci_bci mad_gdppc

// si queremos guarda la nueva base de datos, utiliza el comenado save

save mi_nueva_base_de_datos, replace // la opción replace hace uqe, en caso de existir, el archivo se sobreescriba. 
// también los nombres de los archivos no tienen espacio. Si los tiene, necesitamos encerrarlo entre comilla ej: 
save "mi nueva base de datos"

// La nueva base de datos No conciderara la siguiente variable 

drop 

save "qog sin version"

// esto mantiene todas las variables pero solo mantiene las observaciones que cumplen la condición 
// Es decir , solo si los valores de ht_region son iguales a 5 esas observaciones sobreviviran, si no , se liminarab 

keep if ht_region == 5 // cuando comparamos el operados son dos iguales (==)

keep if ht_region == 2 | ht_region == 5 

keep if ht_region != 10 // elimina la region del caribe 

save "codigos de aprendisaje "

****************************+*****************************TIPOS DE VARIBLES *********************************************

// CATEGÓRICA

tab gol_est, nolabel

// Numéricas 
tab cspf_sfi

***********************************************************ETIQUETAS******************************************************************

tab gol_est

// renombrar las categoriaa y propia varibales con lo siguiente 

label variable gol_est "Tipo de sistema electoral"

// primero hay que crear una variable de etiquelas  y luego asignarle a la variable que queremos 

label define gol_est_etiqueta 1 "Mayoritario" 2 "Proporcional" 3 "mixto" // con este comando se crean etiquetas 

label values gol_est gol_est_etiqueta // se asigna el valor a las variables 

// Recodifica la variable gol_est manadando la categoria mixed´ a periodos 

recode gol_est 3 = .// mando todas las observaciobes con valos e a la categoria de vores perdios no esrecomendable usarlo

clonevar sis_elec = gol_est // clona la variable original en la nueva

browse sis_elec gol_est

recode sis_elec 3 = .// es la mism recodificacion pero en la nueva variable para no perder datos 

tab sis_elec 

/// forma larga

generate commonlaw = . // primero la creo vacia 
recode commonlaw . = 1 if ht_colonial == 1
recode commonlaw . = 0 if ht_colonial != 1

// forma corta 
gen commonlaw1 = ht_colonial == 1// se asigna directamente el vaalor 

recode ht_colonial (0=0 "No colonizado")(else = 1 "colonizados") ,into("colonizado")
tab colonizado

label variable colonizado "paises colonizados"








