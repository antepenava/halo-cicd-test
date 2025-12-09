-- liquibase formatted sql
-- changeset HALODB:1764329635309 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\ref_mir_incident_fsca_desc_fk.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/ref_mir_incident_fsca_desc_fk.sql:null:6df0320be44ca3e55c7cceabb8934ef58cce9dd8:create

alter table halodb.mir_incident
    add constraint ref_mir_incident_fsca_desc_fk
        foreign key ( mir_fsca_id )
            references halodb.mir_fsca ( mir_fsca_id )
        enable;

