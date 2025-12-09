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


-- sqlcl_snapshot {"hash":"54d239335335c2515b9e7943e003ff482dd527bf","type":"TRIGGER","name":"TRG_GOM_PROCESS_MASTER_X_TER_DEL_SPECIAL","schemaName":"HALODB","sxml":""}