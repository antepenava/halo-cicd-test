-- liquibase formatted sql
-- changeset HALO:1764246513308 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_process_master_x_territory_add.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_process_master_x_territory_add.sql:null:ef7f6f150cecd452266199fbf201689c3766475d:create

create or replace procedure halo.gom_process_master_x_territory_add (
    p_territory_id in number,
    p_master_id    in number
) is 
------------------------------------------------ 
-- Purpose:           Creates a link between a record and a territory. 
-- Input/Output:      p_territory_id: ID of the product to link 
--                    p_master_id: ID of the master record 
-- Version:            1.0, 2018-12-13 
-- Changes:            1.0, Created (PSP) 
--                     2.0 2020-03-28 PSP: HALO 2.2 Changed to link on process_master instead of org. entity record 
--                     3.0 2024-05-06 JD: HLP-8962 - added is_primary logic
------------------------------------------------  
    v_revision number;
    v_count    number;
    v_primary  number;
begin
    if
        p_territory_id is not null
        and p_master_id is not null
    then
        v_revision := gom_current_prec_revision(p_master_id);
        select
            count(1)
        into v_count
        from
            gom_process_master_x_territory
        where
                gxt_master_id = p_master_id
            and gxt_revision = v_revision;

        if v_count = 0 then
            v_primary := 1;
        else
            v_primary := 0;
        end if;

        insert into gom_process_master_x_territory (
            gxt_master_id,
            gxt_territory_id,
            gxt_revision,
            is_primary
        ) values ( p_master_id,
                   p_territory_id,
                   v_revision,
                   v_primary );

    end if;
exception
    when dup_val_on_index then
        raise_application_error(-20001, ' --- The country has already been added ---- ');
end;
/

