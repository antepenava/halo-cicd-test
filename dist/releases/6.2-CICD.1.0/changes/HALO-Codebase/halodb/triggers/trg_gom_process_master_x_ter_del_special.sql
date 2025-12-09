-- liquibase formatted sql
-- changeset HALODB:1764329812596 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_process_master_x_ter_del_special.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_process_master_x_ter_del_special.sql:null:f23ccc46fbe87f0bb7cdef0a1b34da026775dde6:create

create or replace editionable trigger halodb.trg_gom_process_master_x_ter_del_special after
    delete on halodb.gom_process_master_x_territory
    for each row
begin
   -- Align product x table territories 
    update gom_process_master_x_product
    set
        countries = halo.gom_remove_value_from_multilov(
            multivaluestring => countries,
            val              => :old.gxt_territory_id
        )
    where
            halo.gom_check_multi_val_lov(countries,
                                         :old.gxt_territory_id) = 1
        and gxp_master_id = :old.gxt_master_id
        and gxp_revision = :old.gxt_revision;

end;
/

alter trigger halodb.trg_gom_process_master_x_ter_del_special enable;

