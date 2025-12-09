-- liquibase formatted sql
-- changeset HALODB:1764329630910 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\gom_capa_x_task_fk.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/gom_capa_x_task_fk.sql:null:f9cccbd54d979f7d614d66418c56f8c8c13db415:create

alter table halodb.gom_capa_x_task
    add constraint gom_capa_x_task_fk
        foreign key ( cxt_capaid,
                      capa_revision )
            references halodb.gom_process_master ( master_id,
                                                   revision )
        disable;

