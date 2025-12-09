-- liquibase formatted sql
-- changeset HALODB:1764329633265 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\gom_template_parameters_fk.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/gom_template_parameters_fk.sql:null:bd2325ffa760f0f2b060f5d5c672eca3d57f069a:create

alter table halodb.gom_template_parameters
    add constraint gom_template_parameters_fk
        foreign key ( template_id )
            references halodb.gom_templates ( id )
                on delete cascade
        enable;

