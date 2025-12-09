-- liquibase formatted sql
-- changeset HALODB:1764329631477 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\gom_master_metadata_fk.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/gom_master_metadata_fk.sql:null:143c14f85478ff786a7a89c388eb9e3c25e3f388:create

alter table halodb.gom_master_metadata
    add constraint gom_master_metadata_fk
        foreign key ( master_id,
                      master_revision )
            references halodb.gom_process_master ( master_id,
                                                   revision )
                on delete cascade
        disable;

