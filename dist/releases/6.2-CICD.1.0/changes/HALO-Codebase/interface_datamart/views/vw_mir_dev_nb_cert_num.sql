-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329983389 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mir_dev_nb_cert_num.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mir_dev_nb_cert_num.sql:null:bd67021abc168a17b674b846114909072c330c2c:create

create or replace force editionable view interface_datamart.vw_mir_dev_nb_cert_num (
    mir_dev_nb_cert_num_id,
    mir_device_info_id,
    nb_cert_num_value,
    last_modified_date,
    source_rowid
) as
    select
        src.mir_dev_nb_cert_num_id,
        src.mir_device_info_id,
        src.nb_cert_num_value,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_mir_dev_nb_cert_num src;

