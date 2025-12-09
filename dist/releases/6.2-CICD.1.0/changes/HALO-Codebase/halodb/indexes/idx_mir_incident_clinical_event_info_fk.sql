-- liquibase formatted sql
-- changeset HALODB:1764329210160 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_incident_clinical_event_info_fk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_incident_clinical_event_info_fk.sql:null:a60462f0f7e2a821973b97b2f41451fc995f02ef:create

create index halodb.idx_mir_incident_clinical_event_info_fk on
    halodb.mir_incident (
        mir_clinical_event_info_id
    );

