-- liquibase formatted sql
-- changeset HALODB:1764329630853 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\gom_capa_x_group_fk.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/gom_capa_x_group_fk.sql:null:896d1fb71c27ae2d6812912f2e2735b76ca5a5cb:create

alter table halodb.gom_capa_x_group
    add constraint gom_capa_x_group_fk
        foreign key ( cxg_capaid,
                      capa_revision )
            references halodb.gom_process_master ( master_id,
                                                   revision )
                on delete cascade
        disable;

