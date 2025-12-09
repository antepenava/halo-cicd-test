-- liquibase formatted sql
-- changeset HALODB:1764329633377 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\gom_users_in_groups_fk2.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/gom_users_in_groups_fk2.sql:null:9ec046d338cd692d2ec8a55e2dcc66dfee68e32d:create

alter table halodb.gom_users_in_groups
    add constraint gom_users_in_groups_fk2
        foreign key ( users_in_groups_usergroup_id )
            references halodb.gom_usergroups ( usergroup_id )
            enable novalidate;

