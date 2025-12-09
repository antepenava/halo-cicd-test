-- liquibase formatted sql
-- changeset HALODB:1764329899009 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_halo_all_entity_ids.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_halo_all_entity_ids.sql:null:70f69ebee533a68cc69af01bf7233eb474573759:create

create or replace force editionable view halodb.vw_gom_halo_all_entity_ids (
    entity_id
) as
    select
        entity_id
    from
        halodb.gom_halo_entities src
    where
        nullified_date is null;

