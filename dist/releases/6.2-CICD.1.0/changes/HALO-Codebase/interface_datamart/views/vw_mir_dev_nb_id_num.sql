-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329983529 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mir_dev_nb_id_num.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mir_dev_nb_id_num.sql:null:2c01c499a5ff7a98bf66b12c37371e8e3127f08d:create

create or replace force editionable view interface_datamart.vw_mir_dev_nb_id_num (
    mir_dev_nb_id_num_id,
    mir_device_info_id,
    nb_id_num_value,
    last_modified_date,
    source_rowid
) as
    select
        src.mir_dev_nb_id_num_id,
        src.mir_device_info_id,
        src.nb_id_num_value,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_mir_dev_nb_id_num src;

