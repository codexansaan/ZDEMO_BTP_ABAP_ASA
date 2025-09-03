CLASS zcl_welcome_user DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.

    METHODS: greet_user RETURNING VALUE(rv_text) TYPE string.

ENDCLASS.



CLASS zcl_welcome_user IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.


    out->write( me->greet_user( ) ).

  ENDMETHOD.

  METHOD greet_user.

    DATA(lv_date) = cl_abap_context_info=>get_system_date( ).
    DATA(lv_time) = cl_abap_context_info=>get_system_time( ).
    DATA(lv_hour) = CONV i( lv_time(2) ).
    DATA: lv_greeting TYPE string.

    lv_greeting = COND #( WHEN lv_hour < 12 THEN 'Buenos días'
                          WHEN lv_hour < 18 THEN 'Buenas tardes'
                          ELSE 'Buenas noches' ).

    rv_text = | { lv_greeting } { sy-uname } bienvenido al sistema, fecha y hora actual: { lv_date DATE = ISO } { lv_time TIME = ISO } |.


  ENDMETHOD.
ENDCLASS.
