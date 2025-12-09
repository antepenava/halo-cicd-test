-- liquibase formatted sql
-- changeset HALODB:1764329122876 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_e_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_e_delete_log_entity_id.sql:null:345ea6280a43aea76ff16167ba8811f272203ab5:create

create index halodb.idx_gom_e2br3_e_delete_log_entity_id on
    halodb.gom_e2br3_e_delete_log (
        entity_id
    );

