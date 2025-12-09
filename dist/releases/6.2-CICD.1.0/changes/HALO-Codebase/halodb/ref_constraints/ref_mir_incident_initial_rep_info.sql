-- liquibase formatted sql
-- changeset HALODB:1764329635372 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\ref_mir_incident_initial_rep_info.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/ref_mir_incident_initial_rep_info.sql:null:3d258aa27c6385b317205d086624c61d299cacbc:create

alter table halodb.mir_incident
    add constraint ref_mir_incident_initial_rep_info
        foreign key ( mir_initial_reporter_info_id )
            references halodb.mir_initial_reporter_info ( mir_initial_reporter_info_id )
        enable;

