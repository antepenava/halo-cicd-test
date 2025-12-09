-- liquibase formatted sql
-- changeset HALODB:1764329210593 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_incident_initial_rep_info_fk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_incident_initial_rep_info_fk.sql:null:1845436a417ecf0851b351adab5373a8fbc1f55b:create

create index halodb.idx_mir_incident_initial_rep_info_fk on
    halodb.mir_incident (
        mir_initial_reporter_info_id
    );

