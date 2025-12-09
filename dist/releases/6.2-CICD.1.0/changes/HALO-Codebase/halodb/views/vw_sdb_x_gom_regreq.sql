-- liquibase formatted sql
-- changeset HALODB:1764329939795 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_sdb_x_gom_regreq.sql
-- sqlcl_snapshot src/database/halodb/views/vw_sdb_x_gom_regreq.sql:null:e34bbce7240858fc1b1e8203b3f5925e1ba3662f:create

create or replace force editionable view halodb.vw_sdb_x_gom_regreq (
    id,
    regreq_id,
    argus_reg_rep_id,
    updated,
    argus_reg_rep_name,
    processed,
    errormsg
) as
    select
        id,
        regreq_id,
        argus_reg_rep_id,
        updated,
        argus_reg_rep_name,
        processed,
        errormsg
    from
        halodb.sdb_x_gom_regreq
    where
        entity_id = 1
        or entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

