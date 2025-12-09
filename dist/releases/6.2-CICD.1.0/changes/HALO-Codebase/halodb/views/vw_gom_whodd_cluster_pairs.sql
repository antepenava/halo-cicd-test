-- liquibase formatted sql
-- changeset HALODB:1764329910695 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_whodd_cluster_pairs.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_whodd_cluster_pairs.sql:null:690d781025afbcaffc2aa16127f67abdeba478be:create

create or replace force editionable view halodb.vw_gom_whodd_cluster_pairs (
    gom_whodd_cluster_pairs_id,
    master_id,
    revision,
    linked_master_id,
    linked_revision,
    cluster_name,
    similarity,
    temporary_ind,
    last_modified_date
) as
    select
        src.gom_whodd_cluster_pairs_id,
        src.master_id,
        src.revision,
        src.linked_master_id,
        src.linked_revision,
        src.cluster_name,
        src.similarity,
        src.temporary_ind,
        src.last_modified_date
    from
        halodb.gom_whodd_cluster_pairs src
    where
        src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

