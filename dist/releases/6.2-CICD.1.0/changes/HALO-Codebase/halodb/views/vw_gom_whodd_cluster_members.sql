-- liquibase formatted sql
-- changeset HALODB:1764329910624 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_whodd_cluster_members.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_whodd_cluster_members.sql:null:c06098339ed364648c3006215ecb29ada9ea08d8:create

create or replace force editionable view halodb.vw_gom_whodd_cluster_members (
    gom_whodd_cluster_member_id,
    gom_whodd_cluster_id,
    term_collection_id,
    term_collection_revision,
    last_modified_date,
    temporary_ind
) as
    select
        src.gom_whodd_cluster_member_id,
        src.gom_whodd_cluster_id,
        src.term_collection_id,
        src.term_collection_revision,
        src.last_modified_date,
        src.temporary_ind
    from
        halodb.gom_whodd_cluster_members src
    where
        src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

