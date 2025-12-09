-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329970624 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_halo_audit_rev_only.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_halo_audit_rev_only.sql:null:d06d2bfec2e395601e4c4a54c920657b77f56346:create

create or replace force editionable view interface_datamart.vw_halo_audit_rev_only (
    master_id,
    source_rowid
) as
    select
        src.master_id,
        src.rowid as source_rowid
    from
        halodb.vw_halo_audit_rev_only src;

