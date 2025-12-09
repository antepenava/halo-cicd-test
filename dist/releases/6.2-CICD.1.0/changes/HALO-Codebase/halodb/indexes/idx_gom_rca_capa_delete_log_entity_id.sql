-- liquibase formatted sql
-- changeset HALODB:1764329139306 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_rca_capa_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_rca_capa_delete_log_entity_id.sql:null:4759f87923883656b4c76c8232cc1758403f5dd9:create

create index halodb.idx_gom_rca_capa_delete_log_entity_id on
    halodb.gom_rca_capa_delete_log (
        entity_id
    );

