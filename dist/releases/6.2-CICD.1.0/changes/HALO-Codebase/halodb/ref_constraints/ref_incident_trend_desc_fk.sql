-- liquibase formatted sql
-- changeset HALODB:1764329634502 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\ref_incident_trend_desc_fk.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/ref_incident_trend_desc_fk.sql:null:e7dcd7e1bd43f9b4fd0d91ae4ad7febcf94491cd:create

alter table halodb.mir_incident
    add constraint ref_incident_trend_desc_fk
        foreign key ( mir_trend_id )
            references halodb.mir_trend ( mir_trend_id )
        enable;

