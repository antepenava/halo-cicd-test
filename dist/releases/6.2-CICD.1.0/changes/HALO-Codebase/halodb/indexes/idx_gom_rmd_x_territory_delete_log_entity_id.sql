-- liquibase formatted sql
-- changeset HALODB:1764329141090 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_rmd_x_territory_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_rmd_x_territory_delete_log_entity_id.sql:null:fdd6ac009c0954e8769f95f26977a5e1e49cee25:create

create index halodb.idx_gom_rmd_x_territory_delete_log_entity_id on
    halodb.gom_rmd_x_territory_delete_log (
        entity_id
    );

