-- liquibase formatted sql
-- changeset HALODB:1764329140165 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_rmd_x_risk_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_rmd_x_risk_delete_log_entity_id.sql:null:e3ecb53785655f9071111ab7b3b528a3951ab6e4:create

create index halodb.idx_gom_rmd_x_risk_delete_log_entity_id on
    halodb.gom_rmd_x_risk_delete_log (
        entity_id
    );

