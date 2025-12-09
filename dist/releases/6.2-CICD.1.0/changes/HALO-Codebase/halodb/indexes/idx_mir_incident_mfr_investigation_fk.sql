-- liquibase formatted sql
-- changeset HALODB:1764329210646 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_incident_mfr_investigation_fk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_incident_mfr_investigation_fk.sql:null:49e0078b27bd215b7b9a1a660987e9db257cbc9a:create

create index halodb.idx_mir_incident_mfr_investigation_fk on
    halodb.mir_incident (
        mir_mfr_investigation_id
    );

