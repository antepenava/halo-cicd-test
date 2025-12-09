-- liquibase formatted sql
-- changeset HALODB:1764329250357 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_ref_incident_trend_desc_fk_fk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_ref_incident_trend_desc_fk_fk.sql:null:cf7a875537cfc7814276da5e36f5de19534f5605:create

create index halodb.idx_ref_incident_trend_desc_fk_fk on
    halodb.mir_incident (
        mir_trend_id
    );

