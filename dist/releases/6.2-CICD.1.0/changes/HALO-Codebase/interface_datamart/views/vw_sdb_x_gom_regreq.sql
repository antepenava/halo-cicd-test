-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329994557 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_sdb_x_gom_regreq.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_sdb_x_gom_regreq.sql:null:fc30f3d2b3336bb659476d0df68c46b97b852a58:create

create or replace force editionable view interface_datamart.vw_sdb_x_gom_regreq (
    id,
    regreq_id,
    argus_reg_rep_id,
    updated,
    argus_reg_rep_name,
    processed,
    errormsg,
    source_rowid
) as
    select
        src.id,
        src.regreq_id,
        src.argus_reg_rep_id,
        src.updated,
        src.argus_reg_rep_name,
        src.processed,
        src.errormsg,
        src.rowid as source_rowid
    from
        halodb.vw_sdb_x_gom_regreq src;

