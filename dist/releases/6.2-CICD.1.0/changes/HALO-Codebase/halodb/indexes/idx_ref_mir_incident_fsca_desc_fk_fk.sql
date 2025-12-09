-- liquibase formatted sql
-- changeset HALODB:1764329250502 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_ref_mir_incident_fsca_desc_fk_fk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_ref_mir_incident_fsca_desc_fk_fk.sql:null:84d7ddbed74253915b881a039713769ffe5e31d6:create

create index halodb.idx_ref_mir_incident_fsca_desc_fk_fk on
    halodb.mir_incident (
        mir_fsca_id
    );

