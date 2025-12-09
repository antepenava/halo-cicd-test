-- liquibase formatted sql
-- changeset HALODB:1764329635561 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\ref_mir_incident_patient_info.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/ref_mir_incident_patient_info.sql:null:1bd982ae76cbe262066d3b189ee2444b425b04de:create

alter table halodb.mir_incident
    add constraint ref_mir_incident_patient_info
        foreign key ( mir_patient_info_id )
            references halodb.mir_patient_info ( mir_patient_info_id )
        enable;

