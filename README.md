# finanzas-personales

Manejara entradas de dinero, que se guardaran en medios_pago y salidas que se guardaran en operaciones y se restaran de medios_pago,
Los pagos con tarjeta de credito se sumaran en medios_pago y se guardaran en operaciones , si es en cuotas se guardara en comentarios las cuotas (1 de 5)
    Cuanod se pague la tarjeta se restara de medios_pago



opciones de otro bot:

- /open - iniciar la aplicación;
- Estadísticas o /stats - muestra tus gastos;
- Eliminar o /delete - eliminar tu último registro;
- Historial o /list - obtienes la lista de todos los registros;
- Exportar o /export - descargas el historial en formato CSV;
- Cancelar o /cancel - cancelar la operación actual;
- Ajustes o /settings - configuración del bot;
- Establecer moneda o /set_currency - establecer la moneda principal;
- Establecer idioma o /set_lang - cambiar el idioma;
- Suscripción o /subscription - obtenga información sobre las funcionalidades de pago;
- Ayuda o /help - obtén esta información de ayuda.
- Listar categorías o /list_categories
- Añadir categoría o /add_category
- Editar categoría o /edit_category
- Eliminar categoría o /delete_category

---

menues:
menu - Menu
saldos - Saldos
operaciones - Operaciones
categorias - Categorias
subcategorias - Subcategorias
medios_pago - Medios de Pago
usurios - Usuarios

operaciones:

    Supermercados 1
        franco
        cooperativa
        chango mas
        vea
        makro
        la banderita
        otro
    Alimentos 2
        verduleria
        carniceria
        polleria
        fabrica pastas
        panaderia
        dietetica
        quesos
        vinos
        pescaderia
        rotiseria
        heladeria
    Varios 3
        kiosco
        mercado libre
        regalos
        ropa
        peluqueria
        conciliacion
        ferreteria
        rifas
        recarga SUBE
    Educacion 4
        escuela
        ingles
        fotocopias
        utiles
    Esparcimiento 5
        salidas
        viajes
        gimnacio
        futbol
    Gastos Medicos 6
        farmacia
        visita medico
        analisis
        estudios
        bonos obra social
    Otros 7
        nafta
        service Auto
        veterinario
        comida perro
    Inversiones: 8
        bullmarket
        brubank
        fci
        plazo fijo
        ganancias
        perdidas
    Transferencias: 9
        entre cuentas
        a terceros
        conciliacion
    Impuestos y Servicios: 10
        arba
        inmobiliario
        patente
        edes
        camuzzi
        seguro auto
        seguro casa
        recarga celular
        pago tarjeta credito
    Ingresos: 11
        acreditacion sueldo
        sueldo efectivo
        sueldo efectivo Negro
        Alquileres
        SUAF/anses
        Promociones
        inversiones
        venta dolares
        varios

importe -> Categoria -> Subcategoria -> MEDIO DE PAGO |-> efectivo
|-> cuenta DNI
|-> bapro
|-> mercado pago
|-> tarjeta -> cuotas
