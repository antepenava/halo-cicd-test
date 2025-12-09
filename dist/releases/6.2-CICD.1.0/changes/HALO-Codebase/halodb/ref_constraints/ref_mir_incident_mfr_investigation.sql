-- liquibase formatted sql
-- changeset HALODB:1764329635438 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\ref_mir_incident_mfr_investigation.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/ref_mir_incident_mfr_investigation.sql:null:f917eb43d3cc4b6190093f3d0039fbf626f0bea9:create

alter table halodb.mir_incident
    add constraint ref_mir_incident_mfr_investigation
        foreign key ( mir_mfr_investigation_id )
            references halodb.mir_mfr_investigation ( mir_mfr_investigation_id )
        enable;

