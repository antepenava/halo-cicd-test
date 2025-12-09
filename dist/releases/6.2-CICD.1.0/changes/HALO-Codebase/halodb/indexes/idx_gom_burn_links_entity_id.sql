-- liquibase formatted sql
-- changeset HALODB:1764329109552 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_burn_links_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_burn_links_entity_id.sql:null:4d45bb2d80f0d027e98032e0741adb1fcb040e16:create

create index halodb.idx_gom_burn_links_entity_id on
    halodb.gom_burn_links (
        entity_id
    );

