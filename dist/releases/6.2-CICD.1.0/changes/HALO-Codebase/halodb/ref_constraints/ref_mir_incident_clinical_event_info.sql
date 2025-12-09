-- liquibase formatted sql
-- changeset HALODB:1764329635245 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\ref_mir_incident_clinical_event_info.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/ref_mir_incident_clinical_event_info.sql:null:399fa73523ea6388229405a021b60a78e5490f79:create

alter table halodb.mir_incident
    add constraint ref_mir_incident_clinical_event_info
        foreign key ( mir_clinical_event_info_id )
            references halodb.mir_clinical_event_info ( mir_clinical_event_info_id )
        enable;

