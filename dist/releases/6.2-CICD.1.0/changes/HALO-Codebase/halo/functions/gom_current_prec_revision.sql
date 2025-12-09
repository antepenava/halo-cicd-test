-- liquibase formatted sql
-- changeset HALO:1764243456926 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_current_prec_revision.sql
-- sqlcl_snapshot src/database/halo/functions/gom_current_prec_revision.sql:null:c8da7c08cccb32ec10c72524d0bff2775e5b345a:create

create or replace function halo.gom_current_prec_revision (
    process_record_id in number
) return number is 
------------------------------------------------ 
-- Purpose:            Returns the current (latest) version of a process record 
-- Input/Output:       process_record_id: Process record ID 
-- Version:            1.0, 2018-02-03 
-- Changes:            1.0, Created (PSP) 
--                     2.0, 17-03-2022 PSP, HALO 4, Updated to raise errors (general improvement / consolidation) 
------------------------------------------------ 
    v_revision number;
begin
    select
        revision
    into v_revision
    from
        gom_process_master
    where
            master_id = process_record_id
        and current_revision = 1;

    return v_revision;
exception
    when others then
        raise; -- All records must have one and only one current_revision flag
end;
/

