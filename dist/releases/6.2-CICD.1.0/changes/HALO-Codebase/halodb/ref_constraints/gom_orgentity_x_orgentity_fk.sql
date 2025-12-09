-- liquibase formatted sql
-- changeset HALODB:1764329631828 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\gom_orgentity_x_orgentity_fk.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/gom_orgentity_x_orgentity_fk.sql:null:00856a54c7b3e49732262ac48085ec54dd8cad11:create

alter table halodb.gom_orgentity_x_orgentity
    add constraint gom_orgentity_x_orgentity_fk
        foreign key ( oxo_orgentity_id,
                      oxo_orgentity_revision )
            references halodb.gom_orgentities ( orgentities_id,
                                                revision )
                on delete cascade
        disable;

