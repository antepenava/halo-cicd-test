-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329959769 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_dev_nb_num.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_dev_nb_num.sql:null:693b7ef47f094e7d42b2be4d6cde09f75dafc0d7:create

create or replace force editionable view interface_datamart.vw_gom_dev_nb_num (
    gom_dev_nb_num_id,
    gom_e2br3_g_k_device_id,
    dev_nb_type_id,
    nb_num_value,
    created_date,
    last_modified_date,
    source_rowid
) as
    select
        src.gom_dev_nb_num_id,
        src.gom_e2br3_g_k_device_id,
        src.dev_nb_type_id,
        src.nb_num_value,
        src.created_date,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_gom_dev_nb_num src;

