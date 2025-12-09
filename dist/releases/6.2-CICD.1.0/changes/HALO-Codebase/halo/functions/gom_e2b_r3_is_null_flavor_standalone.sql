-- liquibase formatted sql
-- changeset HALO:1764243458832 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_e2b_r3_is_null_flavor_standalone.sql
-- sqlcl_snapshot src/database/halo/functions/gom_e2b_r3_is_null_flavor_standalone.sql:null:593f543bc84773dc475f5f257644e9900fd3bd4d:create

create or replace function halo.gom_e2b_r3_is_null_flavor_standalone (
    p_value varchar2
) return number as 
------------------------------------------------ 
-- Purpose:            Checks if a value contains a null-flavor
-- Input/Output:       
-- Changes:            1.0, 12-sep-2020 PSP, HALO 2.3
------------------------------------------------ 

    nf number;
begin
    if p_value is not null then
        select
            count(1)
        into nf
        from
            dual
        where
            p_value in ( 'UNK', 'NI', 'ASKU', 'NASK', 'MSK' );

        return nf;
    else
        return null;
    end if;
end;
/

