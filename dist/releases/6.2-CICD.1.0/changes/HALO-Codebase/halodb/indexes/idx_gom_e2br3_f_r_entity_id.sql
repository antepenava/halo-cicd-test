-- liquibase formatted sql
-- changeset HALODB:1764329123828 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_f_r_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_f_r_entity_id.sql:null:f4fb658b2932f8d4a4195701f942062c87659918:create

create index halodb.idx_gom_e2br3_f_r_entity_id on
    halodb.gom_e2br3_f_r (
        entity_id
    );

