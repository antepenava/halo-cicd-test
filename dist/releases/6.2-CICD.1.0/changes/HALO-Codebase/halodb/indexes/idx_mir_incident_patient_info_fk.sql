-- liquibase formatted sql
-- changeset HALODB:1764329210698 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_incident_patient_info_fk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_incident_patient_info_fk.sql:null:9e3818a357535029170663b917184727e015895d:create

create index halodb.idx_mir_incident_patient_info_fk on
    halodb.mir_incident (
        mir_patient_info_id
    );

