-- liquibase formatted sql
-- changeset HALO:1764243451880 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_calculate.sql
-- sqlcl_snapshot src/database/halo/functions/gom_calculate.sql:null:5e8652cf467fbbc27842b480c49e047287f5acf9:create

create or replace function halo.gom_calculate (
    p_calculation in varchar2
) return number is 
------------------------------------------------ 
-- Purpose:            Get the result of a mathematical operation in an input parameter
-- Changes:            1.0, 2024-07-10 - Goran Kutlaca
------------------------------------------------  

    l_result number;
begin
    execute immediate 'SELECT '
                      || p_calculation
                      || ' FROM dual'
    into l_result;
    return l_result;
exception
    when others then
        gom_write_log('ERROR: GOM_CALCULATE:    P_CALCULATION '
                      || p_calculation
                      || ' Error ' || sqlerrm);
        return null;
end gom_calculate;
/

