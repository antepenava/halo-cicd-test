-- liquibase formatted sql
-- changeset HALO:1764246461586 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_calc_similarities_and_add_to_clusters_whodd_temp.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_calc_similarities_and_add_to_clusters_whodd_temp.sql:null:757ab1c2c9702b66acc1ba20af6900d8ff242009:create

create or replace procedure halo.gom_calc_similarities_and_add_to_clusters_whodd_temp (
    p_master_id in number,
    p_revision  in number
)
/* 
------------------------------------------------  
Purpose:  Temporary calculation of similarities and adding to clusters on the record level for the record still in workflow
Changes:
   Version  Date of change      User: info
   1.0      2025-05-13          GK: Creation of the procedure
------------------------------------------------  
*/ is
    l_error_message varchar2(1000);
begin
    whodd_load.flatten_collection(
        p_master_id => p_master_id,
        p_revision  => p_revision
    );
    gom_refresh_whodd_clusters1(
        p_master_id => p_master_id,
        p_revision  => p_revision,
        p_temp      => 1
    );
    add_to_gom_whodd_clusters(
        p_master_id     => p_master_id,
        p_revision      => p_revision,
        p_temp          => 1,
        p_error_message => l_error_message
    );

exception
    when others then
        gom_write_log('ERROR: GOM_CALC_SIMILARITIES_AND_ADD_TO_CLUSTERS_WHODD_TEMP: '
                      || p_master_id
                      || '('
                      || p_revision
                      || ')' || sqlerrm);
end gom_calc_similarities_and_add_to_clusters_whodd_temp;
/

