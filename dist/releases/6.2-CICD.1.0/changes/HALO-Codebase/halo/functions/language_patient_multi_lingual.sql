-- liquibase formatted sql
-- changeset HALO:1764246103044 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\language_patient_multi_lingual.sql
-- sqlcl_snapshot src/database/halo/functions/language_patient_multi_lingual.sql:null:f6d39d0e41120fb021fc317f996814fee454a97d:create

create or replace function halo.language_patient_multi_lingual (
    p_input    in varchar2,
    p_language in varchar2
) return number is
    v_language      varchar2(4000) := gom_translate_ws(p_input, p_language);
    v_language_code number;
begin
    select
        lv_numval1
    into v_language_code
    from
        gom_lv
    where
            lv_refid = 510
        and lv_charval2 is null
        and lower(lv_charval1) = lower(v_language);

    return v_language_code;
end;
/

