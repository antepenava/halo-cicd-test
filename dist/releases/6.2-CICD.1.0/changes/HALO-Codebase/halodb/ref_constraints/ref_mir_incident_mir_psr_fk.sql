-- liquibase formatted sql
-- changeset HALODB:1764329635498 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\ref_mir_incident_mir_psr_fk.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/ref_mir_incident_mir_psr_fk.sql:null:4a21cac96f12474baac59fea63e38693736fe309:create

alter table halodb.mir_incident
    add constraint ref_mir_incident_mir_psr_fk
        foreign key ( mir_psr_id )
            references halodb.mir_psr ( mir_psr_id )
        enable;

