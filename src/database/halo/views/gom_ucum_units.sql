create or replace force editionable view halo.gom_ucum_units (
    display,
    code,
    dose_unit,
    strength_unit,
    labtest_unit
) as
    select
        lv_charval2 display,
        lv_charval1 code,
        lv_numval4  dose_unit,
        lv_numval2  strength_unit,
        lv_numval3  labtest_unit
    from
        gom_lv
    where
        lv_refid = 513;


-- sqlcl_snapshot {"hash":"7c2f60e28331d619659c2850ed7ff61594047a9e","type":"VIEW","name":"GOM_UCUM_UNITS","schemaName":"HALO","sxml":""}